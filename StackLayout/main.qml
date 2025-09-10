import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12

ApplicationWindow {
    visible: true
    width: 640
    height: 480
    title: qsTr("StackLayout 示例")

    ColumnLayout {
        anchors.fill: parent


        RowLayout {
            Layout.fillWidth: true


            Button {
                text: "首页"
                onClicked: stackLayout.currentIndex = 0
            }
            Button {
                text: "设置"
                onClicked: stackLayout.currentIndex = 1
            }
            Button {
                text: "关于"
                onClicked: stackLayout.currentIndex = 2
            }
        }

        StackLayout {
            id: stackLayout
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: 0  // 默认显示首页

            Rectangle {
                color: "lightblue"
                anchors.fill: parent
                Label {
                    text: "这是首页"
                    anchors.centerIn: parent
                }
            }

            Rectangle {
                color: "lightgreen"
                anchors.fill: parent
                Label {
                    text: "这是设置页"
                    anchors.centerIn: parent
                }
            }

            Rectangle {
                color: "lightyellow"
                anchors.fill: parent
                Label {
                    text: "这是关于页"
                    anchors.centerIn: parent
                }
            }
        }
    }
}
