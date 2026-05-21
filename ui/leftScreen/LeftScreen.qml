import QtQuick 2.15
import "."

Rectangle {
    id: leftscreen

    anchors {
        left: parent.left
        top: parent.top
        right: rightscreen.left
        bottom: bottombar.top
    }

    gradient: Gradient {
        GradientStop {
            position: 0.0

            color: NavigationManager.driverMode === "eco"
                   ? "#e6faf2"
                   : NavigationManager.driverMode === "comfort"
                     ? "#f5f7fa"
                     : "#fff6f2"

        }

        GradientStop {
            position: 0.5

            color: NavigationManager.driverMode === "eco"
                   ? "#c9f0df"
                   : NavigationManager.driverMode === "comfort"
                     ? "#e8edf5"
                     : "#ffd2c2"
        }

        GradientStop {
            position: 1.0

            color: NavigationManager.driverMode === "eco"
                   ? "#9edec3"
                   : NavigationManager.driverMode === "comfort"
                     ? "#dfe9f3"
                     : "#ff8a65"
        }
    }

    Rectangle {
        anchors.fill: parent

        color: "transparent"

        gradient: Gradient {

            GradientStop {
                position: 0.0
                color: "#22000000"
            }

            GradientStop {
                position: 0.5
                color: "transparent"
            }

            GradientStop {
                position: 1.0
                color: "#33000000"
            }
        }
    }


    property bool locked: systemHandler.carLocked
    property bool headlightsOn: false

    property bool tirePopUpVisible: false

    // property int batteryPercent: 82
    // property int estimatedRange: 150
    // property bool charging: false

    // property string driverMode: "comfort"

    property bool driveModePopUpVisible: false
    property int speedLimit: 120

    Image {
        id: carrender

        anchors.centerIn: parent
        width: 0.75 * parent.width
        fillMode: Image.PreserveAspectFit

        source: (locked ? "qrc:/qt/qml/teslaui/ui/assets/carrender.png": "qrc:/qt/qml/teslaui/ui/assets/caropen.png")

    }

    // Rectangle {
    //     id: headlightglow

    //     anchors.fill: parent

    //     color: "transparent"

    //     opacity: leftscreen.headlightsOn ? 1.0 : 0.0

    //     Behavior on opacity {
    //         NumberAnimation {
    //             duration: 250
    //         }
    //     }

    //     Rectangle {
    //         width: carrender.width * 0.12
    //         height: width
    //         radius: width / 2

    //         x: carrender.x + carrender.width * 0.18
    //         y: carrender.y + carrender.height * 0.42

    //         color: "#fff9b0"
    //         opacity: 0.35
    //     }

    //     Rectangle {
    //         width: carrender.width * 0.12
    //         height: width
    //         radius: width / 2

    //         x: carrender.x + carrender.width * 0.70
    //         y: carrender.y + carrender.height * 0.42

    //         color: "#fff9b0"
    //         opacity: 0.35
    //     }
    // }

    Rectangle {
        id: tirepopup

        visible: tirePopUpVisible

        width: 150
        height: 150
        radius: 20

        color: "#DD202124"

        border.color: "#444"
        border.width: 1

        anchors.centerIn: parent

        Column {
            anchors.centerIn: parent
            spacing: 10

            Text {
                text: "FL: 32 PSI"
                color: "white"
            }

            Text {
                text: "FR: 31 PSI"
                color: "white"
            }

            Text {
                text: "RL: 30 PSI"
                color: "white"
            }

            Text {
                text: "RR: 33 PSI"
                color: "white"
            }
        }
    }

    Rectangle {
        id: lockmessage

        width: 120
        height: 40
        radius: 20
        color: locked ? "#2ecc71" : "#e74c3c"

        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30

        Text {
            anchors.centerIn: parent
            color: "white"
            text: locked ? "LOCKED" : "UNLOCKED"
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                systemHandler.setCarLocked(!locked)
            }
        }
    }

        Image
        {
            id: tireimage

            anchors {
                top: parent.top
                left: parent.left
                margins: 10
            }

            source: "qrc:/qt/qml/teslaui/ui/assets/wheel.png"
            width: 30
            height: 30

            MouseArea {
                anchors.fill: parent

                onClicked: {
                    tirePopUpVisible = !tirePopUpVisible
                }
            }
        }

        Image {
            anchors.top: parent.top
            anchors.left: tireimage.right
            anchors.margins: 10
            anchors.topMargin: 15

            source: "qrc:/qt/qml/teslaui/ui/assets/charging-station.png"

            width: 20
            height: 20

            MouseArea {
                anchors.fill: parent

                onClicked: {
                    if(!NavigationManager.navigating)
                    {
                        NavigationManager.charging = !NavigationManager.charging
                    }
                }
            }
        }

        Rectangle {
            color: "transparent"

            id: batterycard

            height: 30
            width: parent.width * 0.5

            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: 10
            anchors.rightMargin: 10

            Row {
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right

                spacing: 10

                Text {
                    text: Math.floor(NavigationManager.batteryPercent) + "%"
                    color: NavigationManager.charging ? "#2ecc71" : "black"
                    font.pixelSize: 12
                }

                Text {
                    text: NavigationManager.charging ? "Charging" : ""
                    color: NavigationManager.charging ? "#2ecc71" : "black"
                    font.pixelSize: 12
                }

                Text {
                    text: "Range: " + NavigationManager.estimatedRange + " km"
                    color: "black"
                    font.pixelSize: 12
                    font.bold: true
                }

                Text {
                    text: "Max Speed: " + speedLimit + " km/hr"
                    color: "black"
                    font.pixelSize: 12
                    font.bold: true
                }

            }
        }

        Rectangle {
            visible: NavigationManager.lowBatteryWarning

            width: 140
            height: 35
            radius: 18

            color: "#E53935"

            anchors {
                top: batterycard.bottom
                right: batterycard.right
                margins: 10
            }

            Text {
                anchors.centerIn: parent

                text: "Low Battery"
                color: "white"

                font.bold: true
            }
        }

        Rectangle {
            id: drivermodebutton

            width: 50
            height: 50
            radius: 25

            color: "transparent"

            border.color: "#555"

            anchors {
                left: parent.left
                bottom: parent.bottom
                bottomMargin: 20
                leftMargin: 20
            }

            Image {
                anchors.centerIn: parent

                width: 26
                height: 26

                source: NavigationManager.driverMode === "eco" ? "qrc:/qt/qml/teslaui/ui/assets/ecodrive.png" : NavigationManager.driverMode === "comfort" ? "qrc:/qt/qml/teslaui/ui/assets/comfortdrive.png" : "qrc:/qt/qml/teslaui/ui/assets/speeddrive.png"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    driveModePopUpVisible = !driveModePopUpVisible
                }
            }
        }

        Rectangle {
            id: drivermodepopup

            z: 999

            visible: driveModePopUpVisible

            width: 60
            height: 170
            radius: 24

            color: "transparent"

            anchors {
                left: drivermodebutton.left
                bottom: drivermodebutton.top
                bottomMargin: 15
            }

            Column {
                anchors.centerIn: parent
                spacing: 8

                Repeater {

                    model: [
                        {
                            mode: "eco",
                            icon: "qrc:/qt/qml/teslaui/ui/assets/ecodrive.png"
                        },
                        {
                            mode: "comfort",
                            icon: "qrc:/qt/qml/teslaui/ui/assets/comfortdrive.png"
                        },
                        {
                            mode: "sport",
                            icon: "qrc:/qt/qml/teslaui/ui/assets/speeddrive.png"
                        }
                    ]

                    Rectangle {
                        width: 40
                        height: 40
                        radius: 20

                        color: NavigationManager.driverMode === modelData.mode  ? "#222": "transparent"

                        border.color: "#666"
                        border.width: 1



                        scale: mousearea.containsMouse ? 1.15 : 1.0

                        Behavior on scale {
                            NumberAnimation {
                                duration: 120
                            }
                        }

                        Image {
                           anchors.centerIn: parent

                           width: 21
                           height: 21

                           source: modelData.icon
                        }

                        MouseArea {
                            id: mousearea

                            hoverEnabled: true

                            anchors.fill: parent
                            onClicked: {
                                NavigationManager.driverMode = modelData.mode

                                if (NavigationManager.driverMode === "eco") {
                                    speedLimit = 90
                                }
                                else if (NavigationManager.driverMode === "comfort") {
                                    speedLimit = 120
                                }
                                else {
                                    speedLimit = 160
                                }

                                driveModePopUpVisible = false
                            }
                        }
                    }
                }
            }
        }


    // Rectangle {
    //     width: 120
    //     height: 40
    //     radius: 20

    //     color: headlightsOn ? "#f1c40f" : "#444"

    //     anchors.bottom: parent.bottom
    //     anchors.left: lockmessage.right
    //     anchors.bottomMargin: 30
    //     anchors.leftMargin: 10

    //     Text {
    //         anchors.centerIn: parent
    //         color: "white"
    //         text: headlightsOn ? "LIGHT ON" : "LIGHT OFF"
    //     }

    //     MouseArea {
    //         anchors.fill: parent
    //         onClicked: {
    //             headlightsOn = !headlightsOn
    //         }
    //     }
    // }

// }

    MouseArea {
        visible: driveModePopUpVisible

        anchors.fill: parent
        z: 998

        onClicked: {
            driveModePopUpVisible = false
        }
    }

}