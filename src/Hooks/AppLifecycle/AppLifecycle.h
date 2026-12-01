#import "../HookHelpers.h"

<<<<<<< /tmp/tmp.oSvVdb2pOV
extern NSString* const testAlertVersionKey;
extern BOOL testAlertScheduled;
=======
// Shared by the lifecycle hooks and the overlay's authentication callback.
>>>>>>> /tmp/tmp.jyEZWeKSNY
extern BOOL padlockAuthenticated;
extern AuthViewController* padlockController;
UIWindow* activeKeyWindow(void);
void showPadlockOverlay(void);
void removePadlockOverlay(void);
NSString* testAlertVersion(void);
void scheduleTestAlertIfNeeded(void);
void stripLaunchRevealMask(UIView* view);
