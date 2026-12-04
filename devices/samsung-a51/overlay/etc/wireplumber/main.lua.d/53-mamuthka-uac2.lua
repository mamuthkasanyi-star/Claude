-- Mamuthka linux (Galaxy A51): a „USB-mikrofon” mód UAC2-gadget hangkártyája
-- (mamuthka-usb-hang be). Csak akkor létezik, ha a mód be van kapcsolva.
-- Kis késleltetés, nincs felfüggesztés (a host felé folyamatos legyen az
-- adatfolyam), a gadget egyetlen formátuma: 48 kHz, S16LE, sztereó.
table.insert(alsa_monitor.rules, {
  matches = {
    { { "alsa.card_name", "equals", "UAC2_Gadget" } },
    { { "node.name", "matches", "alsa_*UAC2*" } },
  },
  apply_properties = {
    ["audio.format"] = "S16LE",
    ["audio.rate"] = 48000,
    ["audio.channels"] = 2,
    ["audio.position"] = "FL,FR",
    ["api.alsa.period-size"] = 256,
    ["api.alsa.headroom"] = 256,
    ["session.suspend-timeout-seconds"] = 0,
    ["node.pause-on-idle"] = false,
    ["priority.session"] = 100,
  },
})
