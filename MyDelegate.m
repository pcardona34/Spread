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

- (void) oneKeySim: (NSString *) key
{
	NSLog(@"We simulate a Key: %@", key);
	                         
	NSTask *sendKey = [[NSTask alloc] init];
       [sendKey setLaunchPath:@"/usr/local/bin/spread_xdo.sh"];
       [sendKey setArguments:[NSArray arrayWithObjects:
                                      key,
										  nil]];
	    [sendKey launch];
}

- (IBAction) saveSheetAndClose: (id) sender
{ 
	[self oneKeySim: @"Z"];
	[NSThread sleepForTimeInterval: 0.5];
	[self oneKeySim: @"Z"];
}

- (IBAction) newSheet: (id) sender
{
	[sheetController newSheet];
}

- (IBAction) showBuiltInHelp: (id) sender 
{
	NSLog(@"showBuiltInHelp is called...");
	[self oneKeySim: @"0x003f"];
}

- (IBAction) printSheet: (id) sender
{
	// We save changes first
	[self oneKeySim: @"P"];
	[NSThread sleepForTimeInterval: 0.5];
	[self oneKeySim: @"Return"];
	[NSThread sleepForTimeInterval: 0.2];
	
	//We try to create printable file
	[self oneKeySim: @"W"];
	[NSThread sleepForTimeInterval: 0.5];
	[self oneKeySim: @"Return"];
	[NSThread sleepForTimeInterval: 2.5];
	
	/* Default user Documents folder */
   NSString *userName =  NSUserName();
   NSString *homeDir = NSHomeDirectoryForUser(userName);
   NSString *docDir = [homeDir stringByAppendingString: @"/Documents"];
	
	NSOpenPanel *openPanel = [[[NSOpenPanel alloc] init] autorelease];
	[openPanel setDirectory: docDir];
	[openPanel setRequiredFileType: @"asc"];
	[openPanel runModal];
	NSString *printableSheetPath = [openPanel filename];
	if (printableSheetPath != nil) {
		NSLog(@"We got it: %@", printableSheetPath);
		NSTask *printTask = [[[NSTask alloc] init] autorelease];
		[printTask setLaunchPath: @"/usr/local/bin/spread_print.sh"];
		[printTask setArguments: [NSArray arrayWithObjects:
		                                   printableSheetPath,
		                                   nil]];
		[printTask launch];
		}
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
