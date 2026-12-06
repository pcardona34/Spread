/* 
####################################################
### AGNoStep  Applications
### (c) 2026 Patrick Cardona
### Author: Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This application is free software.
### Read complete License in the root directory.
####################################################

####################################################
### Spread.app
### Interface: SheetController.h
####################################################
*/

#import <AppKit/AppKit.h>

@interface SheetController : NSObject

{
	IBOutlet NSWindow *targetWindow;
	NSTask *bridge;
}

- (IBAction) openSheet: (id)sender;
- (void) displaySheet;
- (void) waitForHelperAndClose;
- (void) closeWindow;
- (BOOL) checkHelper;
- (void) openWithPath: (NSString *) filePath;
- (void) newSheet;
 
@end