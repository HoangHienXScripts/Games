-- Rubik Utils v0.1 --
local plrs
plrs = game:GetService("Players")

local vars, module, plr
vars = {
  fs = firesignal or nil
} module = {}
plr = plrs.LocalPlayer

function push(n)
  local key = plr.PlayerGui.CubeUI.NotationPad.Panel.Keys:FindFirstChild("Key_"..n)
  if key and vars.fs and type(vars.fs) == "function" then
    vars.fs(key.Activated)
  end
end function is(n, x) return n == x end

--[[
U, R', U, R
U, R, U', R'
U', F', U, F, L', U, U, L
]]

vars.method = {
  ur1 = {"U", "R'", "U", "R"},
  ur2 = {"U", "R", "U'", "R'"},
  ufl = {"U'", "F'", "U", "F", "L'", "U", "U", "L"}
} module.turn = function(n)
  if n and type(n) == "string" then
    if is(n, "ur1") then
      
    end
  end
end

return module
