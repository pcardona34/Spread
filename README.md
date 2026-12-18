# Spread

An AGNoStep Application
(c) 2026 - Patrick Cardona

Thanks for the GNUstep Developers Community.  
This is Free and Open Source software.  
Read License in the root directory.

## What is Spread?

Spread is a SpreadSheet (sc) xembedded.
It handles sheets with the `.sc` extension.

## Dependencies

Spread needs:

- *xserver-xorg*: Xorg because we use Xembed;
- *xdotool* to simulate key press;
- A complete *GNUstep System*;
- *Renaissance* framework;
- *sc* (the Unix CLI spreadsheet): we build it from a recent repo:  
  <https://github.com/n-t-roff/sc.git>
- *enscript* and *ghostscript* to process asc listing and printing.

## How to install

1. Run [agnostep-apps-manager](../../../agnostep-apps-manager)
2. Select the category: *agnostep-applications*
3. Select the application: *Meteo*
4. Read info.
5. Confirm the installation.

## Kown issues

- To save and close the current sheet, you have to clic into the window view (not its title bar) and then use menu  `Sheets/Save and Close`. Alternate method is to use keys `ZZ` in the same context.

## Changes

### Version 0.2

- Added `print` menu.
- Added `Save and Close` menu to replace previous `Save` and `Close`. 
- Added *QuickRef*  available from menu `Info/Help...`: English and French localizations.
