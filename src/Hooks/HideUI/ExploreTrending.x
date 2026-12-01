#import "HideUI.h"

// Use the native Explore tab bar observed in X 12.46.1. Never rewrite
// Swift array storage, global collection counts, or other screens' data sources.
static char NFBExploreGuideKey;
static char NFBExploreBarKey;

@interface NFBExploreNativeState : NSObject
@property(nonatomic, weak) UIViewController *guide;
@property(nonatomic, weak) UIView *bar;
@property(nonatomic, weak) UICollectionView *collection;
@property(nonatomic) BOOL barSuppressed;
@property(nonatomic) BOOL originalBarHidden;
@property(nonatomic) BOOL originalBarInteraction;
@property(nonatomic) BOOL originalBarAccessibilityHidden;
@property(nonatomic) BOOL pageVerified;
@property(nonatomic) BOOL active;
@property(nonatomic, strong) NSMapTable<UIScrollView *, NSNumber *> *scrolls;
@property(nonatomic, strong) NSMapTable<UIGestureRecognizer *, NSNumber *> *gestures;
@property(nonatomic, weak) UIViewController *pagingController;
@property(nonatomic, strong) NSNumber *originalPagingEnabled;
@property(nonatomic, copy) NSString *lastReason;
@property(nonatomic, copy) NSString *beforeID;
@property(nonatomic, copy) NSString *verifiedID;
@property(nonatomic) NSInteger target;
@property(nonatomic) NSInteger count;
@property(nonatomic) NSUInteger attempts;
@property(nonatomic) BOOL scheduled;
@property(nonatomic) BOOL applying;
// A new Guide gets one opportunity to initialize the native pager directly.
// Do not repeat the reload on subsequent navigation or every layout pass.
@property(nonatomic) BOOL initialReloadTried;
@property(nonatomic) BOOL initialReloadPending;
@property(nonatomic) BOOL initialReloadRequested;
@property(nonatomic, copy) NSString *initialReloadBeforeID;
@end

@implementation NFBExploreNativeState
- (instancetype)init {
    if ((self = [super init])) {
        _scrolls = [NSMapTable weakToStrongObjectsMapTable];
        _gestures = [NSMapTable weakToStrongObjectsMapTable];
        _target = NSNotFound;
    }
    return self;
}
@end

static BOOL NFBExploreEnabled(void) {
    return [BHTSettings boolForKey:@"explore_trending_only"];
}

static BOOL NFBIsNamedClass(id object, NSString *name) {
    Class cls = NSClassFromString(name);
    return object && ((cls && [object isKindOfClass:cls]) ||
                      [NSStringFromClass([object class]) isEqualToString:name]);
}

static BOOL NFBGuideVisible(UIViewController *guide) {
    if (!guide || !guide.isViewLoaded || !guide.viewIfLoaded.window) return NO;
    UINavigationController *nav = guide.navigationController;
    if (!NFBIsNamedClass(nav, @"T1GuideNavigationController")) return NO;
    // The Explore root must be the visible navigation destination, not a
    // search-results controller pushed on top of it.
    for (UIViewController *v = guide; v; v = v.parentViewController) {
        if (v == nav.topViewController) return YES;
        if (v == nav) break;
    }
    return NO;
}

static BOOL NFBIsGuide(id vc) {
    return NFBIsNamedClass(vc, @"T1TwitterSwift.GuideContainerViewController") ||
           NFBIsNamedClass(vc, @"_TtC14T1TwitterSwift28GuideContainerViewController");
}

static UIViewController *NFBFindGuide(UIViewController *vc, NSUInteger depth) {
    if (!vc || !depth) return nil;
    if (NFBIsGuide(vc)) return vc;
    UIViewController *result = nil;
    for (UIViewController *child in vc.childViewControllers) {
        UIViewController *found = NFBFindGuide(child, depth - 1);
        if (found && result && result != found) return nil;
        if (found) result = found;
    }
    return result;
}

static UIView *NFBFindBar(UIView *view, NSUInteger depth) {
    if (!view || !depth) return nil;
    if (NFBIsNamedClass(view, @"TFNUISwift.LegacySegmentedTabBarView") ||
        NFBIsNamedClass(view, @"_TtC10TFNUISwift25LegacySegmentedTabBarView")) return view;
    for (UIView *sub in view.subviews) {
        UIView *found = NFBFindBar(sub, depth - 1);
        if (found) return found;
    }
    return nil;
}

static void NFBFindCollections(UIView *view, NSMutableArray *out, NSUInteger depth) {
    if (!view || !depth) return;
    if ([view isKindOfClass:UICollectionView.class]) {
        [out addObject:view];
        return;
    }
    for (UIView *sub in view.subviews) NFBFindCollections(sub, out, depth - 1);
}

// X 12.46.1 field descriptors identify these two actual classes in
// XServiceLibraries, not a generic UIPageViewController.
static BOOL NFBIsSegmented(id vc) {
    return NFBIsNamedClass(vc, @"TFNUISwift.LegacySegmentedViewController") ||
           NFBIsNamedClass(vc, @"_TtC10TFNUISwift29LegacySegmentedViewController");
}

static BOOL NFBIsPager(id vc) {
    return NFBIsNamedClass(vc, @"TFNUISwift.LegacyPagingViewController") ||
           NFBIsNamedClass(vc, @"_TtC10TFNUISwift26LegacyPagingViewController");
}

static BOOL NFBIsPagingCollection(id view) {
    if (![view isKindOfClass:UICollectionView.class]) return NO;
    NSString *name = NSStringFromClass([view class]);
    return ([name hasPrefix:@"TFNUISwift."] ||
            [name hasPrefix:@"_TtC10TFNUISwift"]) &&
           [name containsString:@"PagingCollectionView"];
}

static BOOL NFBPagingAccessors(UIViewController *segmented) {
    if (!NFBIsSegmented(segmented)) return NO;
    NSMethodSignature *get = [segmented methodSignatureForSelector:NSSelectorFromString(@"isHorizontalPagingEnabled")];
    NSMethodSignature *set = [segmented methodSignatureForSelector:NSSelectorFromString(@"setIsHorizontalPagingEnabled:")];
    if (!get || !set || get.numberOfArguments != 2 || set.numberOfArguments != 3 ||
        set.methodReturnType[0] != 'v') return NO;
    const char *ret = get.methodReturnType;
    const char *arg = [set getArgumentTypeAtIndex:2];
    return (ret[0] == 'B' || ret[0] == 'c') && (arg[0] == 'B' || arg[0] == 'c');
}

static BOOL NFBGetPagingEnabled(UIViewController *segmented) {
    return ((BOOL (*)(id, SEL))objc_msgSend)(segmented, NSSelectorFromString(@"isHorizontalPagingEnabled"));
}
static void NFBSetPagingEnabled(UIViewController *segmented, BOOL enabled) {
    ((void (*)(id, SEL, BOOL))objc_msgSend)(segmented, NSSelectorFromString(@"setIsHorizontalPagingEnabled:"), enabled);
}

static void NFBFindSegmented(UIViewController *vc, NSMutableArray *out, NSUInteger depth) {
    if (!vc || !depth) return;
    if (NFBIsSegmented(vc)) {
        [out addObject:vc];
        return;
    }
    for (UIViewController *child in vc.childViewControllers)
        NFBFindSegmented(child, out, depth - 1);
}

// Object return values and integer return values must match their ABI. Do not
// use KVC on private Swift storage or inspect arbitrary memory.
static NSString *NFBSelectedID(UIViewController *guide) {
    SEL sel = NSSelectorFromString(@"selectedTabID");
    NSMethodSignature *sig = [guide methodSignatureForSelector:sel];
    if (!sig || sig.numberOfArguments != 2 || sig.methodReturnType[0] != '@') return nil;
    id value = ((id (*)(id, SEL))objc_msgSend)(guide, sel);
    return [value isKindOfClass:NSString.class] && [value length] ? value : nil;
}

static NSInteger NFBCurrentIndex(UIViewController *segmented) {
    SEL sel = NSSelectorFromString(@"currentIndex");
    NSMethodSignature *sig = [segmented methodSignatureForSelector:sel];
    if (!sig || sig.numberOfArguments != 2 ||
        strcmp(sig.methodReturnType, @encode(NSInteger)) != 0) return NSNotFound;
    return ((NSInteger (*)(id, SEL))objc_msgSend)(segmented, sel);
}

// The native segmented controller exposes reloadDataWithSelectingIndex:
// in X 12.46.1. Only call it on the verified class, with a matching ABI,
// after identifying the actual Trending cell. Unlike a simulated tap,
// this asks the pager to reload with the desired selection directly.
static BOOL NFBReloadInitialSelection(UIViewController *segmented, NSInteger index) {
    if (!NFBIsSegmented(segmented)) return NO;
    SEL sel = NSSelectorFromString(@"reloadDataWithSelectingIndex:");
    NSMethodSignature *sig = [segmented methodSignatureForSelector:sel];
    if (!sig || sig.numberOfArguments != 3 || sig.methodReturnType[0] != 'v' ||
        strcmp([sig getArgumentTypeAtIndex:2], @encode(NSInteger)) != 0) return NO;
    [UIView performWithoutAnimation:^{
        ((void (*)(id, SEL, NSInteger))objc_msgSend)(segmented, sel, index);
    }];
    return YES;
}

static BOOL NFBTrendingTitle(NSString *s) {
    if (![s isKindOfClass:NSString.class]) return NO;
    NSString *t = [[s stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet] lowercaseString];
    // Accessibility sometimes appends "tab, 2 of 5" to the displayed label.
    for (NSString *name in @[@"トレンド", @"trending", @"trends"]) {
        if ([t isEqualToString:name] || [t hasPrefix:[name stringByAppendingString:@","]] ||
            [t hasPrefix:[name stringByAppendingString:@"、"]] ||
            [t hasPrefix:[name stringByAppendingString:@"\n"]]) return YES;
    }
    return NO;
}

static BOOL NFBCellTitle(UIView *v, NSUInteger depth, BOOL *hasLabel) {
    if (!v || !depth) return NO;
    NSString *label = v.accessibilityLabel;
    if (label.length) {
        *hasLabel = YES;
        if (NFBTrendingTitle(label)) return YES;
    }
    if ([v isKindOfClass:UILabel.class]) {
        NSString *title = ((UILabel *)v).text;
        if (title.length) {
            *hasLabel = YES;
            if (NFBTrendingTitle(title)) return YES;
        }
    }
    for (UIView *sub in v.subviews)
        if (NFBCellTitle(sub, depth - 1, hasLabel)) return YES;
    return NO;
}

static NSInteger NFBTrendIndex(UICollectionView *cv, NSInteger count) {
    NSInteger match = NSNotFound;
    BOOL secondHasLabel = NO;
    BOOL secondPresent = NO;
    for (UICollectionViewCell *cell in cv.visibleCells) {
        if (!NFBIsNamedClass(cell, @"TFNUISwift.LegacySegmentedTabCell")) return NSNotFound;
        NSIndexPath *ip = [cv indexPathForCell:cell];
        if (!ip || ip.section != 0 || ip.item >= count) continue;
        BOOL hasLabel = NO;
        if (NFBCellTitle(cell, 6, &hasLabel)) {
            if (match != NSNotFound && match != ip.item) return NSNotFound;
            match = ip.item;
        }
        if (ip.item == 1) {
            secondPresent = YES;
            secondHasLabel = hasLabel;
        }
    }
    if (match != NSNotFound) return match;
    // The supplied device screenshots establish the second tab on 12.46.1.
    // Only use that fallback if its real cell exists and has NO readable title.
    // Do not guess on other host versions or override a contradictory title.
    NSString *version = [NSBundle.mainBundle objectForInfoDictionaryKey:@"CFBundleShortVersionString"];
    if ([version isEqualToString:@"12.46.1"] && count >= 3 &&
        secondPresent && !secondHasLabel) return 1;
    return NSNotFound;
}

static UIViewController *NFBViewOwner(UIView *view) {
    UIResponder *r = view;
    for (NSUInteger i = 0; r && i < 40; ++i, r = r.nextResponder)
        if ([r isKindOfClass:UIViewController.class]) return (UIViewController *)r;
    return nil;
}

static void NFBPagerScrolls(UIView *v, UIViewController *owner, NSMutableArray *out, NSUInteger depth) {
    if (!v || !depth || NFBViewOwner(v) != owner) return;
    if (NFBIsPagingCollection(v)) {
        [out addObject:v];
        return;
    }
    if ([v isKindOfClass:UIScrollView.class] &&
        ![v isKindOfClass:UITableView.class] && ![v isKindOfClass:UICollectionView.class]) {
        UIScrollView *sv = (UIScrollView *)v;
        if (sv.pagingEnabled ||
            [NSStringFromClass(sv.class) containsString:@"QueuingScrollView"]) {
            [out addObject:sv];
            return;
        }
    }
    for (UIView *sub in v.subviews) NFBPagerScrolls(sub, owner, out, depth - 1);
}

// Fallback for Swift-only currentIndex accessors: use the actual, settled
// full-width page cell in the verified paging collection. Do not infer an
// index from the tab bar's contentOffset, a feed, or a transient swipe.
static NSInteger NFBDisplayedPagerIndex(NSArray *scrolls, NSInteger count) {
    UICollectionView *cv = nil;
    for (UIScrollView *sv in scrolls) {
        if (!NFBIsPagingCollection(sv)) continue;
        if (cv) return NSNotFound;
        cv = (UICollectionView *)sv;
    }
    if (!cv || cv.dragging || cv.tracking || cv.decelerating ||
        cv.numberOfSections != 1 || [cv numberOfItemsInSection:0] != count)
        return NSNotFound;
    CGRect bounds = cv.bounds;
    if (CGRectGetWidth(bounds) < 1 || CGRectGetHeight(bounds) < 1) return NSNotFound;
    NSIndexPath *ip = [cv indexPathForItemAtPoint:CGPointMake(CGRectGetMidX(bounds), CGRectGetMidY(bounds))];
    if (!ip || ip.section != 0 || ip.item >= count) return NSNotFound;
    UICollectionViewCell *cell = [cv cellForItemAtIndexPath:ip];
    UICollectionViewLayoutAttributes *attrs = [cv layoutAttributesForItemAtIndexPath:ip];
    if (!cell || !attrs) return NSNotFound;
    CGRect intersection = CGRectIntersection(bounds, attrs.frame);
    if (CGRectIsNull(intersection) ||
        CGRectGetWidth(intersection) < CGRectGetWidth(bounds) * 0.95 ||
        fabs(CGRectGetMidX(attrs.frame) - CGRectGetMidX(bounds)) > 2.0)
        return NSNotFound;
    return ip.item;
}

static void NFBFindPageControls(UIViewController *vc, NSMutableArray *scrolls,
                                NSMutableArray *gestures, NSMutableArray *pagers,
                                NSUInteger depth) {
    if (!vc || !depth) return;
    if (NFBIsPager(vc)) {
        [pagers addObject:vc];
        if (vc.isViewLoaded) NFBPagerScrolls(vc.viewIfLoaded, vc, scrolls, 7);
        return; // Never enter the feed controllers.
    }
    if ([vc isKindOfClass:UIPageViewController.class]) {
        if (vc.isViewLoaded) NFBPagerScrolls(vc.viewIfLoaded, vc, scrolls, 4);
        for (UIGestureRecognizer *g in ((UIPageViewController *)vc).gestureRecognizers)
            if ([g isKindOfClass:UIPanGestureRecognizer.class]) [gestures addObject:g];
        return;
    }
    if (NFBIsSegmented(vc)) {
        for (UIViewController *child in vc.childViewControllers)
            if (NFBIsPager(child) || [child isKindOfClass:UIPageViewController.class])
                NFBFindPageControls(child, scrolls, gestures, pagers, depth - 1);
    }
}

// Keep the native tab data intact; suppress the complete verified Explore
// accessory rather than individual reusable tab cells. Only this bar is
// touched, so a later tab reload cannot make its cells or indicator visible.
static BOOL NFBSuppressingBar(UIView *bar) {
    NFBExploreNativeState *s = objc_getAssociatedObject(bar, &NFBExploreBarKey);
    return s && s.bar == bar && s.barSuppressed && s.pageVerified &&
        s.active && NFBExploreEnabled() && NFBGuideVisible(s.guide);
}

static void NFBInvalidateBarLayout(UIView *bar, UIViewController *guide) {
    [bar invalidateIntrinsicContentSize];
    [bar.superview setNeedsLayout];
    [guide.navigationController.navigationBar setNeedsLayout];
    [guide.viewIfLoaded setNeedsLayout];
}

static void NFBRestoreBar(NFBExploreNativeState *s) {
    if (!s.barSuppressed) return;
    UIView *bar = s.bar;
    // Disable the scoped setHidden guard before restoring native state.
    s.barSuppressed = NO;
    if (!bar) return;
    bar.hidden = s.originalBarHidden;
    bar.userInteractionEnabled = s.originalBarInteraction;
    bar.accessibilityElementsHidden = s.originalBarAccessibilityHidden;
    NFBInvalidateBarLayout(bar, s.guide);
}

static void NFBSuppressBar(NFBExploreNativeState *s) {
    UIView *bar = s.bar;
    if (!bar || !s.pageVerified || !s.active) return;
    BOOL changed = !s.barSuppressed;
    if (changed) {
        s.originalBarHidden = bar.hidden;
        s.originalBarInteraction = bar.userInteractionEnabled;
        s.originalBarAccessibilityHidden = bar.accessibilityElementsHidden;
        s.barSuppressed = YES;
    }
    if (!bar.hidden) bar.hidden = YES;
    if (bar.userInteractionEnabled) bar.userInteractionEnabled = NO;
    if (!bar.accessibilityElementsHidden) bar.accessibilityElementsHidden = YES;
    if (changed) NFBInvalidateBarLayout(bar, s.guide);
}

static void NFBRestoreExplore(NFBExploreNativeState *s) {
    NFBRestoreBar(s);
    for (UIScrollView *sv in s.scrolls.keyEnumerator.allObjects)
        sv.scrollEnabled = [[s.scrolls objectForKey:sv] boolValue];
    [s.scrolls removeAllObjects];
    for (UIGestureRecognizer *g in s.gestures.keyEnumerator.allObjects)
        g.enabled = [[s.gestures objectForKey:g] boolValue];
    [s.gestures removeAllObjects];
    UIViewController *paging = s.pagingController;
    if (paging && s.originalPagingEnabled && NFBPagingAccessors(paging)) {
        @try { NFBSetPagingEnabled(paging, s.originalPagingEnabled.boolValue); }
        @catch (__unused NSException *ex) {}
    }
    s.pagingController = nil;
    s.originalPagingEnabled = nil;
}

static void NFBExploreReason(NFBExploreNativeState *s, NSString *reason) {
    if (![s.lastReason isEqualToString:reason]) {
        s.lastReason = reason;
        // Only fixed diagnostic messages: never log account data, titles,
        // selected server identifiers or user search text.
        NSLog(@"[NFB_Local Explore] %@", reason);
    }
}

static void NFBResetSelection(NFBExploreNativeState *s) {
    s.target = NSNotFound;
    s.count = 0;
    s.attempts = 0;
    s.beforeID = nil;
    s.verifiedID = nil;
    s.pageVerified = NO;
}

static void NFBExploreSchedule(NFBExploreNativeState *s);

static void NFBApplyExplore(NFBExploreNativeState *s) {
    if (!s || s.applying) return;
    s.applying = YES;
    @try {
        UIViewController *guide = s.guide;
        if (!NFBExploreEnabled()) {
            NFBRestoreExplore(s);
            NFBResetSelection(s);
            s.initialReloadPending = NO;
            s.initialReloadRequested = NO;
            s.initialReloadBeforeID = nil;
            return;
        }
        if (!s.active || !NFBGuideVisible(guide)) {
            // The same guide can temporarily disappear when opening a
            // search result or switching the bottom navigation tab.
            // Restore UI state, but preserve the verified page identity.
            NFBRestoreExplore(s);
            return;
        }
        SEL accessorySelector = NSSelectorFromString(@"tfn_navigationBarAccessoryView");
        NSMethodSignature *sig = [guide methodSignatureForSelector:accessorySelector];
        if (!sig || sig.numberOfArguments != 2 || sig.methodReturnType[0] != '@') {
            NFBRestoreExplore(s); NFBExploreReason(s, @"Explore accessory API unavailable"); return;
        }
        id accessory = ((id (*)(id, SEL))objc_msgSend)(guide, accessorySelector);
        UIView *bar = [accessory isKindOfClass:UIView.class] ? NFBFindBar(accessory, 8) : nil;
        if (!bar || !bar.window) {
            NFBRestoreExplore(s); NFBExploreReason(s, @"Waiting for native Explore tab bar"); return;
        }
        NSMutableArray *collections = [NSMutableArray array];
        NFBFindCollections(bar, collections, 8);
        if (collections.count != 1) {
            NFBRestoreExplore(s); NFBExploreReason(s, @"Native tab collection not uniquely identified"); return;
        }
        UICollectionView *cv = collections.firstObject;
        if (s.bar != bar || s.collection != cv) {
            NFBRestoreExplore(s);
            if (s.bar) objc_setAssociatedObject(s.bar, &NFBExploreBarKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            NSString *previousID = s.verifiedID;
            s.bar = bar;
            s.collection = cv;
            objc_setAssociatedObject(bar, &NFBExploreBarKey, s, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            NFBResetSelection(s);
            // A freshly created bar must identify its own Trending cell;
            // the previously verified native page ID remains useful.
            s.verifiedID = previousID;
        }
        if (!cv.dataSource || !cv.delegate || cv.numberOfSections != 1) {
            NFBRestoreExplore(s); NFBExploreReason(s, @"Waiting for native tab data source"); return;
        }
        NSInteger count = [cv numberOfItemsInSection:0];
        if (count < 2 || count > 24) {
            NFBRestoreExplore(s); NFBExploreReason(s, @"Unsupported native tab count"); return;
        }
        NSString *selectedID = NFBSelectedID(guide);
        NSInteger index = NFBTrendIndex(cv, count);
        if (index == NSNotFound && (s.pageVerified ||
            (s.initialReloadRequested && !cv.visibleCells.count)) && s.count == count &&
            s.target >= 0 && s.target < count &&
            (!s.verifiedID.length || !selectedID.length ||
             [s.verifiedID isEqualToString:selectedID])) {
            // Hidden/collapsed bars need not have laid-out visible cells.
            // Keep the prior identity only for the same collection and count.
            // Native page confirmation below is still mandatory.
            index = s.target;
        }
        if (index == NSNotFound) {
            NFBRestoreExplore(s); NFBExploreReason(s, @"Waiting for Trending tab identity"); return;
        }
        if (s.target != index || s.count != count) {
            NFBRestoreExplore(s);
            NSString *previousID = s.verifiedID;
            NFBResetSelection(s);
            s.target = index; s.count = count;
            s.verifiedID = previousID;
        }

        NSMutableArray *segments = [NSMutableArray array];
        NFBFindSegmented(guide, segments, 9);
        if (segments.count != 1) {
            NFBRestoreExplore(s); NFBExploreReason(s, @"Explore page container not uniquely identified"); return;
        }
        UIViewController *segmented = segments.firstObject;
        NSMutableArray *pagerScrolls = [NSMutableArray array];
        NSMutableArray *pagerGestures = [NSMutableArray array];
        NSMutableArray *pagers = [NSMutableArray array];
        NFBFindPageControls(segmented, pagerScrolls, pagerGestures, pagers, 3);
        BOOL nativePaging = NFBPagingAccessors(segmented);
        if (pagers.count > 1 || (!nativePaging && !pagerScrolls.count && !pagerGestures.count)) {
            NFBRestoreExplore(s); NFBExploreReason(s, @"Explore horizontal pager not identified"); return;
        }
        NSIndexPath *ip = [NSIndexPath indexPathForItem:index inSection:0];
        // The actual pager is authoritative, not a Guide ID which may
        // still describe the pre-reload page. Use the segmented getter only
        // if the pager getter is unavailable.
        NSInteger current = pagers.count == 1 ? NFBCurrentIndex(pagers.firstObject) : NSNotFound;
        if (current == NSNotFound) current = NFBCurrentIndex(segmented);
        NSInteger displayed = NFBDisplayedPagerIndex(pagerScrolls, count);
        BOOL uiSelected = [cv.indexPathsForSelectedItems containsObject:ip];
        BOOL verifiedIDMatches = s.verifiedID.length && [s.verifiedID isEqualToString:selectedID];
        BOOL reloadIDChanged = s.initialReloadRequested &&
            s.initialReloadBeforeID.length && selectedID.length &&
            ![s.initialReloadBeforeID isEqualToString:selectedID];
        BOOL callbackIDChanged = s.attempts && s.beforeID.length && selectedID.length &&
            ![s.beforeID isEqualToString:selectedID];
        BOOL pageConfirmed = current == index;
        // Prefer the settled pager position if the Swift getter is absent.
        // A matching tab selection corroborates the physical page.
        if (current == NSNotFound && displayed != NSNotFound)
            pageConfirmed = displayed == index && (uiSelected || s.pageVerified ||
                                                     s.initialReloadRequested);
        if (current == NSNotFound && displayed == NSNotFound && selectedID.length)
            pageConfirmed = verifiedIDMatches ||
                (uiSelected && (callbackIDChanged || reloadIDChanged));

        // A known, settled page at the wrong index must never be hidden.
        // Conversely, a stale Guide ID must not veto a confirmed native page.
        if (displayed != NSNotFound && displayed != index) pageConfirmed = NO;

        if (!pageConfirmed) {
            if (s.initialReloadPending) return;
            NFBRestoreExplore(s);
            if (!s.initialReloadTried && !s.pageVerified && !s.verifiedID.length &&
                !s.attempts) {
                s.initialReloadTried = YES;
                s.initialReloadBeforeID = selectedID;
                s.initialReloadPending = YES;
                s.initialReloadRequested = YES;
                if (NFBReloadInitialSelection(segmented, index)) {
                    NFBExploreReason(s, @"Requested non-animated native initial Trending selection");
                    __weak NFBExploreNativeState *weak = s;
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.20 * NSEC_PER_SEC)),
                                   dispatch_get_main_queue(), ^{
                        NFBExploreNativeState *state = weak;
                        state.initialReloadPending = NO;
                        NFBExploreSchedule(state);
                    });
                    return;
                }
                s.initialReloadPending = NO;
                s.initialReloadRequested = NO;
            }
            // If the native reload is unavailable or did not confirm the
            // target, preserve the proven selection callback as a fallback.
            if (s.attempts >= 2) {
                NFBExploreReason(s, @"Native page selection could not be confirmed; left unchanged"); return;
            }
            if (!s.attempts) s.beforeID = selectedID;
            s.attempts++;
            // On returning to Explore, use the previously confirmed native
            // tab identifier first; it survives tab cell reconstruction.
            SEL selectID = NSSelectorFromString(@"setSelectedTabID:");
            NSMethodSignature *idSig = [guide methodSignatureForSelector:selectID];
            if (s.verifiedID.length && !verifiedIDMatches && idSig &&
                idSig.numberOfArguments == 3 && idSig.methodReturnType[0] == 'v' &&
                [idSig getArgumentTypeAtIndex:2][0] == '@' && s.attempts == 1) {
                [UIView performWithoutAnimation:^{
                    ((void (*)(id, SEL, id))objc_msgSend)(guide, selectID, s.verifiedID);
                }];
                NFBExploreReason(s, @"Restoring verified native Trending page");
                __weak NFBExploreNativeState *weak = s;
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)),
                               dispatch_get_main_queue(), ^{ NFBExploreSchedule(weak); });
                return;
            }
            id<UICollectionViewDelegate> delegate = cv.delegate;
            if (![delegate respondsToSelector:@selector(collectionView:didSelectItemAtIndexPath:)] ||
                ([delegate respondsToSelector:@selector(collectionView:shouldSelectItemAtIndexPath:)] &&
                 ![delegate collectionView:cv shouldSelectItemAtIndexPath:ip])) {
                NFBExploreReason(s, @"Native tab selection callback unavailable"); return;
            }
            // UIKit does not send didSelect for a programmatic selection.
            // Use the actual collection's native delegate, not a guessed
            // private Swift method or an artificial page index mapping.
            [UIView performWithoutAnimation:^{
                [cv selectItemAtIndexPath:ip animated:NO scrollPosition:UICollectionViewScrollPositionNone];
                [delegate collectionView:cv didSelectItemAtIndexPath:ip];
            }];
            NFBExploreReason(s, @"Requested native Trending selection");
            __weak NFBExploreNativeState *weak = s;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)),
                           dispatch_get_main_queue(), ^{ NFBExploreSchedule(weak); });
            return;
        }
        // Never cache the old Guide ID as Trending simply because the
        // pager moved without updating that ID. It is safe to retain the
        // confirmed index and re-identify the page by its actual position.
        BOOL staleReloadID = s.initialReloadRequested &&
            s.initialReloadBeforeID.length &&
            [s.initialReloadBeforeID isEqualToString:selectedID];
        if (selectedID.length && !staleReloadID &&
            (verifiedIDMatches || callbackIDChanged || reloadIDChanged ||
             (!s.initialReloadRequested && uiSelected))) {
            s.verifiedID = selectedID;
        } else if (s.verifiedID.length && !verifiedIDMatches) {
            s.verifiedID = nil;
        }
        s.initialReloadPending = NO;
        // Keep the pre-reload ID for this Guide's lifetime so that a later
        // layout pass cannot accidentally cache a still-stale ID.
        if (!s.initialReloadRequested) s.initialReloadBeforeID = nil;
        s.initialReloadTried = YES;
        s.pageVerified = YES;
        s.attempts = 0;
        s.beforeID = nil;
        // Snapshot UIKit state before the native setter can change it.
        for (UIScrollView *sv in [pagerScrolls arrayByAddingObject:cv])
            if (![s.scrolls objectForKey:sv]) [s.scrolls setObject:@(sv.scrollEnabled) forKey:sv];
        for (UIGestureRecognizer *g in pagerGestures)
            if (![s.gestures objectForKey:g]) [s.gestures setObject:@(g.enabled) forKey:g];
        if (nativePaging) {
            if (s.pagingController != segmented) {
                if (s.pagingController && s.originalPagingEnabled && NFBPagingAccessors(s.pagingController))
                    NFBSetPagingEnabled(s.pagingController, s.originalPagingEnabled.boolValue);
                s.pagingController = segmented;
                s.originalPagingEnabled = @(NFBGetPagingEnabled(segmented));
            }
            if (NFBGetPagingEnabled(segmented)) NFBSetPagingEnabled(segmented, NO);
        }
        // Only after the native page is confirmed: suppress the entire
        // Explore bar (including Trending and its indicator). Keep the
        // existing collection/data source untouched.
        NFBSuppressBar(s);
        for (UIScrollView *sv in [pagerScrolls arrayByAddingObject:cv]) {
            if (sv.scrollEnabled) sv.scrollEnabled = NO;
        }
        for (UIGestureRecognizer *g in pagerGestures) {
            if (g.enabled) g.enabled = NO;
        }
        NFBExploreReason(s, @"Native Trending page confirmed; entire Explore tab bar and horizontal paging disabled");
    } @catch (__unused NSException *ex) {
        NFBRestoreExplore(s);
        s.initialReloadPending = NO;
        NFBExploreReason(s, @"Native Explore API exception; restored normal presentation");
    } @finally {
        s.applying = NO;
    }
}

static void NFBExploreSchedule(NFBExploreNativeState *s) {
    if (!s || s.scheduled || s.applying) return;
    s.scheduled = YES;
    __weak NFBExploreNativeState *weak = s;
    dispatch_async(dispatch_get_main_queue(), ^{
        NFBExploreNativeState *state = weak;
        state.scheduled = NO;
        NFBApplyExplore(state);
    });
}

static NFBExploreNativeState *NFBState(UIViewController *guide) {
    NFBExploreNativeState *s = objc_getAssociatedObject(guide, &NFBExploreGuideKey);
    if (!s && NFBExploreEnabled()) {
        s = [NFBExploreNativeState new];
        s.guide = guide;
        objc_setAssociatedObject(guide, &NFBExploreGuideKey, s, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    return s;
}

static void NFBResumeGuide(UIViewController *guide, BOOL retry) {
    NFBExploreNativeState *s = NFBState(guide);
    if (!s) return;
    s.active = YES;
    if (retry) {
        s.attempts = 0;
        s.beforeID = nil;
    }
    // Apply synchronously where the root is already visible, before the
    // first rendered frame after returning. Otherwise use lifecycle retries.
    if (NFBGuideVisible(guide)) NFBApplyExplore(s);
    NFBExploreSchedule(s);
    if (retry) {
        __weak NFBExploreNativeState *weak = s;
        for (NSNumber *delay in @[@0.05, @0.2, @0.7, @1.5, @3.0, @5.0]) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delay.doubleValue * NSEC_PER_SEC)),
                           dispatch_get_main_queue(), ^{ NFBExploreSchedule(weak); });
        }
    }
}

static NFBExploreNativeState *NFBStateForBar(UIView *bar) {
    NFBExploreNativeState *s = objc_getAssociatedObject(bar, &NFBExploreBarKey);
    if (s) return s;
    UIViewController *owner = NFBViewOwner(bar);
    UINavigationController *nav = [owner isKindOfClass:UINavigationController.class] ?
        (UINavigationController *)owner : owner.navigationController;
    if (!NFBIsNamedClass(nav, @"T1GuideNavigationController")) return nil;
    UIViewController *guide = NFBFindGuide(nav.topViewController, 7);
    if (!guide) return nil;
    s = NFBState(guide);
    if (s && NFBGuideVisible(guide)) s.active = YES;
    return s;
}

%group NFBExploreNative
%hook NFBExploreGuide
- (void)viewWillAppear:(BOOL)animated {
    %orig;
    NFBResumeGuide((UIViewController *)self, YES);
}
- (void)viewDidAppear:(BOOL)animated {
    %orig;
    NFBResumeGuide((UIViewController *)self, YES);
}
- (void)viewDidLayoutSubviews {
    %orig;
    NFBExploreNativeState *s = NFBState((UIViewController *)self);
    // On the first visible layout, attempt the verified initial selection
    // before deferring to the normal asynchronous maintenance pass.
    if (s && s.active && !s.initialReloadTried && !s.pageVerified &&
        NFBGuideVisible(s.guide)) NFBApplyExplore(s);
    NFBExploreSchedule(s);
}
- (void)viewDidDisappear:(BOOL)animated {
    %orig;
    NFBExploreNativeState *s = objc_getAssociatedObject(self, &NFBExploreGuideKey);
    s.active = NO;
    NFBRestoreExplore(s);
    // Do not discard the last verified native tab ID or collection identity.
}
%end

%hook NFBExploreBar
- (void)setHidden:(BOOL)hidden {
    %orig(NFBSuppressingBar((UIView *)self) ? YES : hidden);
}
- (CGSize)intrinsicContentSize {
    CGSize size = %orig;
    if (NFBSuppressingBar((UIView *)self)) size.height = 0;
    return size;
}
- (CGSize)sizeThatFits:(CGSize)size {
    CGSize result = %orig;
    if (NFBSuppressingBar((UIView *)self)) result.height = 0;
    return result;
}
- (void)didMoveToWindow {
    %orig;
    NFBExploreSchedule(NFBStateForBar((UIView *)self));
}
- (void)layoutSubviews {
    %orig;
    NFBExploreSchedule(NFBStateForBar((UIView *)self));
}
%end

%hook NFBExploreNav
- (void)viewDidAppear:(BOOL)animated {
    %orig;
    UIViewController *guide = NFBFindGuide(((UINavigationController *)self).topViewController, 7);
    if (guide && NFBGuideVisible(guide)) NFBResumeGuide(guide, YES);
}
- (void)viewDidLayoutSubviews {
    %orig;
    UIViewController *guide = NFBFindGuide(((UINavigationController *)self).topViewController, 7);
    if (guide && NFBGuideVisible(guide)) {
        NFBExploreNativeState *s = NFBState(guide);
        if (s) s.active = YES;
        NFBExploreSchedule(s);
    }
}
%end
%end

%ctor {
    @autoreleasepool {
        Class guide = NSClassFromString(@"T1TwitterSwift.GuideContainerViewController");
        if (!guide) guide = NSClassFromString(@"_TtC14T1TwitterSwift28GuideContainerViewController");
        Class bar = NSClassFromString(@"TFNUISwift.LegacySegmentedTabBarView");
        if (!bar) bar = NSClassFromString(@"_TtC10TFNUISwift25LegacySegmentedTabBarView");
        Class nav = NSClassFromString(@"T1GuideNavigationController");
        if (guide && bar && nav && [guide isSubclassOfClass:UIViewController.class] &&
            [bar isSubclassOfClass:UIView.class] && [nav isSubclassOfClass:UINavigationController.class]) {
            %init(NFBExploreNative, NFBExploreGuide=guide, NFBExploreBar=bar, NFBExploreNav=nav);
        }
    }
}
