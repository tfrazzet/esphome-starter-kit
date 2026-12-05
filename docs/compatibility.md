# Compatibility

| Target | Board definition | Validation scope |
| --- | --- | --- |
| ESP32 | NodeMCU-32S (`boards/esp32.yaml`) | Board smoke test and weather-station example |
| ESP8266 | NodeMCU v2 (`boards/esp8266.yaml`) | Board smoke test only |

This table describes what this repository currently validates. It does not
imply that every sensor, display, or integration package supports both targets.
Update it only after adding a configuration check for the relevant target.
