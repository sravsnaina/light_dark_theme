import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.5
import QtQuick.Layouts 1.3
Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("App theme")

   Theme_app {
        id: appTheme
    }
Rectangle{
    width: parent.width
    height: parent.height
    color: appTheme.background_color
  Switch{

      id:myswitch
      text: "LightMode"
      anchors.top: parent.top
      anchors.horizontalCenter: parent.horizontalCenter
      checked: false
      contentItem: Text {
          id: name
          text: myswitch.text
          font.pointSize: 20
          color: appTheme.text_color
          leftPadding: myswitch.indicator.width+20
          verticalAlignment: Text.AlignVCenter
      }
      onCheckedChanged :
          if(checked){
          appTheme.setdarktheme()
              text:"DarkMode"
          }
      else
          {
               appTheme.setlighttheme()
              text:"Lightmode"
          }

  }

  ColumnLayout{
      anchors.centerIn: parent
      Text {
          id: mytext
          text: qsTr("Sravani")
          horizontalAlignment: Text.AlignHCenter
          verticalAlignment: Text.AlignVCenter
          Layout.preferredWidth: 200
          Layout.preferredHeight: 100
          Layout.alignment: Qt.AlignHCenter
          color: appTheme.text_color
          font.pointSize: 20

      }

      Button{
          id:mybutton
          Layout.preferredWidth: 200
          Layout.preferredHeight: 100
          Layout.alignment: Qt.AlignHCenter

          Text{
              id:mybuttontext
              text: "sravani"
              color: appTheme.background_color
              anchors.fill:parent
              horizontalAlignment: Text.AlignHCenter
              verticalAlignment: Text.AlignVCenter
              font.pointSize: 20
          }

          background: Rectangle{
              radius: 5
              color: appTheme.text_color
          }
      }
  }
}
}
