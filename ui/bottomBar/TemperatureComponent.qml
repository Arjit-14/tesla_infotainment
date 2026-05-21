import QtQuick 2.15

Item {

    property string fontColor: "#f0f0f0"
    property var temperatureController

    width: 90 * (parent.width / 1280)

    // Rectangle
    // {
    //     anchors
    //     {
    //         left: decrementbutton.left
    //         right: incrementbutton.right
    //     }

    //     Component.onCompleted: console.log(width)
    // }

    Rectangle
    {
        id: decrementbutton

        anchors {
            left: parent.left
            top: parent.top
            bottom: parent.bottom
        }

        width: height / 2
        color: "black"

        Text {
            id: decrementtext

            anchors.centerIn: parent

            text: "<"

            font.pixelSize: 12
            color: fontColor
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                temperatureController.incrementTargetTemperature(-1)
            }
        }
    }

    Text {
        id: targettemperaturetext

        anchors {
            left: decrementbutton.right
            leftMargin: 15
            verticalCenter: parent.verticalCenter
        }

        color: fontColor

        font.pixelSize: 24

        text: temperatureController.targetTemperature
    }

    Rectangle
    {
        id: incrementbutton

        anchors {
            left: targettemperaturetext.right
            leftMargin: 15
            top: parent.top
            bottom: parent.bottom
        }

        width: height / 2
        color: "black"

        Text {
            id: incrementtext

            anchors.centerIn: parent

            text: ">"

            font.pixelSize: 12
            color: fontColor
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                temperatureController.incrementTargetTemperature(1)
            }
        }
    }
}


