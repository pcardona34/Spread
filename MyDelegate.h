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
### Header: MyDelegate.h
####################################################
*/

#import <Foundation/Foundation.h>
#import <AppKit/AppKit.h>
#import <Renaissance/Renaissance.h>
#import "SheetController.h"

@interface MyDelegate : NSObject <NSApplicationDelegate>
{
 SheetController *sheetController;
}

- (IBAction) showSheet: (id) sender;
- (IBAction) saveSheetAndClose: (id)sender;
- (IBAction) newSheet: (id) sender;
- (void) oneKeySim: (NSString *) key;
- (IBAction) showBuiltInHelp: (id) sender;
- (IBAction) printSheet: (id) sender;

@end
