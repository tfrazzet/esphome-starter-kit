# ESPHome Starter Kit

Reusable, opt-in ESPHome packages for projects targeting ESP32 and ESP8266.
The weather station is an example application, not the purpose of the framework.

## Repository layout

```text
boards/                 Board and framework definitions
components/             Hardware packages: buses and sensors
services/               Common device services: Wi-Fi, API, OTA, time, logging
integrations/            External services, such as OpenWeatherMap
examples/                 Complete applications composed from the packages
  weather-station/
tests/                    Minimal board configuration smoke tests
docs/                     Package conventions and support matrix
fonts/                    Font assets used by examples
```

`main.yaml` is a compatibility entry point for the weather-station example.
New applications should compose only the packages they need in their own
configuration.

## Getting started

1. Install ESPHome and copy `secrets.yaml.template` to `secrets.yaml`.
2. Set the Wi-Fi, network, location, API encryption, OTA, and (for the weather
   example) OpenWeatherMap values in `secrets.yaml`.
3. Review the project-specific substitutions in
   `examples/weather-station/config.yaml`, such as node name, sensor pin,
   timezone, and weather refresh interval.
4. Validate and run the example:

   ```sh
   esphome config main.yaml
   esphome run main.yaml
   ```

Never commit `secrets.yaml`. If a real API key has already been published, revoke
it with its provider and create a replacement.

## Package conventions

- `boards/` contains target board/framework declarations, not application logic.
- `components/` contains hardware-facing packages. Pin numbers and update
  intervals are supplied by the consuming project where they vary by board.
- `services/` contains reusable ESPHome services. Network credentials and
  project-specific settings are supplied by the consuming project.
- `integrations/` contains provider-specific behavior and its exported entities.
- `examples/` shows complete compositions. Keep display layouts, diagnostics,
  coordinates, and other application-specific choices here.
- Include packages explicitly. The SPI bus, for example, is available but is
  not enabled by the weather-station example.

Each package should document its required substitutions/secrets, IDs it exports,
hardware assumptions, and tested targets. See
[`docs/package-guidelines.md`](docs/package-guidelines.md) and
[`docs/package-contracts.md`](docs/package-contracts.md).

## Support and validation

The board smoke configurations are in `tests/configs/`. The weather-station
example is configured for the ESP32 NodeMCU-32S; the ESP8266 NodeMCU is only
smoke-tested as a board target, not as a full weather-station build. See
[`docs/compatibility.md`](docs/compatibility.md).

Run the local checks with:

```sh
esphome config main.yaml
esphome config tests/configs/esp32.yaml
esphome config tests/configs/esp8266.yaml
```

The GitHub Actions workflow runs the same configuration checks on pushes and
pull requests.

## Adding a package

1. Add the package under `components/`, `services/`, or `integrations/` according
   to its responsibility.
2. Keep project-specific pins, names, locations, and credentials outside the
   reusable package.
3. Document its contract and board support.
4. Include it in an example or smoke configuration and validate that
   configuration before claiming support.

## License

This project is licensed under the [MIT License](LICENSE).
