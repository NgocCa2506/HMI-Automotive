import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12

Window {
    id: windowIVI
    width: 1440
    height: 720
    visible: true
    title: "IVI Interface"

    Rectangle {
        anchors.fill: parent
        color: "#000000"

        // Phần menu bên trái (giữ nguyên)
        Rectangle {
            id: leftMenu
            x: 0
            y: 0
            width: 130
            height: 720
            color: "#000000"

            // Union 1 → Page 0
            Image {
                source: "qrc:/Images/left-ivi/Union1.png"
                x: 40; y: 104
                width: 48; height: 48

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        stackLayout.currentIndex = 0
                    }
                }
            }

            // Union 2 → Page 1
            Image {
                source: "qrc:/Images/left-ivi/Union2.png"
                x: 40; y: 222
                width: 48; height: 48

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        stackLayout.currentIndex = 1
                    }
                }
            }

            // Union 3 → Page 2
            Image {
                source: "qrc:/Images/left-ivi/Union3.png"
                x: 40; y: 342
                width: 48; height: 48

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        stackLayout.currentIndex = 2
                    }
                }
            }

            // Union 4 → Page 3
            Image {
                source: "qrc:/Images/left-ivi/Union4.png"
                x: 40; y: 462
                width: 48; height: 48

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        stackLayout.currentIndex = 3
                    }
                }
            }

            // Union 5 → Settings (Page 4)
            Image {
                source: "qrc:/Images/left-ivi/Union5.png"
                x: 40; y: 582
                width: 48; height: 48

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        stackLayout.currentIndex = 4
                    }
                }
            }
        }

        // Phần nội dung bên phải
        Rectangle {
            x: 130
            y: 10
            width: 1303
            height: 700
            color: "#24272C"
            radius: 24

            StackLayout {
                id: stackLayout
                anchors.fill: parent
                currentIndex: 0 // Trang mặc định

                // ============ PAGE 0: Music Player (code cũ của bạn) ============
                Item {
                    Rectangle {
                        anchors.fill: parent
                        color: "transparent"

                        // Avatar quay
                        Rectangle {
                            width: 63
                            height: 63
                            radius: width/2
                            anchors.verticalCenterOffset: -298
                            anchors.horizontalCenterOffset: -524      // tạo hình tròn
                            clip: true
                            anchors.centerIn: parent

                            Image {
                                anchors.rightMargin: 0
                                anchors.bottomMargin: 0
                                anchors.leftMargin: 0
                                anchors.topMargin: 0
                                anchors.fill: parent
                                source: "qrc:/Images/face-ivi/Face1.png"

                                // Thuộc tính rotation của Image
                                rotation: 0

                                // Animation quay liên tục5
                                NumberAnimation on rotation {
                                    from: 0
                                    to: 360
                                    duration: 5000      // 2 giây cho 1 vòng
                                    loops: Animation.Infinite
                                    running: true
                                }
                            }
                        }

                        Text {
                            text: "DA NANG"
                            x: 695
                            y: 17
                            color: "white"
                            font.pixelSize: 25
                        }

                        Text {
                            text: "23°"
                            x: 716
                            y: 45
                            color: "white"
                            font.bold: true
                            font.pixelSize: 49
                        }
                        Text {
                            text: "22:15"
                            x: 1313
                            y: 30
                            color: "white"
                            font.pixelSize: 25
                            font.bold: true
                        }
                        Text {
                            text: "CLEAR"
                            x: 723
                            y: 102
                            color: "white"
                            font.pixelSize: 15
                        }

                        Text {
                            text: "H: 30°  L: 12°"
                            x: 705
                            y: 120
                            color: "white"
                            font.pixelSize: 15
                        }
                        Text {
                            text: "10PM"
                            x: 675
                            y: 145
                            color: "white"
                            font.pixelSize: 10
                        }

                        Text {
                            text: "11PM"
                            x: 706
                            y: 145
                            color: "white"
                            font.pixelSize: 10
                        }

                        Text {
                            text: "12PM"
                            x: 737
                            y: 145
                            color: "white"
                            font.pixelSize: 10
                        }

                        Text {
                            text: "1AM"
                            x: 770
                            y: 145
                            color: "white"
                            font.pixelSize: 10
                        }

                        Text {
                            text: "2AM"
                            x: 796
                            y: 145
                            color: "white"
                            font.pixelSize: 10
                        }
                        Image {
                            source: "qrc:/Images/weather-ivi/Weather1.png"
                            x: 679
                            y: 155
                            width: 24
                            height: 24
                        }

                        Image {
                            source: "qrc:/Images/weather-ivi/Weather2.png"
                            x: 709
                            y: 155
                            width: 24
                            height: 24
                        }

                        Image {
                            source: "qrc:/Images/weather-ivi/Weather3.png"
                            x: 740
                            y: 155
                            width: 24
                            height: 24
                        }

                        Image {
                            source: "qrc:/Images/weather-ivi/Weather4.png"
                            x: 769
                            y: 155
                            width: 24
                            height: 24
                        }

                        Image {
                            source: "qrc:/Images/weather-ivi/Weather1.png"   // lặp lại icon đầu tiên
                            x: 797
                            y: 155
                            width: 24
                            height: 24
                        }
                        Text {
                            text: "29°"
                            x: 679
                            y: 177
                            font.pixelSize: 10
                            color: "white"
                        }

                        Text {
                            text: "27°"
                            x: 710
                            y: 177
                            font.pixelSize: 10
                            color: "white"
                        }

                        Text {
                            text: "25°"
                            x: 742
                            y: 177
                            font.pixelSize: 10
                            color: "white"
                        }

                        Text {
                            text: "22°"
                            x: 772
                            y: 177
                            font.pixelSize: 10
                            color: "white"
                        }

                        Text {
                            text: "18°"
                            x: 799
                            y: 177
                            font.pixelSize: 10
                            color: "white"
                        }
                        Image {
                            source: "qrc:/Images/icon-ivi/Wifi.png"
                            x: 1241
                            y: 30
                            width: 24
                            height: 24
                        }
                        // ================= Ô 1 =================
                        Image {
                            id: avataMusic
                            x: 410
                            y: 233
                            source: "qrc:/Images/Music/sontung.png"
                        }

                        Text {
                            id: nameMusic
                            x: 641
                            y: 233
                            text: qsTr("Chung ta cua hien tai")
                            color: "white"
                            font.pixelSize: 25
                        }

                        Text {
                            id: authorMusic
                            x: 643
                            y: 283
                            color: "#ffffff"
                            text: qsTr("Son Tung MTP")
                        }

                        Slider {
                            id: customSlider
                            x: 410
                            y: 479
                            width: 467
                            height: 15
                            from: 0
                            to: 100
                            value: 40

                            background: Rectangle {
                                anchors.fill: parent
                                radius: height / 2
                                color: "#000000"
                                opacity: 0.25

                                Rectangle {
                                    width: customSlider.visualPosition * parent.width
                                    height: parent.height
                                    radius: parent.radius
                                    color: "white"
                                    anchors.left: parent.left
                                }
                            }

                            handle: Rectangle {
                                width: 20
                                height: 20
                                radius: 10
                                color: "white"
                                anchors.verticalCenter: parent.verticalCenter
                                x: customSlider.visualPosition * (customSlider.width - width)
                            }
                        }
                        Image {
                            source: "qrc:/Images/icon-ivi/Left.png"
                            x: 410
                            y: 548
                            width: 30
                            height: 30
                        }

                        Image {
                            source: "qrc:/Images/icon-ivi/Right.png"
                            x: 847
                            y: 548
                            width: 30
                            height: 30
                        }
                        Rectangle {
                            id: musicButton
                            x: 619
                            y: 537
                            width: 49
                            height: 52
                            radius: 40
                            color: mouseArea.pressed ? "#2E2E2E" : "#212121"
                            border.color: "white"
                            border.width: 0.5

                            Image {
                                source: "qrc:/Images/icon-ivi/Music-pause.png"
                                anchors.centerIn: parent
                                width: 27
                                height: 27
                                opacity: mouseArea.pressed ? 0.7 : 1.0
                            }

                            MouseArea {
                                id: mouseArea
                                anchors.rightMargin: 43
                                anchors.bottomMargin: 23
                                anchors.leftMargin: -43
                                anchors.topMargin: -23
                                anchors.fill: parent
                                onClicked: {
                                    console.log("Music button clicked")
                                }
                            }
                        }
                        // Nút Music-left
                        MouseArea {
                            x: 610
                            y: 557
                            width: 24
                            height: 27
                            onPressed: leftIcon.scale = 0.9
                            onReleased: leftIcon.scale = 1.0

                            Image {
                                id: leftIcon
                                source: "qrc:/Images/icon-ivi/Music-left.png"
                                anchors.centerIn: parent
                                width: 30
                                height: 30
                                anchors.verticalCenterOffset: -10
                                anchors.horizontalCenterOffset: -84
                            }
                        }

                        // Nút Music-right
                        MouseArea {
                            x: 757
                            y: 557
                            width: 24
                            height: 27
                            onPressed: rightIcon.scale = 0.9
                            onReleased: rightIcon.scale = 1.0

                            Image {
                                id: rightIcon
                                source: "qrc:/Images/icon-ivi/Music-right.png"
                                anchors.centerIn: parent
                                width: 30
                                height: 30
                                anchors.verticalCenterOffset: -10
                                anchors.horizontalCenterOffset: -11
                            }
                        }

                        Slider {
                            id: volumeSlider
                            x: 431
                            y: 647
                            width: 401
                            height: 15
                            from: 0
                            to: 100
                            value: 50

                            background: Rectangle {
                                anchors.fill: parent
                                radius: height / 2
                                color: "#000000" // phần chưa kéo màu đen
                                opacity: 0.25

                                Rectangle {
                                    width: volumeSlider.visualPosition * parent.width
                                    height: parent.height
                                    radius: parent.radius
                                    color: "cyan" // phần đã kéo màu xanh cyan
                                    anchors.left: parent.left

                                }
                            }

                            handle: Rectangle {
                                width: 20
                                height: 20
                                radius: 10
                                color: "white" // trục kéo màu trắng
                                anchors.verticalCenter: parent.verticalCenter
                                x: volumeSlider.visualPosition * (volumeSlider.width - width)
                            }
                        }
                        Image {
                            source: "qrc:/Images/icon-ivi/Speaker.png"
                            x: 342
                            y: 634
                            width: 40
                            height: 40
                        }
                        Text {
                            text: "0"
                            font.pixelSize: 23
                            color: "white"
                            x: 410
                            y: 641
                        }

                        Text {
                            text: "100"
                            font.pixelSize: 23
                            color: "white"
                            x: 838
                            y: 635
                        }
                        Text {
                            text: "Playlist"
                            font.pixelSize: 40
                            color: "white"
                            x: 1122
                            y: 133
                        }

                        // ----------------------------
                        ListModel {
                            id: musicModel

                            ListElement {
                                title: "Chúng Ta Của Hiện Tại"
                                artist: "Sơn Tùng M-TP"
                                cover: "qrc:/Images/Music/sontung.png"
                            }
                            ListElement {
                                title: "Thanh Xuan"
                                artist: "Da Lab"
                                cover: "qrc:/Images/face-ivi/Face2.png"
                            }
                            ListElement {
                                title: "Chi Pheo"
                                artist: "Bui Cong Nam"
                                cover: "qrc:/Images/face-ivi/Face6.png"
                            }
                            ListElement {
                                title: "Muộn Rồi Mà Sao Còn"
                                artist: "Sơn Tùng M-TP"
                                cover: "qrc:/Images/Music/sontung.png"
                            }
                            ListElement {
                                title: "Muộn Rồi Mà Sao Còn"
                                artist: "Sơn Tùng M-TP"
                                cover: "qrc:/Images/Music/sontung.png"
                            }
                            ListElement {
                                title: "Muộn Rồi Mà Sao Còn"
                                artist: "Sơn Tùng M-TP"
                                cover: "qrc:/Images/Music/sontung.png"
                            }
                            ListElement {
                                title: "Muộn Rồi Mà Sao Còn"
                                artist: "Sơn Tùng M-TP"
                                cover: "qrc:/Images/Music/sontung.png"
                            }
                        }

                        ListView {
                            anchors.rightMargin: 35
                            anchors.bottomMargin: 111
                            anchors.leftMargin: 969
                            anchors.topMargin: 222
                            anchors.fill: parent
                            model: musicModel
                                spacing: 10
                                clip: true

                                delegate: Rectangle {
                                    width: parent.width
                                    height: 90
                                    radius: 8
                                    color: "black"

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
                                            //radius: 5
                                        }

                                        Column {
                                            spacing: 5
                                            anchors.verticalCenter: parent.verticalCenter

                                            Text {
                                                text: title
                                                font.pixelSize: 18
                                                font.bold: true
                                                color: "White"
                                            }

                                            Text {
                                                text: artist
                                                font.pixelSize: 15
                                                color: "White"
                                            }
                                        }
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        onClicked: {
                                            console.log("Playing:", title, "-", artist)
                                        }
                                    }
                                }
                            }
                    }
                }

                // ============ PAGE 1: Navigation/Map ============
                Item {
                    Rectangle {
                        anchors.fill: parent
                        color: "#1a1a1a"

                        Text {
                            anchors.centerIn: parent
                            text: "NAVIGATION PAGE"
                            color: "cyan"
                            font.pixelSize: 60
                            font.bold: true
                        }

                        // Thêm nội dung bản đồ ở đây
                    }
                }

                // ============ PAGE 2: Phone/Contacts ============
                Item {
                    Rectangle {
                        anchors.fill: parent
                        color: "#2a2a2a"

                        Text {
                            anchors.centerIn: parent
                            text: "PHONE PAGE"
                            color: "lightgreen"
                            font.pixelSize: 60
                            font.bold: true
                        }
                    }
                }

                // ============ PAGE 3: Climate Control ============
                Item {
                    Rectangle {
                        anchors.fill: parent
                        color: "#0a0a1a"

                        Text {
                            anchors.centerIn: parent
                            text: "CLIMATE CONTROL"
                            color: "orange"
                            font.pixelSize: 60
                            font.bold: true
                        }
                    }
                }

                // ============ PAGE 4: Settings ============
                Item {
                    Rectangle {
                        anchors.fill: parent
                        color: "#1a0a0a"

                        Text {
                            anchors.centerIn: parent
                            text: "SETTINGS PAGE"
                            color: "white"
                            font.pixelSize: 60
                            font.bold: true
                        }

                        Column {
                            anchors.centerIn: parent
                            anchors.verticalCenterOffset: 100
                            spacing: 20

                            Text {
                                text: "• Display Settings"
                                color: "white"
                                font.pixelSize: 25
                            }
                            Text {
                                text: "• Sound Settings"
                                color: "white"
                                font.pixelSize: 25
                            }
                            Text {
                                text: "• System Info"
                                color: "white"
                                font.pixelSize: 25
                            }
                        }
                    }
                }
            }
        }
    }
}

