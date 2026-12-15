import QtQuick
import Quickshell
import qs.Services

Item {
    id: root

    property var pluginService: null
    property string trigger: "~"
    signal itemsChanged()

    Component.onCompleted: {
        console.info("Converter: Plugin loaded")
        if (pluginService) {
            trigger = pluginService.loadPluginData("unixtimeConverter", "trigger", "~")
        }
    }

    function getItems(query) {
        // console.log("Converter 1 query:", query)

        const trimmed = query.trim();
        const parts = trimmed.split(/\s+/);
        const locale = Qt.locale();

        const format = parts.length >= 2 ? parts[1] : "iso";

        let result = "";

        if (parts.length >= 2) {
            const value = Number(parts[0]);
            const date = new Date(value * 1000);

            if (isNaN(date.getTime())) {
                return null
            }

            const format = parts.slice(1).join(" ")

            if (format.toLowerCase() === "iso") {
                result = date.toISOString();
            } else {
                const displayDate = new Date(date.getTime() + date.getTimezoneOffset() * 60000);
                result = Qt.formatDateTime(displayDate, format);
            }
        } else {
            const value = Number(trimmed);

            if (!isNaN(value)) {

                // console.log("some single number mode", value)

                const date = new Date(value * 1000);

                if (!isNaN(date.getTime())) {
                    result = date.toISOString();
                }

            } else {

                // console.log("not number mode - try to detect date-time format", trimmed)

                let date = new Date(trimmed);

                if (!date || isNaN(date.getTime())) {

                    const formats = [
                        "dd-MM-yyyy",
                        "dd.MM.yyyy",
                        "dd.MM.yy",
                        "dd-MM-yyyyTHH:mm",
                        "dd.MM.yyyyTHH:mm",
                        "dd.MM.yyTHH:mm",
                        "dd-MM-yyyyTHH:mm:ss",
                        "dd.MM.yyyyTHH:mm:ss",
                        "dd.MM.yyTHH:mm:ss",
                        "yyyy-MM-dd",
                        "MM/dd/yyyy",
                        "MM/dd/yy",
                        locale.dateFormat(locale.ShortFormat),
                        locale.dateFormat(locale.LongFormat)
                    ];

                    for (const fmt of formats) {
                        const parsed = Date.fromLocaleString(locale, trimmed, fmt);
                        const dateObj = new Date(parsed);

                        if (dateObj && !isNaN(dateObj.getTime())) {

                            date = new Date(Date.UTC(
                                dateObj.getFullYear(),
                                dateObj.getMonth(),
                                dateObj.getDate(),
                                dateObj.getHours(),
                                dateObj.getMinutes(),
                                dateObj.getSeconds()
                            ));

                            break;
                        }
                    }
                }

                if (date && !isNaN(date.getTime())) {
                    const unix = Math.floor(date.getTime() / 1000);
                    result = unix.toString();
                }
            }
        }

        if (!result) {
            return null
        }

        return [{
            name: `${result}`,
            icon: "material:check_circle",
            comment: format,
            action: `copy:${result}`,
            categories: ["Converter"]
        }]
    }

    function executeItem(item) {
        if (!item || !item.action) {
            console.warn("Converter: Invalid item or action")
            return
        }

        const actionParts = item.action.split(":")
        const actionType = actionParts[0]
        const actionData = actionParts.slice(1).join(":")

        if (actionType === "copy") {
            Quickshell.execDetached(["dms", "clipboard", "copy", actionData])
            if (typeof ToastService !== "undefined") {
                ToastService.showInfo("Converter", "Copied: " + actionData)
            }
        }
    }

    onTriggerChanged: {
        if (pluginService) {
            pluginService.savePluginData("unixtimeConverter", "trigger", trigger)
        }
    }
}
