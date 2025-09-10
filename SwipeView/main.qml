import QtQuick 2.12
import QtQuick.Controls 2.12

ApplicationWindow {
    visible: true
    width: 640
    height: 480
    flags: Qt.FramelessWindowHint


    TabBar {
        id: tabBar
        width: parent.width
        currentIndex: swipeView.currentIndex

        TabButton {
            id:firstPagebtn
            text: "首页"
            width: 80
            height: 30
            contentItem: Text {
                text: parent.text
                font.pixelSize: 18
                color: parent.checked ? "black" : "gray"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            background: Rectangle {
                border.width: 0
//                color: parent.checked ? "#0078D7" : "white"
                Rectangle{
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    height: 2
                    color:firstPagebtn.checked ? "green" : "white"
                }
            }
        }

        TabButton {
            id:setbtn
            text: "设置"
            width: 80
            height: 30
            contentItem: Text {
                text: parent.text
                font.pixelSize: 18
                color: parent.checked ? "black" : "gray"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter

            }
            background: Rectangle {
                border.width: 0
//                color: parent.checked ? "#0078D7" : "white"
                Rectangle{
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    height: 2
                    color:setbtn.checked ? "green" : "white"
                }
            }
        }

        TabButton {
            id:aboutBtn
            text: "关于"
            width: 80
            height: 30

            contentItem: Text {
                text: parent.text
                font.pixelSize: 18
                color: parent.checked ? "black" : "gray"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            background: Rectangle {
                border.width: 0
                //color: parent.checked ? "#0078D7" : "white"
                Rectangle{
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    height: 2
                    color:aboutBtn.checked ? "green" : "white"
                }
            }
        }
    }

    SwipeView {
        id: swipeView
        anchors.fill: parent
        anchors.topMargin: tabBar.height
        currentIndex: tabBar.currentIndex

        Page { Label { text: "首页内容"; anchors.centerIn: parent } }
        Page { Label { text: "设置内容"; anchors.centerIn: parent } }
        Page { Label { text: "关于内容"; anchors.centerIn: parent } }
    }
}
