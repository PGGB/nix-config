local colors = require("colors")
local icon_map = require("helpers.icon_map")

local space_settings = {
  drawing = false,
  background = {
    border_color = colors.white,
    corner_radius = 16,
    height = 30,
  },
  icon = {
    padding_left = 9,
    padding_right = 9,
    y_offset = -1,
    color = colors.white,
  },
  label = {
    font = "sketchybar-app-font:Regular:16.0",
    padding_right = 9,
    y_offset = -1,
    color = colors.white,
  },
}

local spaces = {}
for i = 1, 10 do
  local space = sbar.add("space", "space." .. i, {
    associated_space = i,
    icon = { string = i },
    space = i,
  })
  space:set(space_settings)

  space:subscribe("mouse.clicked", function(_)
    sbar.exec("yabai -m space --focus " .. i)
  end)

  space:subscribe("mouse.entered", function(_)
    space:set({ background = { border_width = 1 } })
  end)

  space:subscribe("mouse.exited", function(_)
    space:set({ background = { border_width = 0 } })
  end)

  space:subscribe("space_change", function(env)
    -- set highlighting on space change
    if env.SELECTED == "true" then
      space:set({
        drawing = true,
        label = { color = colors.bg },
        icon = { color = colors.bg },
        background = { color = colors.accent },
      })
    else
      space:set({
        label = { color = colors.accent },
        icon = { color = colors.accent },
        background = { color = colors.space_bg },
      })

      -- hide space if no windows exist on a space that isn't focused
      sbar.exec("yabai -m query --spaces --space " .. env.SID, function(space_info)
        if not space_info then return end
        space:set({drawing = #space_info.windows ~= 0})
      end)
    end
  end)
  space.cached_windows = {}

  spaces[i] = space
end

-- Helper Function Start
local function compare(array1, array2)
  if #array1 ~= #array2 then
    return false
  end

  for i = 1, #array1 do
    if array1[i] ~= array2[i] then
      return false
    end
  end

  return true
end

local function has_value(tab, val)
  for _, value in ipairs(tab) do
    if value == val then
      return true
    end
  end

  return false
end

local function removeValue(tbl, val)
  for i, v in ipairs(tbl) do
    if v == val then
      table.remove(tbl, i)
      return true  -- Exit after removing the first occurrence
    end
  end

  return false
end
-- Helper Functions End

local function icon_for_app(app_name)
  return icon_map[app_name] or ":default:"
end

local function refresh_icons_for_space(space_index)
  -- get all windows of the space
  sbar.exec("yabai -m query --windows --space " .. space_index, function(windows)
    if not windows then return end
    local icons_str = ""
    for _, window in ipairs(windows) do
      -- filter for our windows array since we have cleaned destroyed windows already
      local is_visible = has_value(spaces[space_index].cached_windows, window.id)
      if is_visible and not window["is-minimized"] then
        icons_str = icons_str .. icon_for_app(window.app) .. " "
      end
    end
    local space_item = spaces[space_index]
    if space_item then
      space_item:set({ label = { string = icons_str } })
    end
  end)
end

-- compare the windows attached to all spaces according to yabai
-- and compare them to the list we have cached, if they diverge
-- we refresh our icons
local function refresh_windows_of_spaces()
  sbar.exec("yabai -m query --spaces", function(spaces_data)
    if not spaces_data then return end
    for _, s in ipairs(spaces_data) do
      if compare(s.windows, spaces[s.index].cached_windows) then
        spaces[s.index].cached_windows = s.windows
      else
        spaces[s.index].cached_windows = s.windows
        refresh_icons_for_space(s.index)
      end
    end
  end)
end

-- since destroyed windows stay in the queries for a bit longer
-- we manually remove them from the cached windows list
local function refresh_icons_for_window_destroyed(env)
  for i, s in ipairs(spaces) do
    if removeValue(s.cached_windows, tonumber(env.YABAI_WINDOW_ID)) then
      refresh_icons_for_space(i)
      break
    end
  end
end

-- refresh icons if a window gets minimized to hide it
local function refresh_window_minimized(env)
  sbar.exec("yabai -m query --windows --window " .. env.YABAI_WINDOW_ID, function(window_data)
    refresh_icons_for_space(window_data.space)
  end)
end

-- TODO: verify this works
local function refresh_display_map()
  sbar.exec("yabai -m query --spaces", function(spaces_data)
    if not spaces_data then return end
    for _, ws in ipairs(spaces_data) do
      local space_item = spaces[ws.index]
      if space_item then
        space_item:set({ display = ws.display })
      end
    end
  end)
end

local chevron = sbar.add("item", "chevron", {
  position = "left",
  icon = "􀆊",
  label = { drawing = false },
})

sbar.add("event", "yabai_window_created")
sbar.add("event", "yabai_window_destroyed")
sbar.add("event", "yabai_window_minimized")
sbar.add("event", "yabai_window_deminimized")
sbar.add("event", "yabai_space_changed")
sbar.add("event", "yabai_window_created")
sbar.add("event", "yabai_window_destroyed")
sbar.add("event", "yabai_display_move")
-- sbar.add("event", "yabai_layout_change")

-- we subscribe to the chevron instead of the spaces because they matter for all spaces
chevron:subscribe({"forced", "yabai_window_created", "yabai_space_changed"}, refresh_windows_of_spaces)
chevron:subscribe("yabai_window_destroyed", refresh_icons_for_window_destroyed)
chevron:subscribe({"yabai_window_minimized", "yabai_window_deminimized"}, refresh_window_minimized)
chevron:subscribe("yabai_display_move", refresh_display_map)
