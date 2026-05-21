import QtQuick
import QtLocation
import QtPositioning

import "ui/bottomBar"
import "ui/rightScreen"
import "ui/leftScreen"


Window {
    width: 1280
    height: 720
    visible: true
    title: qsTr("Tesla Infotainment")

    RightScreen {
        id: rightscreen
    }

    LeftScreen {
        id: leftscreen
    }

    BottomBar {
        id: bottombar
    }
}
