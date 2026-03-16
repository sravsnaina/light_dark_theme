import QtQuick 2.12
import QtQml 2.12

QtObject {
    property color background_color: "#FFFFFF"
    property color text_color: "black"

    function setlighttheme()
    {
       background_color="#FFFFFF"
        text_color= "black"
    }

    function setdarktheme()
    {
        background_color="black"
         text_color= "#FFFFFF"
    }
}
