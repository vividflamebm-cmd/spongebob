# TapLine Bluetooth probe

Open **Bluetooth probe** on Home or Profile. Use a physical phone to test radio access. Scanning starts only when requested. Select the intended device by name and ID suffix, then take a reading. Leaving the probe screen closes the connection. The app does not bond devices or run a background scanner.

Guests can view results without storing them. Signed-in users can review and correct the values, fill missing fields, choose a tap, and explicitly save through the existing Firestore form. Saved measurements use the same schema as manual readings. Temperature and conductivity are preview-only. The manual entry and guest simulation paths remain available.

## Proposed device contract

The phone is the BLE central. The eventual board must support BLE peripheral mode in its selected CircuitPython build. The provisional service is the [CircuitPython Nordic UART service](https://docs.circuitpython.org/projects/ble/en/latest/services.html). Advertise its service UUID for discovery. Use a recognizable local name, such as TapLine and a device suffix.

| UUID | Direction |
| --- | --- |
| `6e400001-b5a3-f393-e0a9-e50e24dcca9e` | Advertised service |
| `6e400002-b5a3-f393-e0a9-e50e24dcca9e` | Phone writes to probe |
| `6e400003-b5a3-f393-e0a9-e50e24dcca9e` | Probe notifies phone |

Each request is one ASCII line, e.g. `READ abc123` followed by LF. Reply within 45 seconds with a UTF-8 JSON object on one line, followed by LF. Echo the exact request ID as a string. The app reassembles fragmented notifications, ignores other request IDs and rejects lines over 2048 bytes.

```json
{"id":"abc123","hardness":118,"ph":7.4,"chlorine":0.42,"tds":214,"temperature":22.6,"conductivity":428}
```

Use numbers. Hardness and TDS are ppm, chlorine is mg/L, temperature is °C and conductivity is µS/cm. The optional score is an integer from 0 to 100. Omit unavailable values. At least one recognized metric is required to preview a result. For a failure send a matching ID and an error field, e.g. `{"id":"abc123","error":"not_ready"}`. No account credentials or household information are sent to the probe.

Keep the service constants and decoder in `lib/features/sensor/probe.dart` aligned with the eventual firmware. UART discovery does not authenticate hardware. Confirm the device and measurements before saving.

## Native development

After adding plugins, fully stop the previous Flutter run and launch a new native build. Hot restart reuses the installed native app. For iOS, use the Runner workspace when opening Xcode. A Firebase startup warning means the app is showing guest data and has no cloud session.
