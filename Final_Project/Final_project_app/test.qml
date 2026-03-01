import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import QtGraphicalEffects 1.12

Window {
    id: windowIVI
    width: 1440
    height: 720
    property alias element1: element1
    property alias colorOverlay: colorOverlay
    property alias element: element
    visible: true
    title: qsTr("IVI Interface")

    property bool isDarkTheme: true
    property string currentLang: "vi"
    property int currentPage: 0

    // Màu sắc theo theme
    property color backgroundColor: isDarkTheme ? "#000000" : "#FFFFFF"
    property color textColor: isDarkTheme ? "#FFFFFF" : "#000000"
    property color secondaryTextColor: isDarkTheme ? "#A0A0A0" : "#606060"
    property color themeColor: isDarkTheme ? "#24272C" : "#F5F5F5"
    property color iconColor: isDarkTheme ? "#FFFFFF" : "#000000"
    property color buttonColor: isDarkTheme ? "#2A2E34" : "#E8E8E8"

    // Music player properties
    property bool isPlaying: false
    property int currentSongIndex: 0
    property int songDuration: 240
    property int currentTime: 0

    // Splash screen properties
    property bool showSplash: true



    Rectangle {
        anchors.fill: parent
        color: backgroundColor
        opacity: showSplash ? 0 : 1

        Behavior on opacity {
            NumberAnimation {
                duration: 800
                easing.type: Easing.InOutQuad
            }
        }

        // Phần menu bên trái - GIỮ NGUYÊN màu đen/trắng
        Rectangle {
            id: leftMenu
            x: 0
            y: 0
            width: 130
            height: 720
            color: isDarkTheme ? "#000000" : "#FFFFFF"


        }

        // Phần nội dung bên phải
        Rectangle {
            id: theme
            x: 130
            y: 10
            width: 1303
            height: 700
            color: themeColor
            radius: 24

            StackLayout {
                id: stackLayout
                anchors.fill: parent
                currentIndex: 0

                // ============ PAGE 0: Climate Control ============
                Item {
                    Rectangle {
                        anchors.fill: parent
                        color: "transparent"

                        // Avatar quay
                        Rectangle {
                            width: 63
                            height: 63
                            radius: width/2
                            anchors.verticalCenterOffset: -300
                            anchors.horizontalCenterOffset: -585
                            clip: true
                            anchors.centerIn: parent

                            Image {
                                id: rotatingAvatar
                                anchors.fill: parent
                                source: "qrc:/Images/face-ivi/Face1.png"
                                rotation: 0

                                NumberAnimation on rotation {
                                    id: rotationAnimation
                                    from: 0
                                    to: 360
                                    duration: 5000
                                    loops: Animation.Infinite
                                    running: isPlaying
                                }
                            }
                        }

                        Text {
                            text: "DA NANG"
                            x: 597
                            y: 15
                            color: textColor
                            font.pixelSize: 25
                        }

                        Text {
                            text: "23°"
                            x: 615
                            y: 50
                            color: textColor
                            font.bold: true
                            font.pixelSize: 49
                        }

                        Text {
                            id: timeText
                            x: 1214
                            y: 35
                            color: textColor
                            font.pixelSize: 25
                            font.bold: true

                            Timer {
                                interval: 60000
                                running: true
                                repeat: true
                                onTriggered: {
                                    timeText.text = new Date().toLocaleTimeString(Qt.locale("vi_VN"), "HH:mm")
                                }
                            }

                            Component.onCompleted: {
                                timeText.text = new Date().toLocaleTimeString(Qt.locale("vi_VN"), "HH:mm")
                            }
                        }

                        Text {
                            text: qsTr("H: 30°  L: 12°")
                            x: 605
                            y: 107
                            color: textColor
                            font.pixelSize: 15
                        }

                        Text {
                            id: element
                            text: "10PM"
                            x: 542
                            y: 133
                            color: textColor
                            font.pixelSize: 10
                        }

                        Text {
                            text: "11PM"
                            x: 586
                            y: 133
                            color: textColor
                            font.pixelSize: 10
                        }

                        Text {
                            text: "12PM"
                            x: 630
                            y: 133
                            color: textColor
                            font.pixelSize: 10
                        }

                        Text {
                            text: "1AM"
                            x: 682
                            y: 133
                            color: textColor
                            font.pixelSize: 10
                        }

                        Text {
                            text: "2AM"
                            x: 730
                            y: 133
                            color: textColor
                            font.pixelSize: 10
                        }

                        // Weather icons với ColorOverlay
                        Rectangle {
                            x: 544; y: 147
                            width: 24; height: 24
                            color: "transparent"

                            Image {
                                id: weather1
                                source: "qrc:/Images/weather-ivi/Weather1.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: weather1
                                source: weather1
                                color: iconColor
                            }
                        }

                        Rectangle {
                            x: 587; y: 147
                            width: 24; height: 24
                            color: "transparent"

                            Image {
                                id: weather2
                                source: "qrc:/Images/weather-ivi/Weather2.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: weather2
                                source: weather2
                                color: iconColor
                            }
                        }

                        Rectangle {
                            x: 631; y: 147
                            width: 24; height: 24
                            color: "transparent"

                            Image {
                                id: weather3
                                source: "qrc:/Images/weather-ivi/Weather3.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: weather3
                                source: weather3
                                color: iconColor
                            }
                        }

                        Rectangle {
                            x: 680; y: 147
                            width: 24; height: 24
                            color: "transparent"

                            Image {
                                id: weather4
                                source: "qrc:/Images/weather-ivi/Weather4.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: weather4
                                source: weather4
                                color: iconColor
                            }
                        }

                        Rectangle {
                            x: 729; y: 147
                            width: 24; height: 24
                            color: "transparent"

                            Image {
                                id: weather5
                                source: "qrc:/Images/weather-ivi/Weather1.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: weather5
                                source: weather5
                                color: iconColor
                            }
                        }

                        Text {
                            text: "29°"
                            x: 547
                            y: 177
                            font.pixelSize: 10
                            color: textColor
                        }

                        Text {
                            text: "27°"
                            x: 591
                            y: 177
                            font.pixelSize: 10
                            color: textColor
                        }

                        Text {
                            text: "25°"
                            x: 635
                            y: 177
                            font.pixelSize: 10
                            color: textColor
                        }

                        Text {
                            text: "22°"
                            x: 684
                            y: 177
                            font.pixelSize: 10
                            color: textColor
                        }

                        Text {
                            text: "18°"
                            x: 733
                            y: 177
                            font.pixelSize: 10
                            color: textColor
                        }

                        // Wifi icon với ColorOverlay
                        Rectangle {
                            x: 1146; y: 40
                            width: 24; height: 24
                            color: "transparent"

                            Image {
                                id: wifiIcon
                                source: "qrc:/Images/icon-ivi/Wifi.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: wifiIcon
                                source: wifiIcon
                                color: iconColor
                            }
                        }

                        // Music Model
                        ListModel {
                            id: musicModel

                            ListElement {
                                title: "Chúng Ta Của Hiện Tại"
                                artist: "Sơn Tùng M-TP"
                                cover: "qrc:/Images/Music/sontung.png"
                            }
                            ListElement {
                                title: "Thanh Xuân"
                                artist: "Da Lab"
                                cover: "qrc:/Images/face-ivi/Face2.png"
                            }
                            ListElement {
                                title: "Chí Phèo"
                                artist: "Bùi Công Nam"
                                cover: "qrc:/Images/face-ivi/Face6.png"
                            }
                            ListElement {
                                title: "Muộn Rồi Mà Sao Còn"
                                artist: "Sơn Tùng M-TP"
                                cover: "qrc:/Images/Music/sontung.png"
                            }
                        }

                        // Function to load song
                        function loadSong(index) {
                            if (index >= 0 && index < musicModel.count) {
                                currentSongIndex = index
                                var item = musicModel.get(index)
                                avataMusic.source = item.cover
                                nameMusic.text = item.title
                                authorMusic.text = item.artist
                                currentTime = 0
                                customSlider.value = 0
                            }
                        }

                        Image {
                            id: avataMusic
                            x: 305
                            y: 233
                            source: musicModel.get(0).cover
                        }

                        Text {
                            id: nameMusic
                            x: 553
                            y: 233
                            text: musicModel.get(0).title
                            color: textColor
                            font.pixelSize: 25
                        }

                        Text {
                            id: authorMusic
                            x: 554
                            y: 276
                            color: textColor
                            text: musicModel.get(0).artist
                        }

                        // Timer để update slider khi đang phát nhạc
                        Timer {
                            id: playbackTimer
                            interval: 1000
                            running: isPlaying
                            repeat: true
                            onTriggered: {
                                if (currentTime < songDuration) {
                                    currentTime++
                                    customSlider.value = (currentTime / songDuration) * 100
                                } else {
                                    // Tự động chuyển bài tiếp theo khi hết bài
                                    isPlaying = false
                                    currentTime = 0
                                    customSlider.value = 0
                                }
                            }
                        }

                        // Hiển thị thời gian hiện tại
                        Text {
                            id: currentTimeText
                            x: 305
                            y: 505
                            color: textColor
                            font.pixelSize: 14
                            text: Math.floor(currentTime / 60) + ":" + (currentTime % 60 < 10 ? "0" : "") + (currentTime % 60)
                        }

                        Slider {
                            id: customSlider
                            x: 305
                            y: 479
                            width: 490
                            height: 15
                            from: 0
                            to: 100
                            value: 0

                            onMoved: {
                                // Cho phép người dùng kéo để thay đổi thời gian
                                currentTime = Math.floor((value / 100) * songDuration)
                            }

                            background: Rectangle {
                                anchors.fill: parent
                                radius: height / 2
                                color: isDarkTheme ? "#404040" : "#C0C0C0"
                                opacity: 0.8

                                Rectangle {
                                    width: customSlider.visualPosition * parent.width
                                    height: parent.height
                                    radius: parent.radius
                                    color: isDarkTheme ? "#FFFFFF" : "#000000"
                                    anchors.left: parent.left
                                }
                            }

                            handle: Rectangle {
                                width: 20
                                height: 20
                                radius: 10
                                color: isDarkTheme ? "#FFFFFF" : "#000000"
                                anchors.verticalCenter: parent.verticalCenter
                                x: customSlider.visualPosition * (customSlider.width - width)
                            }
                        }

                        // Hiển thị tổng thời gian
                        Text {
                            id: totalTimeText
                            x: 768
                            y: 505
                            color: textColor
                            font.pixelSize: 14
                            text: Math.floor(songDuration / 60) + ":" + (songDuration % 60 < 10 ? "0" : "") + (songDuration % 60)
                        }

                        // Left/Right icons với ColorOverlay
                        Rectangle {
                            x: 305; y: 537
                            width: 30; height: 30
                            color: "transparent"

                            Image {
                                id: leftIconImg
                                source: "qrc:/Images/icon-ivi/Left.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: leftIconImg
                                source: leftIconImg
                                color: iconColor
                            }

                            MouseArea {
                                anchors.fill: parent
                                onPressed: leftIconImg.scale = 0.9
                                onReleased: leftIconImg.scale = 1.0
                            }
                        }

                        Rectangle {
                            x: 765; y: 537
                            width: 30; height: 30
                            color: "transparent"

                            Image {
                                id: rightIconImg
                                source: "qrc:/Images/icon-ivi/Right.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                id: colorOverlay
                                anchors.fill: rightIconImg
                                source: rightIconImg
                                color: iconColor
                            }

                            MouseArea {
                                anchors.fill: parent
                                onPressed: rightIconImg.scale = 0.9
                                onReleased: rightIconImg.scale = 1.0
                            }
                        }

                        // Nút Play/Pause - DÙNG TEXT UNICODE
                        Item {
                            id: playPauseButton
                            x: 531
                            y: 526
                            width: 49
                            height: 52

                            property bool isPlaying: false

                            Text {
                                id: playPauseIcon
                                anchors.centerIn: parent
                                text: isPlaying ? "❚❚" : "▶︎"  // Unicode pause and play symbols
                                color: iconColor
                                font.pixelSize: 32
                                font.bold: true

                                // Hiệu ứng scale khi nhấn
                                scale: playPauseMouseArea.pressed ? 0.8 : 1.0
                                Behavior on scale {
                                    NumberAnimation { duration: 100 }
                                }

                                // Hiệu ứng opacity khi nhấn
                                opacity: playPauseMouseArea.pressed ? 0.7 : 1.0
                                Behavior on opacity {
                                    NumberAnimation { duration: 100 }
                                }
                            }

                            MouseArea {
                                id: playPauseMouseArea
                                anchors.fill: parent
                                onClicked: {
                                    isPlaying = !isPlaying
                                    console.log("Music button clicked - isPlaying:", isPlaying)
                                }
                            }
                        }

                        // Previous button
                        Rectangle {
                            x: 421; y: 537
                            width: 30; height: 30
                            color: "transparent"

                            Image {
                                id: musicLeftIcon
                                anchors.fill: parent
                                source: "qrc:/Images/icon-ivi/Music-left.png"
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: musicLeftIcon
                                source: musicLeftIcon
                                color: iconColor
                            }

                            MouseArea {
                                anchors.fill: parent
                                onPressed: musicLeftIcon.scale = 0.9
                                onReleased: musicLeftIcon.scale = 1.0
                                onClicked: {
                                    var prevIndex = currentSongIndex - 1
                                    if (prevIndex < 0) {
                                        prevIndex = musicModel.count - 1
                                    }
                                    parent.parent.loadSong(prevIndex)
                                }
                            }
                        }

                        // Next button
                        Rectangle {
                            x: 665; y: 537
                            width: 30; height: 30
                            color: "transparent"

                            Image {
                                id: musicRightIcon
                                anchors.fill: parent
                                source: "qrc:/Images/icon-ivi/Music-right.png"
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: musicRightIcon
                                source: musicRightIcon
                                color: iconColor
                            }

                            MouseArea {
                                anchors.fill: parent
                                onPressed: musicRightIcon.scale = 0.9
                                onReleased: musicRightIcon.scale = 1.0
                                onClicked: {
                                    var nextIndex = currentSongIndex + 1
                                    if (nextIndex >= musicModel.count) {
                                        nextIndex = 0
                                    }
                                    parent.parent.loadSong(nextIndex)
                                }
                            }
                        }

                        Slider {
                            id: volumeSlider
                            x: 324
                            y: 641
                            width: 420
                            height: 15
                            from: 0
                            to: 100
                            value: 50

                            background: Rectangle {
                                anchors.fill: parent
                                radius: height / 2
                                color: isDarkTheme ? "#404040" : "#C0C0C0"
                                opacity: 0.8

                                Rectangle {
                                    width: volumeSlider.visualPosition * parent.width
                                    height: parent.height
                                    radius: parent.radius
                                    color: "cyan"
                                    anchors.left: parent.left
                                }
                            }

                            handle: Rectangle {
                                width: 20
                                height: 20
                                radius: 10
                                color: isDarkTheme ? "#FFFFFF" : "#000000"
                                anchors.verticalCenter: parent.verticalCenter
                                x: volumeSlider.visualPosition * (volumeSlider.width - width)
                            }
                        }

                        // Speaker icon với ColorOverlay
                        Rectangle {
                            x: 241; y: 629
                            width: 40; height: 40
                            color: "transparent"

                            Image {
                                id: speakerIcon
                                source: "qrc:/Images/icon-ivi/Speaker.png"
                                anchors.fill: parent
                                visible: false
                            }
                            ColorOverlay {
                                anchors.fill: speakerIcon
                                source: speakerIcon
                                color: iconColor
                            }
                        }

                        Text {
                            text: "0"
                            font.pixelSize: 23
                            color: textColor
                            x: 305
                            y: 636
                        }

                        Text {
                            text: "100"
                            font.pixelSize: 23
                            color: textColor
                            x: 750
                            y: 635
                        }

                        Text {
                            text: qsTr("Playlist")
                            font.pixelSize: 40
                            color: textColor
                            x: 918
                            y: 143
                        }

                        ListView {
                            anchors.fill: parent
                            anchors.rightMargin: 35
                            anchors.bottomMargin: 111
                            anchors.leftMargin: 918
                            anchors.topMargin: 222
                            model: musicModel
                            spacing: 10
                            clip: true

                            delegate: Rectangle {
                                width: parent.width
                                height: 90
                                radius: 8
                                color: currentSongIndex === index ? (isDarkTheme ? "#333333" : "#D0D0D0") : (isDarkTheme ? "#1A1A1A" : "#F0F0F0")

                                Row {
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 15

                                    Image {
                                        source: cover
                                        width: 70
                                        height: 70
                                        fillMode: Image.PreserveAspectFit
                                        smooth: true
                                    }

                                    Column {
                                        spacing: 5
                                        anchors.verticalCenter: parent.verticalCenter

                                        Text {
                                            text: title
                                            font.pixelSize: 18
                                            font.bold: true
                                            color: textColor
                                        }

                                        Text {
                                            text: artist
                                            font.pixelSize: 15
                                            color: secondaryTextColor
                                        }
                                    }
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        console.log("Playing:", title, "-", artist)
                                        var musicPage = parent.parent.parent.parent
                                        musicPage.loadSong(index)
                                    }
                                }
                            }
                        }
                    }
                }

                // ============ PAGE 1: Navigation/Map ============
                Item {
                    id: element1
                    Rectangle {
                        anchors.fill: parent
                        color: "transparent"

                        Text {
                            anchors.centerIn: parent
                            text: qsTr("K")
                            color: "cyan"
                            font.pixelSize: 60
                            font.bold: true
                        }
                    }
                }

                // ============ PAGE 2: Phone/Contacts ============
                Item {
                    Rectangle {
                        anchors.fill: parent
                        color: "transparent"

                        Text {
                            anchors.centerIn: parent
                            text: qsTr("U")
                            color: "lightgreen"
                            font.pixelSize: 60
                            font.bold: true
                        }
                    }
                }

                // ============ PAGE 3: Music Player ============



                }
            }
        }
    }

