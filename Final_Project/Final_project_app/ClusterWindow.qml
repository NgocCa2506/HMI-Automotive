import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12
Window {
    id: windowCluster
    visible: true
    width: 1280
    height: 520
    title: qsTr("Cluster")

    Item {
        id: background
        width: parent.width
        height: parent.height
        Image {
            id: imgbackground
            fillMode: Image.PreserveAspectFit
            source: content2.visible
                ? "qrc:/Images/Back-ground/Bg-battery.svg"
                : "qrc:/Images/Back-ground/Bg-music.svg"
        }

       }


    //icon left
    Item {
        id: iconleft
        width: 243
        height: 287
        anchors.top: background.top
        anchors.left: background.left

        ListModel {
            id: iconModel
            ListElement { name: "turnleft"; imgX: 165; imgY: 53; imgWidth: 32;  imgSource: "qrc:/Images/Icon-left/turn-left.svg" }
            ListElement { name: "handbrake"; imgX: 119; imgY: 84; imgWidth: 32; imgSource: "qrc:/Images/Icon-left/handbrake.svg" }
            ListElement { name: "battery"; imgX: 81; imgY: 129; imgWidth: 32;  imgSource: "qrc:/Images/Icon-left/battery.svg" }
            ListElement { name: "temperature"; imgX: 56; imgY: 184; imgWidth: 32; imgSource: "qrc:/Images/Icon-left/temperature.svg" }
            ListElement { name: "abs"; imgX: 38; imgY: 241; imgWidth: 32; imgSource: "qrc:/Images/Icon-left/brake-abs.svg" }
        }

        Repeater {
            model: iconModel
            delegate: Image {
                id: imageIcon
                objectName: name
                x: imgX
                y: imgY
                width: imgWidth
                source: imgSource
                fillMode: Image.PreserveAspectFit
            }
        }
    }
    //icon right
    Item {
        id: iconright
        width: 243
        height: 287
        anchors.top: background.top
        anchors.right: background.right

        ListModel {
            id: iconModel2
            ListElement { name: "turnright"; imgX: 38; imgY: 53; imgWidth: 32;  imgSource: "qrc:/Images/Icon-right/turn-right.svg" }
            ListElement { name: "lighthigh"; imgX: 84; imgY: 84; imgWidth: 32; imgSource: "qrc:/Images/Icon-right/light-high.svg" }
            ListElement { name: "lightdown"; imgX: 122; imgY: 129; imgWidth: 32;  imgSource: "qrc:/Images/Icon-right/light-down.svg" }
            ListElement { name: "seatbelt"; imgX: 147; imgY: 184; imgWidth: 32; imgSource: "qrc:/Images/Icon-right/seat-belt.svg" }
            ListElement { name: "parking"; imgX: 165; imgY: 241; imgWidth: 32; imgSource: "qrc:/Images/Icon-right/parking.svg" }
        }

        Repeater {
            model: iconModel2
            delegate: Image {
                id: imageIcon2
                objectName: name
                x: imgX
                y: imgY
                width: imgWidth
                source: imgSource
                fillMode: Image.PreserveAspectFit
            }
        }
    }
    //Time
    Item {
        id: timer
        width: 168
        height: 40
        anchors.top: background.top
        anchors.horizontalCenter: background.horizontalCenter
        anchors.topMargin: 30
        Text {
            id: texttime
            width: parent.width
            text: qsTr("9:53 PM")
            horizontalAlignment: Text.AlignHCenter
            color: "#FFF"
            font.pointSize: 18
        }
    }
    //Speed
    Item{
        id: speed
        width: 350
        height: 350
        anchors.left: background.left
        anchors.verticalCenter: background.verticalCenter
        anchors.leftMargin: 100

        Image{
            id: speedcircle
            anchors.verticalCenterOffset: -23
            anchors.horizontalCenterOffset: 0
            source: "Images/Speed-tacho-fuel/information.png"
            fillMode: Image.PreserveAspectFit
            anchors.centerIn: speed
        }

        Canvas {
                id: progressArc1
                anchors.fill: parent

                property real progress: 0.0


                onProgressChanged: requestPaint()

                onPaint: {
                    var ctx = getContext("2d");
                    ctx.reset();

                    var centerX = width / 2;
                    var centerY = height / 2;
                    var radius = Math.min(width, height) / 2 - 24;

                    // góc bắt đầu và kết thúc (radian)
                    var startAngle = Math.PI * 0.74;
                    var totalSweep = Math.PI * 1.53;
                    var endAngle = startAngle + totalSweep * progress;

                    // clear canvas
                    ctx.clearRect(0, 0, width, height);

                    ctx.beginPath();
                    ctx.lineWidth = 14;
                    ctx.lineCap = "round";
                    ctx.strokeStyle = "rgba(255,255,255,0.12)";
                    ctx.arc(centerX, centerY, radius, startAngle, startAngle + totalSweep, false);
                    ctx.stroke();

                    // vẽ cung tiến độ
                    ctx.beginPath();
                    ctx.lineWidth = 12;
                    ctx.lineCap = "round";

                    // gradient
                    var g = ctx.createLinearGradient(centerX - radius, centerY, centerX + radius, centerY);
                    g.addColorStop(0, "#fff");
                    g.addColorStop(1, "#ff6a00");
                    ctx.strokeStyle = g;

                    ctx.arc(centerX, centerY, radius, startAngle, endAngle, false);
                    ctx.stroke();
                }

                Behavior on progress { NumberAnimation { duration: 300 } }
            }

            // text hiển thị tốc độ
            Text {
                id: textkm
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
                text: Math.round(progressArc1.progress * 160)
                font.pixelSize: 35
                color: "white"
            }

            // chạy thử tăng giảm
            SequentialAnimation {
                    running: true
                    loops: Animation.Infinite
                    NumberAnimation { target: progressArc1; property: "progress"; from: 0.0; to: 1.0; duration: 3000; easing.type: Easing.InOutQuad }
                    NumberAnimation { target: progressArc1; property: "progress"; from: 1.0; to: 0.0; duration: 3000; easing.type: Easing.InOutQuad }
                }

        Text {
            id: textecho
            text: qsTr("Echo")
            anchors.rightMargin: 0
            anchors.leftMargin: 1
            anchors.top: textkm.bottom
            anchors.topMargin: 100
            anchors.left: textkm.left
            anchors.right: textkm.right
            horizontalAlignment: Text.AlignHCenter
            color: "#FFF"
            font.pointSize: 12
        }
    }

    //Tacho
    Item{
        id: tacho
        width: 350
        height: 350
        anchors.right:  background.right
        anchors.verticalCenter: background.verticalCenter
        anchors.rightMargin: 100
        Image{
            id: tachocircle
            anchors.verticalCenterOffset: -23
            anchors.horizontalCenterOffset: 0
            source: "Images/Speed-tacho-fuel/rondella.png"
            fillMode: Image.PreserveAspectFit
            anchors.centerIn: tacho
        }

        Canvas {
                id: progressArc
                anchors.fill: parent

                property real progress: 0.0


                // vẽ lại mỗi khi progress thay đổi
                onProgressChanged: requestPaint()

                onPaint: {
                    var ctx = getContext("2d");
                    ctx.reset();

                    var centerX = width / 2;
                    var centerY = height / 2;
                    var radius = Math.min(width, height) / 2 - 24;

                    // góc bắt đầu và kết thúc (radian)
                    var startAngle = Math.PI * 0.74;
                    var totalSweep = Math.PI * 1.53;
                    var endAngle = startAngle + totalSweep * progress;

                    // clear canvas
                    ctx.clearRect(0, 0, width, height);

                    // vẽ nền cung mờ
                    ctx.beginPath();
                    ctx.lineWidth = 14;
                    ctx.lineCap = "round";
                    ctx.strokeStyle = "rgba(255,255,255,0.12)";
                    ctx.arc(centerX, centerY, radius, startAngle, startAngle + totalSweep, false);
                    ctx.stroke();

                    // vẽ cung tiến độ
                    ctx.beginPath();
                    ctx.lineWidth = 12;
                    ctx.lineCap = "round";

                    // gradient ngang
                    var g = ctx.createLinearGradient(centerX - radius, centerY, centerX + radius, centerY);
                    g.addColorStop(0, "#fff");
                    g.addColorStop(1, "#ff6a00");
                    ctx.strokeStyle = g;

                    ctx.arc(centerX, centerY, radius, startAngle, endAngle, false);
                    ctx.stroke();
                }

                Behavior on progress { NumberAnimation { duration: 300 } }
            }

            // text hiển thị tốc độ: tham chiếu tới progressArc.progress
            Text {
                id: texttacho
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
                text: Math.round(progressArc.progress * 8)
                font.pixelSize: 35
                color: "white"
            }

            // chạy thử tăng giảm
            SequentialAnimation {
                    running: true
                    loops: Animation.Infinite
                    NumberAnimation { target: progressArc; property: "progress"; from: 0.0; to: 1.0; duration: 3000; easing.type: Easing.InOutQuad }
                    NumberAnimation { target: progressArc; property: "progress"; from: 1.0; to: 0.0; duration: 3000; easing.type: Easing.InOutQuad }
                }
        Text {
            id: textgear
            text: qsTr("Gear")
            anchors.rightMargin: 0
            anchors.leftMargin: 1
            anchors.top: texttacho.bottom
            anchors.topMargin: 101
            anchors.left: texttacho.left
            anchors.right: texttacho.right
            horizontalAlignment: Text.AlignHCenter
            color: "#FFF"
            font.pointSize: 12
        }
    }

    //fuel
    Item {
        id: fuel
        y: 273
        width: 300
        height: 300
        anchors.bottomMargin: 55
        anchors.leftMargin: 40
        anchors.bottom: background.bottom
        anchors.left: background.left
        Canvas{
            id: fuelprogress
            anchors.fill: parent

            property real progress: 0.0
            rotation: 10



            // vẽ lại mỗi khi progress thay đổi
            onProgressChanged: requestPaint()

            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();

                var centerX = width / 2;
                var centerY = height / 2;
                var radius = Math.min(width, height) / 2 - 24;

                // góc bắt đầu và kết thúc (radian)
                var startAngle = Math.PI * 0.43;
                var totalSweep = Math.PI * 0.44;
                var endAngle = startAngle + totalSweep * progress;

                // clear canvas
                ctx.clearRect(0, 0, width, height);

                // vẽ nền cung mờ
                ctx.beginPath();
                ctx.lineWidth = 14;
                ctx.lineCap = "round";
                ctx.strokeStyle = "rgba(255,255,255,0.12)";
                ctx.arc(centerX, centerY, radius, startAngle, startAngle + totalSweep, false);
                ctx.stroke();

                // vẽ cung tiến độ
                ctx.beginPath();
                ctx.lineWidth = 12;
                ctx.lineCap = "round";

                // gradient ngang
                var g = ctx.createLinearGradient(centerX - radius, centerY, centerX + radius, centerY);
                g.addColorStop(0, "#00CC33");
                g.addColorStop(1, "#fff");
                ctx.strokeStyle = g;

                ctx.arc(centerX, centerY, radius, startAngle, endAngle, false);
                ctx.stroke();
            }

            Behavior on progress { NumberAnimation { duration: 300 } }
        }
        SequentialAnimation {
                running: true
                loops: Animation.Infinite
                NumberAnimation { target: fuelprogress; property: "progress"; from: 0.0; to: 1.0; duration: 3000; easing.type: Easing.InOutQuad }
                NumberAnimation { target: fuelprogress; property: "progress"; from: 1.0; to: 0.0; duration: 3000; easing.type: Easing.InOutQuad }
            }
        Image {
            id: batteryimg
            width: 30
            height: 30
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.bottomMargin: 20
            anchors.leftMargin: 30
            source: "Images/Icon-left/battery.svg"
        }
        Text {
            id: text0
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            text: qsTr("0")
            anchors.bottomMargin: 13
            font.pointSize: 13
            anchors.leftMargin: 170
            color: "#FFFFFF"
        }
        Text {
            id: text100
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            text: qsTr("100")
            anchors.bottomMargin: 135
            anchors.leftMargin: 10
            color: "#FFFFFF"
        }

    }

    //temperature
    Item {
        id: temp
        y: 273
        width: 300
        height: 300
        anchors.bottomMargin: 55
        anchors.rightMargin: 40
        anchors.bottom: background.bottom
        anchors.right: background.right
        Canvas {
            id: tempprogress
            anchors.fill: parent
            property real progress: 0.0
            rotation: -10

            onProgressChanged: requestPaint()

            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();

                var centerX = width / 2;
                var centerY = height / 2;
                var radius = Math.min(width, height) / 2 - 24;

                // góc bắt đầu và tổng quét
                var startAngle = Math.PI * 0.13;
                var totalSweep = Math.PI * 0.44;

                // góc cuối cùng của cung
                var angleEnd = startAngle + totalSweep;

                // clear canvas
                ctx.clearRect(0, 0, width, height);

                // --- vẽ nền cung mờ (giữ nguyên hướng: start -> end, clockwise)
                ctx.beginPath();
                ctx.lineWidth = 14;
                ctx.lineCap = "round";
                ctx.strokeStyle = "rgba(255,255,255,0.12)";
                ctx.arc(centerX, centerY, radius, startAngle, angleEnd, false);
                ctx.stroke();

                // --- vẽ cung tiến độ: BẮT ĐẦU TỪ angleEnd và quét NGƯỢC về startAngle
                var progressAngle = angleEnd - totalSweep * progress; // góc hiện tại khi quét ngược
                ctx.beginPath();
                ctx.lineWidth = 12;
                ctx.lineCap = "round";

                // gradient ngang (có thể giữ hoặc đổi tuỳ ý)
                var g = ctx.createLinearGradient(centerX - radius, centerY, centerX + radius, centerY);
                g.addColorStop(0, "#fff");
                g.addColorStop(1, "#FF3333");
                ctx.strokeStyle = g;

                // vẽ ngược: start = angleEnd, end = progressAngle, anticlockwise = true
                ctx.arc(centerX, centerY, radius, angleEnd, progressAngle, true);
                ctx.stroke();
            }

            Behavior on progress { NumberAnimation { duration: 300 } }
        }

        SequentialAnimation {
                running: true
                loops: Animation.Infinite
                NumberAnimation { target: tempprogress; property: "progress"; from: 0.0; to: 1.0; duration: 3000; easing.type: Easing.InOutQuad }
                NumberAnimation { target: tempprogress; property: "progress"; from: 1.0; to: 0.0; duration: 3000; easing.type: Easing.InOutQuad }
            }
        Image {
            id: tempimg
            width: 30
            height: 30
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            anchors.bottomMargin: 20
            anchors.rightMargin: 30
            source: "Images/Icon-left/temperature.svg"
        }
        Text {
            id: text0tacho
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            text: qsTr("0")
            anchors.bottomMargin: 13
            font.pointSize: 13
            anchors.rightMargin: 170
            color: "#FFFFFF"
        }
        Text {
            id: text8tacho
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            text: qsTr("8")
            anchors.bottomMargin: 135
            anchors.rightMargin: 19
            color: "#FFFFFF"
        }

    }

    Image {
        id: icondirectionlimit
        source: "Images/Icon-instruction/Limit.svg"
        width: 53
        height: 53
        anchors.bottom: background.bottom
        anchors.left: background.left
        anchors.leftMargin: 370
        anchors.bottomMargin: 60

    }
    Image {
        id: icondirection
        source: "Images/Icon-instruction/Mini_Nav.svg"
        width: 53
        height: 53
        anchors.bottom: background.bottom
        anchors.right: background.right
        anchors.rightMargin: 370
        anchors.bottomMargin: 60
    }


    Item{
        id: content1
        width: 405
        height: 404
        anchors.horizontalCenter: background.horizontalCenter
        anchors.verticalCenter: background.verticalCenter
        anchors.verticalCenterOffset: 20
        visible: true
        Item {
            id: playmusic
            width: 405
            height: 304

            Item {
                id: musicpre
                width: 129
                height: 174
                z: 1
                anchors.top: parent.top
                anchors.topMargin: 30
                Rectangle{
                    id: imgmusicpre
                    anchors.left: parent.left
                    width: 127
                    height: 148
                Image {
                    id: imgmusic
                    source: "Images/Music/imgjack.png"
                    anchors.fill: parent
                }
                }
                Text {
                    id: namemusicpre
                    text: qsTr("Thien An oi")
                    anchors.top: imgmusicpre.bottom
                    anchors.left: imgmusicpre.left
                    anchors.right: imgmusicpre.right
                    anchors.topMargin: 10
                    font.pointSize: 16
                    color: "#FFF"
                    horizontalAlignment: Text.AlignHCenter

                }
                Text {
                    id: authmusicpre
                    text: qsTr("Jackma")
                    anchors.top: imgmusicpre.bottom
                    anchors.topMargin: 50
                    anchors.left: imgmusicpre.left
                    anchors.right: imgmusicpre.right
                    horizontalAlignment: Text.AlignHCenter
                    color: "#FFF"
                }

            }

            Item {
                id: musiccurrent
                width: 180
                height: 222
                anchors.horizontalCenter: parent.horizontalCenter
                z: 2

                Rectangle{
                    id:imgmusiccr
                    width: 186
                    height: 217
                    Image {
                        id: imgmusiccurrent
                        source: "Images/Music/imgjack.png"
                        anchors.fill: parent
                    }
                }
                Text {
                    id: namemusiccurrent
                    text: qsTr("Thien An oi")
                    anchors.top: imgmusiccr.bottom
                    anchors.left: imgmusiccr.left
                    anchors.right: imgmusiccr.right
                    anchors.topMargin: 10
                    font.pointSize: 16
                    color: "#FFF"
                    horizontalAlignment: Text.AlignHCenter

                }
                Text {
                    id: authmusiccurrent
                    text: qsTr("Jackma")
                    anchors.top: imgmusiccr.bottom
                    anchors.topMargin: 50
                    anchors.left: imgmusiccr.left
                    anchors.right: imgmusiccr.right
                    horizontalAlignment: Text.AlignHCenter
                    color: "#FFF"
                }
            }

            Item {
                id: musicnext
                width: 129
                height: 174
                anchors.top: parent.top
                anchors.topMargin: 30
                anchors.right: parent.right
                z: 1

                Rectangle{
                    id: imgmusicnxt
                    width: 127
                    height: 148
                Image {
                    id: imgmusicnext
                    source: "Images/Music/imgjack.png"
                    anchors.fill: parent
                }
                }
                Text {
                    id: namemusicnext
                    text: qsTr("Thien An oi")
                    anchors.top: imgmusicnxt.bottom
                    anchors.left: imgmusicnxt.left
                    anchors.right: imgmusicnxt.right
                    anchors.topMargin: 10
                    font.pointSize: 16
                    color: "#FFF"
                    horizontalAlignment: Text.AlignHCenter

                }
                Text {
                    id: authmusicnext
                    text: qsTr("Jackma")
                    anchors.top: imgmusicnxt.bottom
                    anchors.topMargin: 50
                    anchors.left: imgmusicnxt.left
                    anchors.right: imgmusicnxt.right
                    horizontalAlignment: Text.AlignHCenter
                    color: "#FFF"
                }
            }

        }
        Item {
            id: playbarmusic
            width: 344
            height: 53
            anchors.top: playmusic.bottom
            anchors.horizontalCenter: playmusic.horizontalCenter
            anchors.topMargin: 10
            Image {
                id: premusic
                source: "Images/Music/Previous.svg"
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
            }
            Image {
                id: bar
                source: "Images/Music/Total.svg"
                anchors.centerIn: parent
            }
            Image {
                id: barprogress
                source: "Images/Music/Played.svg"
                anchors.left: bar.left
                anchors.top: bar.top
                height: bar.height
                width: 0
                smooth: true

                // Animation chạy thanh tiến trình
                NumberAnimation on width {
                    from: 0
                    to: bar.width     // chạy hết chiều dài thanh total
                    duration: 10000   // 10 giây, có thể chỉnh bằng độ dài bài hát
                    loops: Animation.Infinite  // nếu muốn lặp lại
                    running: true
                    easing.type: Easing.InOutQuad
                }
            }

            Text {
                id: timemusic
                text: qsTr("-3:34")
                anchors.top: bar.bottom
                anchors.right: bar.right
                color: "#FFF"
                anchors.topMargin: 5
            }
            Image {
                id: nextmusic
                source: "Images/Music/Next.svg"
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
            }

        }
}
    Item{
        id: content2
        width: 365
        height: 390
        anchors.centerIn: background
        visible: false
        Item {
            id: battery
            width: parent.width
            height: parent.height
            Text {
                id: textenergy
                text: qsTr("Energy")
                color: "#FFF"
                anchors.horizontalCenter: parent.horizontalCenter
                horizontalAlignment: Text.AlignHCenter
                anchors.top: parent.top
                anchors.topMargin: 20
                font.pointSize: 15
            }
            Image {
                id: headbattery
                anchors.rightMargin: 0
                anchors.leftMargin: 0
                source: "Images/Battery/headbattery.png"
                fillMode: Image.PreserveAspectFit
                anchors.left: mainbattery.left
                anchors.right: mainbattery.right
                anchors.top: textenergy.bottom
                anchors.topMargin: 15
            }
            Image {
                id: mainbattery
                source: "Images/Battery/mainbattery.png"
                fillMode: Image.PreserveAspectFit
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: textenergy.bottom
                anchors.topMargin: 40
        }
    }
        Item {
            id: charging

        }
        Item {
            id: nocharging
        }

  }


        Row {
                id: pageIndicator
                spacing: 10
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 30

                Rectangle {
                    id: dot1
                    width: 13
                    height: 13
                    radius: 13
                    color: content1.visible ? "white" : "#8A8A8A"
                    opacity: content1.visible ? 1.0 : 0.5
                }

                Rectangle {
                    id: dot2
                    width: 13
                    height: 13
                    radius: 13
                    color: content2.visible ? "white" : "#8A8A8A"
                    opacity: content2.visible ? 1.0 : 0.5
                }
            }

//        // Vuốt để chuyển trang
        MultiPointTouchArea {
            anchors.fill: parent
            onReleased: {
                if (touchPoints[0].x - touchPoints[0].startX > 100) {
                    // Vuốt phải → về content1
                    content1.visible = true
                    content2.visible = false
                } else if (touchPoints[0].startX - touchPoints[0].x > 100) {
                    // Vuốt trái → sang content2
                    content1.visible = false
                    content2.visible = true
                }
            }
        }

    }


