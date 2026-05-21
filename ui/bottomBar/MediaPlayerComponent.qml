import QtQuick 2.15
import QtMultimedia

Item {
    id: mediaplayer

    property bool isPlaying: false

    property int currentSongIndex: 0
    property int currentPosition: 0

    // property bool drawerOpen: false

    property var songs: [
        {
            title: "Blue Eyes",
            artist: "Honey Singh",
            cover: "qrc:/qt/qml/teslaui/ui/assets/album.png",
            songDuration: Math.floor(songplayer.duration / 1000),
            audio: "qrc:/qt/qml/teslaui/ui/assets/audio/song.mp3"
        },
        {
            title: "Starboy",
            artist: "The Weeknd",
            cover: "qrc:/qt/qml/teslaui/ui/assets/album1.png",
            songDuration: Math.floor(songplayer.duration / 1000),
            audio: "qrc:/qt/qml/teslaui/ui/assets/audio/song1.mp3"
        },
        {
            title: "Believer",
            artist: "Imagine Dragons",
            cover: "qrc:/qt/qml/teslaui/ui/assets/album2.png",
            songDuration: Math.floor(songplayer.duration / 1000),
            audio: "qrc:/qt/qml/teslaui/ui/assets/audio/song2.mp3"
        }
    ]

    MediaPlayer {
        id: songplayer

        source: songs[currentSongIndex].audio

        audioOutput: AudioOutput {
            id: mediaaudio

            volume: audiocontroller.volumeLevel / 10
        }

        onPositionChanged: function() {
            currentPosition = songplayer.position / 1000
        }

        onPlaybackStateChanged: function() {
            isPlaying = songplayer.playbackState === MediaPlayer.PlayingState
        }

        onMediaStatusChanged:  {
            if(songplayer.mediaStatus === MediaPlayer.EndOfMedia)
            {
                currentSongIndex++

                if (currentSongIndex >= songs.length) {
                    currentSongIndex = 0
                }

                currentPosition = 0

                songplayer.play()
            }
        }
    }

    Column
    {
        anchors {
            fill: parent
            // margins: 6
        }

        spacing: 8

        Item
        {
            width: parent.width
            height: 36

          Row
          {
            anchors.centerIn: parent

            spacing: 24

                Image {
                    width: 30
                    height: 30

                    fillMode: Image.PreserveAspectFit

                    source: songs[currentSongIndex].cover

                    anchors.verticalCenter: parent.verticalCenter
                }

                Column
                {
                    anchors.verticalCenter: parent.verticalCenter

                    spacing: 3

                    Text {
                        text: songs[currentSongIndex].title

                        color: "white"
                        font.pixelSize: 10
                        font.bold: true
                    }

                    Text {
                        text: songs[currentSongIndex].artist

                        color: "#AAAAAA"
                        font.pixelSize: 8
                    }

                    Text {
                        text:
                            Math.floor(currentPosition / 60)
                            + ":"
                            + (currentPosition % 60 < 10 ? "0" : "")
                            + (currentPosition % 60)
                            + "/"
                            + (songs[currentSongIndex].songDuration / 60 >= 1 ? (Math.floor(songs[currentSongIndex].songDuration / 60) + ":" + (songs[currentSongIndex].songDuration % 60 < 10 ? 0: "") + songs[currentSongIndex].songDuration % 60): "00:" + Math.floor(songs[currentSongIndex].songDuration % 60))

                        color: "#777"
                        font.pixelSize: 7
                    }
                }

                Row {

                    id: playbackcontrols

                    spacing: 12

                    anchors.verticalCenter: parent.verticalCenter

                    Rectangle {
                        width: 28
                        height: 28
                        radius: width / 2

                        color: "#222"

                        Image {
                            anchors.centerIn: parent

                            width: 11
                            height: 11

                            source: "qrc:/qt/qml/teslaui/ui/assets/playprevious.png"
                        }

                        MouseArea {
                            anchors.fill: parent

                            hoverEnabled: true

                            onEntered: parent.scale = 1.1
                            onExited: parent.scale = 1.0

                            onClicked: {

                                currentSongIndex--

                                if (currentSongIndex < 0) {
                                    currentSongIndex = songs.length - 1
                                }

                                currentPosition = 0

                                songplayer.stop()
                                songplayer.play()
                            }
                        }

                        Behavior on scale {
                            NumberAnimation {
                                duration: 120
                            }
                        }
                    }

                    Rectangle {
                        width: 28
                        height: 28
                        radius: width / 2

                        color: "#333"

                        Image {
                            anchors.centerIn: parent

                            width: 28
                            height: 28

                            source: isPlaying
                                    ? "qrc:/qt/qml/teslaui/ui/assets/pause.png"
                                    : "qrc:/qt/qml/teslaui/ui/assets/play.png"
                        }

                        MouseArea {
                            anchors.fill: parent

                            hoverEnabled: true

                            onEntered: parent.scale = 1.1
                            onExited: parent.scale = 1.0

                            onClicked: {
                                if(songplayer.playbackState === MediaPlayer.PlayingState)
                                {
                                    songplayer.pause()
                                }
                                else
                                {
                                    songplayer.play()
                                }
                            }
                        }

                        Behavior on scale {
                            NumberAnimation {
                                duration: 120
                            }
                        }
                    }

                    Rectangle {
                        width: 28
                        height: 28
                        radius: width / 2

                        color: "#222"

                        Image {
                            anchors.centerIn: parent

                            width: 13
                            height: 13

                            source: "qrc:/qt/qml/teslaui/ui/assets/playnext.png"
                        }

                        MouseArea {
                            anchors.fill: parent

                            hoverEnabled: true

                            onEntered: parent.scale = 1.1
                            onExited: parent.scale = 1.0

                            onClicked: {

                                currentSongIndex++

                                if (currentSongIndex >= songs.length) {
                                    currentSongIndex = 0
                                }

                                currentPosition = 0

                                songplayer.stop()
                                songplayer.play()
                            }
                        }

                        Behavior on scale {
                            NumberAnimation {
                                duration: 120
                            }
                        }
                    }

                    // Rectangle {

                    //     width: 28
                    //     height: 28
                    //     radius: width / 2

                    //     color: "#222"

                    //     Text {
                    //         anchors.centerIn: parent

                    //         text: "≡"

                    //         color: "white"

                    //         font.pixelSize: 14
                    //     }

                    //     MouseArea {
                    //         anchors.fill: parent

                    //         onClicked: {
                    //             drawerOpen = !drawerOpen
                    //         }
                    //     }
                    // }
                }
            }
        }

        Rectangle
        {
            id: progressbar

            width: 150
            height: 5
            radius: 2

            anchors.right: parent.right
            anchors.rightMargin: parent.width * 0.17

            // anchors.horizontalCenter: parent.horizontalCenter

            color: "#333"

            Rectangle {
                height: parent.height
                radius: 2

                width:
                    (currentPosition
                     / songs[currentSongIndex].songDuration)
                     * parent.width

                color: "#3498db"
            }

            MouseArea {
                anchors.fill: parent

                onClicked: function(mouse) {

                    var ratio = mouse.x / progressbar.width

                    songplayer.position = ratio * songplayer.duration

                }
            }
        }
    }

    // Rectangle {
    //     id: songdrawer

    //     width: drawerOpen ? 200 : 0
    //     height: parent.height

    //     anchors {
    //         top: parent.top
    //         bottom: parent.bottom
    //         right: parent.right
    //     }

    //     radius: 12

    //     color: "#111"

    //     border.color: "#222"

    //     clip: true

    //     Behavior on width {
    //         NumberAnimation {
    //             duration: 250
    //         }
    //     }

    //     ListView {
    //         anchors.fill: parent

    //         anchors.margins: 2

    //         spacing: 8

    //         model: songs

    //         delegate: Rectangle {

    //             width: songdrawer.width - 20
    //             height: 55

    //             radius: 8

    //             color: index === currentSongIndex
    //                    ? "#222"
    //                    : "#181818"

    //             Row {
    //                 anchors.verticalCenter: parent.verticalCenter
    //                 anchors.left: parent.left
    //                 anchors.leftMargin: 10

    //                 spacing: 10

    //                 Image {
    //                     width: 34
    //                     height: 34

    //                     fillMode: Image.PreserveAspectFit

    //                     source: modelData.cover
    //                 }

    //                 Column {

    //                     anchors.verticalCenter: parent.verticalCenter

    //                     spacing: 3

    //                     Text {
    //                         text: modelData.title

    //                         color: "white"

    //                         font.pixelSize: 10
    //                         font.bold: true
    //                     }

    //                     Text {
    //                         text: modelData.artist

    //                         color: "#888"

    //                         font.pixelSize: 8
    //                     }
    //                 }
    //             }

    //             MouseArea {
    //                 anchors.fill: parent

    //                 hoverEnabled: true

    //                 onEntered: parent.scale = 1.02
    //                 onExited: parent.scale = 1.0

    //                 onClicked: {

    //                     currentSongIndex = index

    //                     currentPosition = 0

    //                     songplayer.stop()
    //                     songplayer.play()

    //                     drawerOpen = !drawerOpen
    //                 }
    //             }

    //             Behavior on scale {
    //                 NumberAnimation {
    //                     duration: 120
    //                 }
    //             }
    //         }
    //     }
    // }
}