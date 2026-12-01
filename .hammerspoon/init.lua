hs.hotkey.bind({"ctrl"}, "`", function()
  local alacritty = hs.application.find("Alacritty")
  if alacritty and alacritty:isFrontmost() then
    alacritty:hide()
  else
    hs.application.launchOrFocus("Alacritty")
  end
end)
