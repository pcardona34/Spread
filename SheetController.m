/* 
####################################################
### AGNoStep  -  Applications
### (c) 2026 - Patrick Cardona
### Author: Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This application is free software.
### Read complete License in the root directory.
####################################################

####################################################
### Spread.app
### SheetController
### Implementation
####################################################
*/

#import <AppKit/AppKit.h>
#import <X11/Xlib.h>
#import <Renaissance/Renaissance.h>
#import "SheetController.h"

@implementation SheetController : NSObject

- (BOOL) checkHelper 
{
  NSString *spreadHelper = @"/usr/local/bin/spread_socket";
  NSLog(@"Checking Helper: %@", spreadHelper);
  NSFileManager *manager = [NSFileManager defaultManager];  
  BOOL exists = [manager fileExistsAtPath: spreadHelper];  
  
  if (exists) {  
    return YES;  
  } else { 
  	NSLog(@"Helper is missing!"); 
    NSAlert *alert = [[[NSAlert alloc] init] autorelease];
    [alert setMessageText: _(@"A Helper is missing")];
    [alert setInformativeText: [NSString stringWithFormat: _(@"The expected helper: %@ was not found."), spreadHelper]];
    [alert runModal];
    [NSApp terminate:nil];
    return NO; // this will never be executed  
  } 
}

- (IBAction) openSheet: (id)sender
{
	[self displaySheet];
}

- (void) openWithPath: (NSString *) filePath 
{
	// Initializing  the Target Window
  [NSBundle loadGSMarkupNamed: @"TargetWindow" owner: self];
  // Ask the backend window for its native X11 window.
  void *ref = [targetWindow windowRef];
  NSString *parentXID = [NSString stringWithFormat:@"%p", ref];
  NSLog(@"Parent XID: %@", parentXID);
  
  bridge = [[NSTask alloc] init];
    [bridge setLaunchPath:@"/usr/local/bin/spread_socket"];
    [bridge setArguments:[NSArray arrayWithObjects:
      parentXID, @"0", @"0", @"900", @"600", filePath, nil]];
      
      NSMutableDictionary *env = [NSMutableDictionary dictionaryWithDictionary:
        [[NSProcessInfo processInfo] environment]];
    [bridge setEnvironment:env];
      
   @try {
    [bridge launch];
      NSLog(@"Socket helper launched");
      
      /* Monitor the task in the background */
        [self performSelectorInBackground:@selector(waitForHelperAndClose) 
                               withObject:nil];
                               
  	} @catch (NSException *exception) {
    NSLog(@"Could not launch task: %@ — %@",
          [exception name], [exception reason]);
	}
}


- (void) displaySheet
{
  if ( [self checkHelper] == YES ){
  
  /* Default user Documents folder */
  NSString *userName =  NSUserName();
  NSString *homeDir = NSHomeDirectoryForUser(userName);
  NSString *docDir = [homeDir stringByAppendingString: @"/Documents"];
  /* sheet to open */
  //Filter
  NSArray *fileTypes = [NSArray arrayWithObjects: @"sc", nil];
  // OpenPanel
  NSOpenPanel *openPanel = [[[NSOpenPanel alloc] init] autorelease];
  [openPanel setDirectory: docDir];
  [openPanel runModalForTypes: fileTypes];
  NSArray *selection = [openPanel filenames];
  NSString *sheetPath = [selection firstObject];
  
  [self openWithPath: sheetPath];
  
  } // end of if

}

- (void) newSheet
{
	if ( [self checkHelper] == YES ){
  
  /* Default user Documents folder */
  NSString *userName =  NSUserName();
  NSString *homeDir = NSHomeDirectoryForUser(userName);
  NSString *docDir = [homeDir stringByAppendingString: @"/Documents"];
  /* sheet to create */
  // SavePanel
  NSSavePanel *savePanel = [[[NSSavePanel alloc] init] autorelease];
  [savePanel setDirectory: docDir];
  [savePanel setRequiredFileType: @"sc"];
  [savePanel runModal];
  NSString *sheetPath = [savePanel filename];
  if (sheetPath != nil) {
  	NSString *content = @"set color colorneg\ngoto A0 A0\n";
  	NSError *error;
  	[content writeToFile: sheetPath
  	         atomically: YES
  	         encoding: NSUTF8StringEncoding
  	         error: &error];
  	[self openWithPath: sheetPath];
  	}
  }
}

- (void) waitForHelperAndClose
{
    [bridge waitUntilExit];
    NSLog(@"Helper exited with status %d", [bridge terminationStatus]);
    
    [self performSelectorOnMainThread:@selector(closeWindow) 
                            withObject:nil 
                         waitUntilDone:NO];
}

- (void) closeWindow
{
    [targetWindow close];
}

@end
