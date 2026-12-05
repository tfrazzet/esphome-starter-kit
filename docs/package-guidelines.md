# Package guidelines

ESPHome YAML packages are opt-in modules. Keep each package focused and make
its configuration contract explicit.

## Required documentation

For each package, document:

- purpose and the ESPHome platform/components it uses;
- required substitutions, secrets, and IDs;
- pins, buses, or other hardware assumptions;
- entities or IDs it exports;
- boards/frameworks on which it has been validated.

## Design rules

- Keep project-specific names, coordinates, network settings, and display
  layouts in `examples/<project>/`.
- Put credentials in the ignored root `secrets.yaml`; commit placeholders only
  in `secrets.yaml.template`.
- Namespace IDs by package to avoid collisions when packages are combined.
- Avoid enabling optional buses, displays, or services unless the consuming
  configuration includes them.
- Do not claim ESP32/ESP8266 compatibility until the package has been checked
  against the corresponding target configuration.
- Keep provider-specific parsing in `integrations/`; keep presentation and
  display assets in the example that uses them.

## Adding an ESPHome package

Create a YAML file in the appropriate directory, state its input contract in
the package documentation, and include it explicitly in an example. Add or
extend a configuration smoke test when the package introduces a new board or
framework combination.
