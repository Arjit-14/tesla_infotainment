import QtQuick 2.15

Item {

    property string fontColor: "#f0f0f0"

    Connections {
        target: audiocontroller

        function onVolumeLevelChanged()
        {
            // console.log("test")

            visibletimer.stop()

            volumeicon.visible = false

            visibletimer.start()
        }
    }

    Timer {
        id: visibletimer

        interval: 500
        repeat: false

        onTriggered: {
            volumeicon.visible = true
        }
    }

    width: 106 * (parent.width / 1280)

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
            right: volumeicon.left
            rightMargin: 15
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
                audiocontroller.incrementVolume(-1)
            }
        }
    }

    Image {
        id: volumeicon

        height: parent.height * 0.5
        fillMode: Image.PreserveAspectFit

        anchors {
            right: incrementbutton.left
            rightMargin: 15
            verticalCenter: parent.verticalCenter
        }

        source: {
          if(audiocontroller.volumeLevel === 0)
              return "qrc:/qt/qml/teslaui/ui/assets/audio0.png"
          else if (audiocontroller.volumeLevel <= 5)
              return "qrc:/qt/qml/teslaui/ui/assets/audio2.png"
          else
              return "qrc:/qt/qml/teslaui/ui/assets/audio3.png"
        }
    }

    Text {
        id: volumetextlabel

        visible: !volumeicon.visible

        anchors {
            centerIn: volumeicon
        }

        color: fontColor
        font.pixelSize: 24

        text: audiocontroller.volumeLevel
    }

    Rectangle
    {
        id: incrementbutton

        anchors {
            right: parent.right
            rightMargin: 15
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
                audiocontroller.incrementVolume(1)
            }
        }
    }
}


