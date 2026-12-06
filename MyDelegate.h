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
 // An NSImage for the Icon
 NSString *currentLocation;
 SheetController *sheetController;
}

- (IBAction) showSheet: (id) sender;
- (IBAction) saveSheet: (id)sender;
- (IBAction) closeSheet: (id)sender;
- (IBAction) newSheet: (id) sender;
- (IBAction) showBuiltInHelp: (id) sender;

@end
