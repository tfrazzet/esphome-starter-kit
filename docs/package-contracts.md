# Package contracts

| Package | Inputs | Exports / assumptions |
| --- | --- | --- |
| `boards/esp32.yaml` | None | NodeMCU-32S ESP32 target using Arduino framework |
| `boards/esp8266.yaml` | None | NodeMCU v2 ESP8266 target |
| `components/buses/i2c.yaml` | `i2c_bus_id`, `i2c_bus_sda`, `i2c_bus_scl`, `i2c_bus_scan` | Configures one I²C bus using caller-supplied pins |
| `components/buses/spi.yaml` | `spi_bus_id`, `spi_clk_pin`, `spi_bus_mosi_pin`, `spi_bus_miso_pin`, `spi_interface` | Configures one SPI bus using caller-supplied pins |
| `components/sensors/dht11.yaml` | `dht11_pin`, `dht11_update_interval`, `dht11_temperature_offset`, `dht11_temperature_name`, `dht11_humidity_name` | Exports `dht11_temperature` and `dht11_humidity` |
| `components/sensors/mq135.yaml` | `mq135_pin`, `mq135_update_interval`, `mq135_voltage_name` | Exports `mq135_analog_voltage` (ADC input voltage only; no gas concentration calculation) |
| `components/sensors/time.yaml` | `time_update_interval`, `time_format`; requires `sntp_time` | Exports `clock_current_time` |
| `components/sensors/date.yaml` | `date_update_interval`, `date_format`; requires `sntp_time` | Exports `clock_current_date` |
| `services/wifi.yaml` | `wifi_ssid`, `wifi_static_ip`, `network_gateway`, `network_subnet`, `network_dns1`, `network_dns2`, `ap_ssid`; secrets `wifi_password`, `wifi_ap_password` | Wi-Fi, fallback AP, captive portal; exports `wifi_connection` |
| `services/api.yaml` | `api_port`; secret `api_encryption_key` | Encrypted ESPHome native API |
| `services/ota.yaml` | Secret `ota_password` | ESPHome OTA update service |
| `services/sntp_time.yaml` | `time_platform`, `time_timezone`; requires `logger.yaml` | Exports `sntp_time` |
| `services/http_request.yaml` | None | HTTP client with TLS certificate verification enabled |
| `integrations/openweathermap.yaml` | `latitude`, `longitude`, `units`, `language`, `weather_conditions_update_interval`; secret substitution `openweathermap_api_key` | HTTP/JSON integration; exports `openweathermap_temperature`, `openweathermap_feels_like`, `openweathermap_humidity`, `openweathermap_condition`, and `openweathermap_condition_text` |

The weather-station example supplies these inputs in
`examples/weather-station/config.yaml`. Display rendering and weather icon fonts
remain in the example because they depend on its UI and assets.
