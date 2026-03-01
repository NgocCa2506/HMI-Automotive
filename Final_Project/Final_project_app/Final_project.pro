QT += quick quickcontrols2

CONFIG += c++11

# Translation files
TRANSLATIONS += app_vi.ts \
                app_en.ts

# Resources
RESOURCES += qml.qrc

SOURCES += \
    main.cpp

HEADERS += \
    translatormanager.h

# Additional import path used to resolve QML modules in Qt Creator's code model
QML_IMPORT_PATH =

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target
