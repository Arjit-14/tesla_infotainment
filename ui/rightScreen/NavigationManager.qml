pragma Singleton

import QtQuick 2.15
import QtPositioning
import "."

QtObject {

    property var routePath: []

    property var completedPath: []
    property var remainingPath: []

    property int currentRouteIndex: 0

    property var currentCoordinate: QtPositioning.coordinate(12.9344, 77.6057)

    property real bearing: 0

    property string currentDestination: ""
    property string navigationstatus: "idle"

    property string eta: "--"
    property string distance: "--"

    property bool navigating: false
    property bool routeLoaded: false

    property int currentSpeed: 0
    property int remianingDistance: 0
    property int etaMinutes: 0

    property string trafficStatus: "Clear"

    property int outsideTemperature: 37

    property string nextInstruction: "Start Navigation"

    property var navigationInstructions: [
        "Head Straight",
        "Turn Left Ahead",
        "Continue for 500m",
        "Take Slight Right",
        "U Turn Ahead",
        "Destination Ahead"
    ]

    property real batteryPercent: 21
    property int estimatedRange: 320
    property bool charging: false
    property bool lowBatteryWarning: false

    property string driverMode: "comfort"


    property Timer navigationtmer: Timer {

        id: navigationtimer

        interval: 1000
        running: false
        repeat: true

        onTriggered: {

                if(currentRouteIndex < routePath.length - 1)
                {
                    var current = routePath[currentRouteIndex]
                    var next = routePath[currentRouteIndex + 1]

                    var dx = next.longitude - current.longitude
                    var dy = next. latitude - current.latitude

                    bearing = Math.atan2(dx, dy) * 180 / Math.PI

                    currentRouteIndex++

                    currentCoordinate = routePath[currentRouteIndex]

                    completedPath = completedPath.concat([currentCoordinate])

                    remainingPath = routePath.slice(currentRouteIndex)

                    currentSpeed = 35 + Math.floor(Math.random() * 45)

                    if(etaMinutes > 0)
                        etaMinutes--

                    if(remianingDistance > 0)
                        remianingDistance --

                    var trafficOptions = ["Clear", "Moderate", "Heavy"]
                    trafficStatus = trafficOptions[Math.floor(Math.random() * trafficOptions.length)]

                    nextInstruction = navigationInstructions[currentRouteIndex % navigationInstructions.length]

                    if(!charging)
                    {
                        var drainAmount = 0.05

                        if(driverMode === "eco")
                            drainAmount = 0.02

                        else if(driverMode === "comfort")
                            drainAmount = 0.04

                        else if(driverMode === "sport")
                            drainAmount = 0.07

                        if(currentSpeed > 60)
                            drainAmount += 0.03

                        batteryPercent -= drainAmount

                        if (batteryPercent < 0)
                        {
                            batteryPercent = 0
                        }

                        estimatedRange = Math.floor(batteryPercent * 4)

                        lowBatteryWarning = batteryPercent <= 21
                    }
                }
                else
                {
                    navigationstatus = "arrived"

                    navigating = false

                    routeLoaded = false

                    currentSpeed = 0

                    trafficStatus = "Arrived"

                    nextInstruction = "Reached Destination"

                    navigationtimer.stop();
                }
        }
    }

    property Timer weatherTimer: Timer {
        interval: 15000
        running: true
        repeat: true

        onTriggered: {
            var change = Math.random() > 0.7 ? 1 : -1

            outsideTemperature += change

            if(outsideTemperature < 28)
                outsideTemperature = 28

            if(outsideTemperature > 42)
                outsideTemperature = 42

            if(charging)
            {
                batteryPercent += 1

                if(batteryPercent > 100)
                    batteryPercent = 100
            }

            if(!charging)
            {
                batteryPercent -= 0.01
            }

            lowBatteryWarning = batteryPercent <= 21
            estimatedRange = Math.floor(batteryPercent * 4)
        }


    }

    function loadRoute(destination)
    {
       navigationtimer.stop();

        var key = destination.trim().toLowerCase()

        if(key === "cubbon park")
        {
            eta = "14 min"
            distance = "5.2 km"
            routePath = RouteData.savedRoutes["Cubbon Park"]
        }


        else if(key === "lalbagh")
        {
            eta = "9 min"
            distance = "3.1 km"
            routePath = RouteData.savedRoutes["Lalbagh"]
        }


        else if(key === "electronic city")
        {
            eta = "32 min"
            distance = "18 km"
            routePath = RouteData.savedRoutes["Electronic City"]
        }


        else
            return

        completedPath =  [ routePath[0] ]
        remainingPath = routePath

       currentRouteIndex = 0

       currentCoordinate = routePath[0]

        currentDestination = destination

        navigationstatus = "Ready"

        routeLoaded = true
        navigating = false

        remianingDistance = parseInt(distance)
        etaMinutes = parseInt(eta)
        currentSpeed = 0
        trafficStatus = "Moderate"
}

    function startNavigation()
    {
        if(!routeLoaded)
        {
            console.log("no route selected")
            return
        }

        if(navigating)
        {
            console.log("already navigating")
            return
        }

        navigating = true

        navigationstatus = "navigating"

        charging = false

        navigationtimer.start()
    }

    function stopNavigation()
    {
        navigationtimer.stop()

        navigating = false
    }


}
