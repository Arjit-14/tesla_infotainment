cmake_minimum_required(VERSION 3.16)

project(teslaui VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Location Positioning)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appteslaui
    main.cpp
)

qt_add_qml_module(appteslaui
    URI teslaui

    QML_FILES
        Main.qml
        ui/bottomBar/BottomBar.qml
        ui/rightScreen/RightScreen.qml
        ui/leftScreen/LeftScreen.qml

    RESOURCES
        ui/assets/carrender.png
        ui/assets/car.png
        ui/assets/lock.png
        ui/assets/unlock.png
        ui/assets/user.png
        ui/assets/caropen.png
        ui/assets/search.png
        ui/assets/audio2.png
        ui/assets/audio3.png
        ui/assets/audio0.png
        ui/assets/car2.png
        ui/assets/arrow.png
        ui/assets/wheel.png
        ui/assets/charging-station.png
        ui/assets/ecodrive.png
        ui/assets/comfortdrive.png
        ui/assets/speeddrive.png
        ui/assets/album.png
        ui/assets/pause.png
        ui/assets/play.png
        ui/assets/playnext.png
        ui/assets/playprevious.png
        ui/assets/album1.png
        ui/assets/album2.png
        ui/assets/audio/song.mp3
        ui/assets/audio/song1.mp3
        ui/assets/audio/song2.mp3

    SOURCES
        controllers/System.h
        controllers/System.cpp
        QML_FILES ui/rightScreen/NavigationSearchBox.qml
        SOURCES controllers/TemperatureHandler.h controllers/TemperatureHandler.cpp
        QML_FILES ui/bottomBar/TemperatureComponent.qml
        SOURCES controllers/AudioController.h controllers/AudioController.cpp
        QML_FILES ui/bottomBar/VolumeControlComponent.qml
        QML_FILES ui/rightScreen/RouteData.qml
        RESOURCES ui/rightScreen/qmldir
        QML_FILES ui/rightScreen/NavigationManager.qml
        QML_FILES
        QML_FILES ui/bottomBar/MediaPlayerComponent.qml
        SOURCES
        SOURCES controllers/TripController.h controllers/TripController.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appteslaui PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appteslaui
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appteslaui
    PRIVATE Qt6::Quick
    PRIVATE Qt6::Location
    PRIVATE Qt6::Positioning
)

install(TARGETS appteslaui
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
