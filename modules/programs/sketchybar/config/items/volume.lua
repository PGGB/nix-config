local icons = require("icons")

local volume = sbar.add("item", "volume", {
  position = "right",
})

local function volume_icon(vol)
  if vol > 59 then return icons.volume._100
  elseif vol > 29 then return icons.volume._66
  elseif vol > 0 then return icons.volume._33
  else return icons.volume._0
  end
end

volume:subscribe("volume_change", function(env)
  local vol = tonumber(env.INFO)
  if vol then
    volume:set({
      icon = volume_icon(vol),
      label = { string = vol .. "%" },
    })
  end
end)
