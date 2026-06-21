local front_app = sbar.add("item", "front_app")

front_app:subscribe("front_app_switched", function(env)
  if env.INFO ~= "WindowManager" then
    front_app:set({
      label = { string = env.INFO },
      icon = { background = { image = "app." .. env.INFO } },
    })
  end
end)
