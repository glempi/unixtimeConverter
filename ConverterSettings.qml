import QtQuick
import qs.Common
import qs.Modules.Plugins
import qs.Widgets

PluginSettings {
    id: root
    pluginId: "unixtimeConverter"

    StyledText {
        width: parent.width
        text: "Unix Time Converter"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: "Open the launcher and start typing what you want to convert."
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
        bottomPadding: Theme.spacingM
    }

    StyledText {
        width: parent.width
        text: "Unix Timestamp to Date"
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.Medium
        color: Theme.surfaceText
        topPadding: Theme.spacingM
    }

    StyledText {
        width: parent.width
        text: "Enter a Unix timestamp to get ISO 8601 output."
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    StyledText {
        width: parent.width
        text: "1704067200"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.primary
        wrapMode: Text.WordWrap
        font.family: Theme.monoFontFamily
    }

    StyledText {
        width: parent.width
        text: "Add iso explicitly, or use a date-time format for custom output. Use separator '\\'"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
        topPadding: Theme.spacingM
    }

    StyledText {
        width: parent.width
        text: "1704067200 \\ iso"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.primary
        wrapMode: Text.WordWrap
        font.family: Theme.monoFontFamily
    }

    StyledText {
        width: parent.width
        text: "1704067200 \\ yyyy-MM-dd HH:mm:ss"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.primary
        wrapMode: Text.WordWrap
        font.family: Theme.monoFontFamily
    }

    StyledText {
        width: parent.width
        text: "Date to Unix Timestamp"
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.Medium
        color: Theme.surfaceText
        topPadding: Theme.spacingM
    }

    StyledText {
        width: parent.width
        text: "Enter a date or date-time value to convert it to seconds since January 1, 1970."
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    StyledText {
        width: parent.width
        text: "2024-01-01"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.primary
        wrapMode: Text.WordWrap
        font.family: Theme.monoFontFamily
    }

    StyledText {
        width: parent.width
        text: "01-01-2024"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.primary
        wrapMode: Text.WordWrap
        font.family: Theme.monoFontFamily
    }

    StyledText {
        width: parent.width
        text: "2024-01-01T12:30:00"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.primary
        wrapMode: Text.WordWrap
        font.family: Theme.monoFontFamily
    }

    StyledText {
        width: parent.width
        text: "2024-01-01 12:30:00"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.primary
        wrapMode: Text.WordWrap
        font.family: Theme.monoFontFamily
    }

    StyledText {
        width: parent.width
        text: "Supported Formats"
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.Medium
        color: Theme.surfaceText
        topPadding: Theme.spacingM
    }

    StyledText {
        width: parent.width
        text: "yyyy-MM-dd, dd-MM-yyyy, dd.MM.yyyy, MM/dd/yyyy, and date-times using HH:mm or HH:mm:ss and much more. Your locale date formats are also supported."
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    StyledText {
        width: parent.width
        text: "Using a Result"
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.Medium
        color: Theme.surfaceText
        topPadding: Theme.spacingM
    }

    StyledText {
        width: parent.width
        text: "Select the result in the launcher to copy the converted value to your clipboard."
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
        bottomPadding: Theme.spacingM
    }
}
