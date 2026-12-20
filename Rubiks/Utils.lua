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
end

function scramble(t)
  if t and type(t) == "table" and #t > 0 then
    for i = 1, #t do push(t[i])
      task.wait(0.25)
    end
  end
end

function is(t, x) local out = false
  if t and x and type(t) == "table" and type(x) == "string" then
    local rst = t[x] or nil
    if rst then out = true end
  end return out
end

vars.method = {
  ur1 = {"U", "R'", "U", "R"},
  ur2 = {"U", "R", "U'", "R'"},
  ufl = {"U'", "F'", "U", "F", "L'", "U", "U", "L"}
} module.turn = function(n)
  if n and type(n) == "string" and is(vars.method, n) then
    scramble(vars.method[n])
  end
end

print("[Rubik Utils Loaded]")
return module
