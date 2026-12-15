# Unixtime Converter

A launcher plugin for [Dux Modular Shell](https://github.com/JustLinuxUser/dms) that converts Unix timestamps to human-readable dates and converts date strings back to Unix timestamps.

## Features

- Convert a Unix timestamp to ISO 8601 format
- Convert a Unix timestamp with a custom Qt date-time format
- Convert date and date-time strings to Unix timestamps
- Copy the converted value to the clipboard from the launcher
- Configure the plugin trigger

## Usage

Open the DMS launcher and enter the configured trigger followed by a value.

The default trigger is `~` in `plugin.json`; the component may also load the saved trigger from plugin settings.

### Unix timestamp to date

```text
~ 1704067200
```

This returns:

```text
2024-01-01T00:00:00.000Z
```

To use a custom output format, add a Qt date-time format after the timestamp:

```text
~ 1704067200 yyyy-MM-dd HH:mm:ss
```

Use `iso` as the format name to return ISO 8601 output:

```text
~ 1704067200 iso
```

### Date to Unix timestamp

```text
~ 2024-01-01
```

This returns the Unix timestamp for the date.

You can also enter date and date-time values in formats such as:

- `dd-MM-yyyy`
- `dd.MM.yyyy`
- `dd-MM-yyyyTHH:mm`
- `dd.MM.yyyyTHH:mm:ss`
- `yyyy-MM-dd`
- `MM/dd/yyyy`

Locale date formats are also detected with `Qt.locale()`.

## Result behavior

The launcher result includes a copy action. Selecting the result copies the converted value to the system clipboard with `dms clipboard copy` and, when available, shows a DMS info toast.

## Plugin structure

| File | Purpose |
| --- | --- |
| `plugin.json` | Plugin metadata, trigger, component, settings, and permissions |
| `Converter.qml` | Conversion logic and launcher actions |
| `ConverterSettings.qml` | Plugin settings page |

## Metadata

- Plugin ID: `unixtimeConverter`
- Name: `Unixtime converter`
- Version: `1.0.0`
- Type: `launcher`
- Default trigger: `~`
- Required permissions: `settings_read`, `settings_write`
