#import "../HookHelpers.h"

<<<<<<< /tmp/tmp.pUHyCDrk79
extern NSString* const testAlertVersionKey;
extern BOOL testAlertScheduled;
=======
// Shared by the lifecycle hooks and the overlay's authentication callback.
>>>>>>> /tmp/tmp.1z26qowmCT
extern BOOL padlockAuthenticated;
extern AuthViewController* padlockController;
UIWindow* activeKeyWindow(void);
void showPadlockOverlay(void);
void removePadlockOverlay(void);
NSString* testAlertVersion(void);
void scheduleTestAlertIfNeeded(void);
void stripLaunchRevealMask(UIView* view);
