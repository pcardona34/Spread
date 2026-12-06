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
### Implementation: MyDelegate.m
####################################################
*/

#import <AppKit/AppKit.h>
#import "MyDelegate.h"
#import "SheetController.h"

@implementation MyDelegate

- (instancetype) init 
{    
  if ((self = [super init])) 
    {        
      sheetController = [[SheetController alloc] init];
      }    
    return self;
}


- (BOOL)application:(NSApplication *)sender openFile:(NSString *)fileName
{
    NSLog(@"Open request: %@", fileName);

    if ([[fileName pathExtension] isEqualToString:@"sc"]) {
        [sheetController openWithPath:fileName];
        return YES;
    }
    return NO;
}


/* **************************************************************************** */
/*
 * showSheet: performed from menu
 *
 ****************************************************************************** */
 
- (void) showSheet: (id) sender
{
  [sheetController openSheet: nil];
}

- (void) keySim: (NSString *) key
{
	NSLog(@"We simulate a Key: %@", key);
	                         
	NSTask *sendKey = [[NSTask alloc] init];
       [sendKey setLaunchPath:@"/usr/local/bin/spread_xdo.sh"];
       [sendKey setArguments:[NSArray arrayWithObjects:
                                      key,
										  nil]];
	    [sendKey launch];
}

- (IBAction) closeSheet: (id)sender
{ 
	[self keySim: @"q"];
}

- (IBAction) saveSheet: (id) sender
{ 
	[self keySim: @"P"];
}

- (IBAction) newSheet: (id) sender
{
	[sheetController newSheet];
}

- (IBAction) showBuiltInHelp: (id) sender 
{
	NSLog(@"showBuiltInHelp is called...");
	[self keySim: @"0x003f"];
}


/* ************************************************************************* */
/*
 * Standard method to prepare the UI 
 * from the delegate: applicationDidFinishLaunching
 *
 **************************************************************************** */

- (void) applicationDidFinishLaunching:(NSNotification *)notification 
{
  // Uncomment to debug
 // NSLog(@"Application did finish launching");
 
}

- (void) dealloc 
{    
  [sheetController release];
  [super dealloc];
}

@end
