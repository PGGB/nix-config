local battery_drain = sbar.add("item", "battery_drain", {
  position = "right",
  update_freq = 60,
})

local function update()
  sbar.exec([[
    info=$(ioreg -w 0 -f -r -c AppleSmartBattery)
    vol=$(echo "$info" | sed -n 's/^.*"Voltage" = \([0-9]\{1,\}\).*$/\1/p')
    amp=$(echo "$info" | sed -n 's/^.*"Amperage" = \([0-9]\{1,\}\).*$/\1/p')
    amp=$(bc <<< "if ($amp >= 2^63) $amp - 2^64 else $amp")
    bc <<< "scale=1;($vol/1000) * ($amp/1000)"
  ]], function(result)
    if result and result ~= "" then
      local wattage = result:match("[%d.-]+")
      if wattage then
        battery_drain:set({ label = wattage .. "W" })
      end
    end
  end)
end

battery_drain:subscribe({"routine", "forced"}, update)
