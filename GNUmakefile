include $(GNUSTEP_MAKEFILES)/common.make

#
# Application
#
VERSION = 0.2
PACKAGE_NAME = Spread
APP_NAME = Spread
Spread_APPLICATION_ICON = Spread.tiff 

#
# Resource files
#
Spread_RESOURCE_FILES = \
Resources/Spread.tiff \
Resources/FileIcon_Sheet.tiff \
Resources/Menu-GNUstep.gsmarkup \
Resources/Menu-OSX.gsmarkup \
Resources/TargetWindow.gsmarkup \
Resources/English.lproj \
Resources/French.lproj

#
# Header files
#
Spread_HEADER_FILES = \
MyDelegate.h \
SheetController.h

#
# Objective-C Class files
#
Spread_OBJC_FILES = \
MyDelegate.m \
SheetController.m

#
# Other sources
#
Spread_OBJC_FILES += \
Main.m

#
# Localization
#
Spread_LANGUAGES = Resources/English Resources/French

#
#  Lib Renaissance
#
ifeq ($(FOUNDATION_LIB), apple)
  ADDITIONAL_INCLUDE_DIRS += -framework Renaissance
  ADDITIONAL_GUI_LIBS += -framework Renaissance
else
  ADDITIONAL_LIB_DIRS += -L$(GNUSTEP_LOCAL_LIBRARIES)
  ADDITIONAL_GUI_LIBS += -Wl,--no-as-needed -lRenaissance -Wl,--as-needed

endif

#
# Makefiles
#
include $(GNUSTEP_MAKEFILES)/application.make
