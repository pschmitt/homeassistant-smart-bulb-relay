{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/smart_bulb_relay/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "smart_bulb_relay";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Smart Bulb Relay";
    homepage = "https://github.com/pschmitt/homeassistant-smart-bulb-relay";
    changelog = "https://github.com/pschmitt/homeassistant-smart-bulb-relay/releases";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
