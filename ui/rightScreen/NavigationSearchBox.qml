import QtQuick 2.15

Rectangle {

    signal destinationSelected(string destination)

    id: navsearchbox

    color: "#f0f0f0"

    radius: 10

    Image
    {
    id: searchicon
    source: "qrc:/qt/qml/teslaui/ui/assets/search.png"

    anchors {
        left: parent.left
        leftMargin: 25

        verticalCenter: parent.verticalCenter
    }

    height: parent.height * 0.45
    fillMode: Image.PreserveAspectFit
    }

    Text {
        id: navigationplaceholdertext

        text: "Navigate"

        color: "#A2A0A0"

        anchors {
            verticalCenter: parent.verticalCenter
            left: searchicon.left
            leftMargin: 30
        }

        visible: navigationtextinput.text === "" ? true : false
    }

    TextInput {
        id: navigationtextinput

        anchors {
            top: parent.top
            bottom: parent.bottom
            right: parent.right
            left: searchicon.left
            leftMargin: 30
        }

        verticalAlignment: Text.AlignVCenter
        font.pixelSize: 16

        clip: true

        onAccepted: {
            destinationSelected(text)
        }
    }

    Rectangle {
        id: suggestionbox

        width: parent.width
        height: suggestediconscolumn.childrenRect.height


        anchors {
            top: parent.bottom
            topMargin: 5
        }

        radius: 10
        color: "white"

        visible: navigationtextinput.activeFocus && navigationtextinput.text.length > 0 && suggestediconscolumn.childrenRect.height > 0

        Column {
            id: suggestediconscolumn

            Repeater {
                model: RouteData.destinations

                delegate: Rectangle {
                    width: suggestionbox.width
                    height: 40

                    color: "transparent"

                    visible: modelData.toLowerCase().includes(navigationtextinput.text.toLowerCase())

                    Text {
                        anchors.centerIn: parent
                        text: modelData
                    }

                    MouseArea {
                        anchors.fill: parent

                        onClicked:  {
                            navigationtextinput.text = modelData

                            destinationSelected(modelData)

                            navigationtextinput.text = ""
                            navigationtextinput.focus = false
                        }
                    }
                }
            }
        }
    }
}

