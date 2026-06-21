local icons = require("icons")

local battery = sbar.add("item", "battery", {
  position = "right",
  update_freq = 120,
})

battery:subscribe({"routine", "system_woke", "power_source_change"}, function(_)
  sbar.exec("pmset -g batt", function(batt_info)
    if not batt_info then return end
    local percentage = batt_info:match("(%d+)%%")
    if not percentage then return end
    local pct = tonumber(percentage)
    local charging = batt_info:find("AC Power") ~= nil

    local icon
    if charging then
      icon = icons.battery.charging
    elseif pct > 89 then
      icon = icons.battery._100
    elseif pct > 59 then
      icon = icons.battery._75
    elseif pct > 29 then
      icon = icons.battery._50
    elseif pct > 9 then
      icon = icons.battery._25
    else
      icon = icons.battery._0
    end

    battery:set({ icon = icon, label = { string = percentage .. "%" } })
  end)
end)
