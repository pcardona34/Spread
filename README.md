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

- Xorg because we use Xembed;
- A complete GNUstep System;
- Renaissance framework;
- sc (the Unix CLI spreadsheet): we build it from a recent repo:  
  <https://github.com/n-t-roff/sc.git>

## How to install

1. Run [agnostep-apps-manager](../../../agnostep-apps-manager)
2. Select the category: *agnostep-applications*
3. Select the application: *Meteo*
4. Read info.
5. Confirm the installation.

## Kown issues

- To close the current sheet, you have to clic into the window view (not its title bar) and then use menu  `Sheets/Close`. Alternate method is to use key `q` in the same context.
- To close the current sheet, you have to clic into the window view (not its title bar) and then use menu  `Sheets/Save`. Alternate method is to use key `P` in the same context.