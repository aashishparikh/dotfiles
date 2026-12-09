require("hs.ipc")  -- enables the `hs` CLI for debugging

-- ctrl-alt-d types yyyymmdd. Fire on key *release* so the held ctrl/alt
-- modifiers don't get applied to the synthesized keystrokes.
hs.hotkey.bind({"ctrl", "alt"}, "d", nil, function()
    hs.eventtap.keyStrokes(os.date("%Y%m%d"))
end)

-- ctrl-alt-b opens Bluetooth settings. Fire on key release so this works
-- consistently with the other ctrl-alt shortcuts.
hs.hotkey.bind({"ctrl", "alt"}, "b", nil, function()
    hs.execute('/usr/bin/open "x-apple.systempreferences:com.apple.BluetoothSettings"')
end)
