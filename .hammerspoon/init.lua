hs.hotkey.bind({"ctrl"}, "`", function()
  local alacritty = hs.application.find("Alacritty")
  if alacritty and alacritty:isFrontmost() then
    alacritty:hide()
  else
    hs.application.launchOrFocus("Alacritty")
  end
end)

hs.hotkey.bind({"ctrl"}, "0", function()
  hs.application.launchOrFocus("Google Chrome")
end)

hs.hotkey.bind({"ctrl"}, "-", function()
  hs.application.launchOrFocus("Antigravity")
end)

hs.hotkey.bind({"ctrl"}, "5", function()
  hs.application.launchOrFocus("Gemini")
end)