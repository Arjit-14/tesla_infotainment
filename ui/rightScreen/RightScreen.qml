import QtQuick 2.15
import QtLocation
import QtPositioning

import "."

Rectangle {

    id: rightscreen

    anchors {
        top: parent.top
        bottom: bottombar.top
        right: parent.right
    }

    width: parent.width * 2 / 3

    Plugin {
        id: mapplugin
        name: "osm"
    }

    Map {
        id: mapview

        anchors.fill: parent

        plugin: mapplugin

        center: NavigationManager.currentCoordinate

        zoomLevel: 14

        // MapPolyline {
        //     line.width: 3
        //     line.color: "blue"

        //     path: NavigationManager.routePath
        // }

        MapPolyline {
            line.width: 6
            line.color: "blue"

            path: NavigationManager.remainingPath
        }

        MapPolyline {
            line.width: 6
            line.color: "gray"

            path: NavigationManager.completedPath
        }

        MapQuickItem
        {
            id: carmaker

            coordinate: NavigationManager.currentCoordinate

            anchorPoint.x: caricon.width / 2
            anchorPoint.y: caricon.height / 2

            sourceItem: Image {
                id: caricon

                width: 32
                height: 32

                source: "qrc:/qt/qml/teslaui/ui/assets/arrow.png"

                rotation: NavigationManager.bearing

                Behavior on rotation
                {
                    NumberAnimation
                    {
                        duration: 500
                    }
                }
            }


            Behavior on coordinate
            {
                CoordinateAnimation
                {
                    duration: 1000
                }
            }

        }

        Behavior on center
        {
            CoordinateAnimation
            {
                duration: 1000
            }
        }

    }

Rectangle
{
    id: topoverlay

    color: "#AAFFFFFF"
    radius: 10

    anchors {
        top: parent.top
        left: parent.left
        margins: 20
    }

    height: parent.height * 0.16
    width: parent.width * 0.5

    Image {
        id: lockicon

        anchors {
            left: parent.left
            top: parent.top
            margins: 20
        }

        width: parent.width / 30

        fillMode: Image.PreserveAspectFit

        source: ( systemHandler.carLocked ? "qrc:/qt/qml/teslaui/ui/assets/lock.png" : "qrc:/qt/qml/teslaui/ui/assets/unlock.png" )

        MouseArea {
            anchors.fill: parent

            onClicked: {
                systemHandler.setCarLocked(!systemHandler.carLocked)
            }
        }
    }

    Text {
        id: datetimerdisplay

        text: systemHandler.currentTime

        anchors {
            left: lockicon.right
            leftMargin: 40
            bottom: lockicon.bottom
        }

        font.pixelSize: 12
        font.bold: true
        color: "black"
    }

    Text {
        id: outdoortemperaturedisplay

        // text: systemHandler.outDoorTemp + "°C"

        text: NavigationManager.outsideTemperature  + "°C"

        anchors {
            left: datetimerdisplay.right
            leftMargin: 40
            bottom: datetimerdisplay.bottom
        }

        font.pixelSize: 12
        font.bold: true
        color: "black"
    }

    Image {
        id: usericon

        anchors {
            left: outdoortemperaturedisplay.left
            leftMargin: 40
            bottom: outdoortemperaturedisplay.bottom
        }

        width: parent.width / 30

        fillMode: Image.PreserveAspectFit

        source: "qrc:/qt/qml/teslaui/ui/assets/user.png"
    }

    Text {
        id: usernamedisplay

        text: systemHandler.userName

        anchors {
            left: usericon.right
            leftMargin: 5
            bottom: usericon.bottom
        }

        font.pixelSize: 12
        font.bold: true
        color: "black"
    }

    NavigationSearchBox {
        id: navsearchbox

        anchors {
            left: lockicon.left
            top: lockicon.bottom
            topMargin: 10
            bottomMargin: 10
        }

        width: parent.width * 0.6
        height: parent.height * 0.4

        onDestinationSelected: function(destination) {
            NavigationManager.loadRoute(destination)
        }
    }

}

Rectangle {
    id: destinationsummary

    width: parent.width * 0.2
    height: parent.height * 0.15

    radius: 12

    color: "#DDFFFFFF"

    anchors {
        top: parent.top
        right: parent.right
        margins: 10
    }

    Column {
        anchors.fill: parent
        anchors.margins: 12

        spacing: 6

        Text {
            text: "Destination: " + NavigationManager.currentDestination
            font.bold: true
        }

        Text {
            text: "ETA: " + NavigationManager.etaMinutes
        }

        Text {
            text: "Distance: " + NavigationManager.remianingDistance + " km"
        }

        Text {
            text: "Traffic: " + NavigationManager.trafficStatus
        }

        // Text {
        //     text: "Next: " + NavigationManager.nextInstruction
        // }

    }
}

Rectangle
{
    id: navigationinstructionbox

    width: parent.width * 0.20
    height: 50
    radius: 12

    color: "#DDFFFFFF"

    border.color: "#CCCCCC"
    border.width: 1

    anchors
    {
       top: destinationsummary.bottom
       topMargin: 10

       right: destinationsummary.right
    }

    Text {
        anchors.centerIn: parent
        text: NavigationManager.nextInstruction
        color: "black"

        font.bold: true
    }
}

Rectangle {
    id: startbutton

    width: parent.width * 0.1
    height: parent.height * 0.07


    radius: 25

    color: "#1E88E5"

    scale: startmousearea.containsMouse ? 1.05: 1.0

    anchors {
        horizontalCenter: parent.horizontalCenter
        bottom: parent.bottom
        bottomMargin: 30
    }

    Text {
        anchors.centerIn: parent
        text: NavigationManager.navigating ? "Stop" : "Start"
        color: "white"

        font.pixelSize: 18
        font.bold: true
    }

    border.color: "#42A5F5"
    border.width: 1

    Behavior on scale
    {
        NumberAnimation
        {
            duration: 150
        }
    }

    Behavior on color
    {
        ColorAnimation
        {
            duration: 150
        }
    }

    MouseArea {
        id: startmousearea

        anchors.fill: parent

        hoverEnabled: true

        onPressed: {
            startbutton.color = "#1565C0"
        }

        onReleased: {
            startbutton.color = "#1E88E5"

            if(NavigationManager.navigating)
            {
                NavigationManager.stopNavigation()
            }
            else
            {
                NavigationManager.startNavigation()
            }
        }
    }
}


    Rectangle
    {
        id: zoommax

        width: 30
        height: 30

        anchors {
            bottom: parent.bottom
            right: zoommin.left
            rightMargin: 10
            bottomMargin: 20
        }

        radius: 15

        Text {
            anchors.centerIn: parent
            text: "+"

            font.pixelSize: 10
        }

        MouseArea {
            anchors.fill: parent

            hoverEnabled: true

            id: mousearea

            onClicked: mapview.zoomLevel += 1
        }

        color: "#66000000"
        border.color: "#CCCCCC"

        scale: mousearea.containsMouse ? 1.2 : 1.0

        Behavior on scale {
            NumberAnimation {
                duration: 150
            }
        }
    }

    Rectangle
    {
        id: zoommin

        anchors {
            bottom: parent.bottom
            right: parent.right
            rightMargin: 20
            bottomMargin: 20
        }

        width: 30
        height: 30

        radius: 15

        Text {
            anchors.centerIn: parent
            text: "-"

            font.pixelSize: 20
        }

        MouseArea {
            anchors.fill: parent

            hoverEnabled: true

            id: mousearea1

            onClicked: mapview.zoomLevel -= 1
        }

        color: "#66000000"
        border.color: "#CCCCCC"
        scale: mousearea1.containsMouse ? 1.2 : 1.0

        Behavior on scale {
            NumberAnimation {
                duration: 150
            }
        }
    }


    Rectangle {

        width: 90
        height: 40
        radius: 20

        color: "#DDFFFFFF"
        border.color: "#CCCCCC"

        anchors {
            left: parent.left
            bottom: parent.bottom
            margins: 20
        }

        Text {
            text: NavigationManager.currentSpeed + " km/hr"

            anchors.centerIn: parent

            font.pixelSize: 10
            font.bold: true
            color: "black"
        }
    }


}