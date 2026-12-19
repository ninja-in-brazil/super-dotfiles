local lastApp = nil

hs.hotkey.bind({"ctrl"}, "`", function()
  local alacritty = hs.application.find("Alacritty")
  if alacritty and alacritty:isFrontmost() then
    alacritty:hide()
    if lastApp and lastApp:isRunning() then
      lastApp:activate()
    end
  else
    lastApp = hs.application.frontmostApplication()
    hs.application.launchOrFocus("Alacritty")
  end
end)

hs.hotkey.bind({"ctrl"}, "-", function()
  hs.application.launchOrFocus("Antigravity")
end)

hs.hotkey.bind({"ctrl"}, "5", function()
  hs.application.launchOrFocus("Gemini")
end)

hs.hotkey.bind({"ctrl"}, "8", function()
  hs.application.launchOrFocus("Safari")
end)