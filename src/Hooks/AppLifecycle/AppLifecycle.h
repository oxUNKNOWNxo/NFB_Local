#import "../HookHelpers.h"

<<<<<<< /tmp/tmp.uLTz41Tw6H
extern NSString* const testAlertVersionKey;
extern BOOL testAlertScheduled;
=======
// Shared by the lifecycle hooks and the overlay's authentication callback.
>>>>>>> /tmp/tmp.48UDTeFvnu
extern BOOL padlockAuthenticated;
extern AuthViewController* padlockController;
UIWindow* activeKeyWindow(void);
void showPadlockOverlay(void);
void removePadlockOverlay(void);
NSString* testAlertVersion(void);
void scheduleTestAlertIfNeeded(void);
void stripLaunchRevealMask(UIView* view);
