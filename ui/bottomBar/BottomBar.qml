import QtQuick 2.15

Rectangle {
    id: bottombar

    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom

    height: parent.height / 12

    color: "black"

    Image {
        id: carsettingsicon

        anchors {
            left: parent.left
            leftMargin: 30
            verticalCenter: parent.verticalCenter
        }

        height: parent.height * 0.95
        // width: 50

        fillMode: Image.PreserveAspectFit

        source: "qrc:/qt/qml/teslaui/ui/assets/car.png"
    }

    TemperatureComponent {
        id: drivertemperaturecontrol

        anchors {
            top: parent.top
            bottom: parent.bottom
            left: carsettingsicon.right
            leftMargin: 150
        }

        temperatureController: drivertemp
    }

    MediaPlayerComponent {
        id: mediaplayer

        anchors {
            top: parent.top
            bottom: parent.bottom

            horizontalCenter: parent.horizontalCenter

            topMargin: 5
            bottomMargin: 5
        }

        width: parent.width * 0.32
        // height: parent.height
    }

    TemperatureComponent {
        id: passengertemperaturecontrol

        anchors {
            top: parent.top
            bottom: parent.bottom
            right: volumecontrol.left
            rightMargin: 150
        }

        temperatureController: passengertemp
    }

    VolumeControlComponent {
        id: volumecontrol

        anchors {
            right: parent.right
            rightMargin: 30
            top: parent.top
            bottom: parent.bottom
        }

    }
}

