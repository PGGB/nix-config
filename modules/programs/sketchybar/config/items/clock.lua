local clock = sbar.add("item", "clock", {
  position = "right",
  icon = "􀐫",
  update_freq = 10,
})

clock:subscribe({"routine","forced"}, function(_)
  clock:set({ label = os.date("%d/%m %H:%M") })
end)
