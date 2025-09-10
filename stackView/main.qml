import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12
import QtQml 2.12
import "./singlton"
Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    StackView{
        id:stackView

        anchors.fill: parent
        initialItem: Qt.resolvedUrl("Page1.qml")  // 初始显示 Page1

        // 禁用所有动画
        pushEnter: null
        pushExit: null
        popEnter: null
        popExit: null
        replaceEnter: null
        replaceExit: null

    }




    Component.onCompleted: {
        // 将 StackView 引用赋给单例
        Globals.stackView = stackView
    }



}
