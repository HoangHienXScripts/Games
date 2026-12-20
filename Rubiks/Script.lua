-- Fun 3x3 Rubik Scripts
local ui, utils
ui = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Modules/refs/heads/main/btns_list.lua"))()
utils = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Games/refs/heads/main/Rubiks/Utils.lua"))()

function call(fi, ...)
  if fi and type(fi) == "function" then
    fi(...) ui.ntfc("Success: "..tostring(...))
  else
    ui.ntfc("Error: not a function")
  end
end

ui.add_label("HHxScripts - Main")

ui.add_button("UR1", function()
  call(utils.turn, "ur1")
end)

ui.add_button("UR2", function()
  call(utils.turn, "ur2")
end)

ui.add_button("ULF", function()
  call(utils.turn, "ulf")
end)

ui.add_label("HHxScripts - End")

ui.ntfc("Rubik 3x3 Scramble Helper")
ui.ntfc("Made by HHxScripts")
