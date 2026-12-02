-- Shortcut functions --
local ws, plrs
ws = game:GetService("Workspace")
plrs = game:GetService("Players")

local vars, module, plr
vars = {}
module = {}
plr = plrs.LocalPlayer

module.ffc = function(t, n) return t:FindFirstChild(n) end
module.ffcoc = function(t, n) return t:FindFirstChildOfClass(n) end
module.ffcwia = function(t, n) return t:FindFirstChildWhichIsA(n) end
module.gc = function(t) return t:GetChildren() end
module.gd = function(t) return t:GetDescendants() end
module.atb = function(t, n) return t:GetAttribute(n) end
module.gs = function(t, n) return t:GetState(n) end

module.rcv_hrp = function(t) local out = nil
  if t.ClassName ~= "Model" then out = t and t.Character and module.ffc(t.Character, "HumanoidRootPart")
  else out = t and module.ffc(t, "HumanoidRootPart")
  end return out
end

module.rcv_hmoid = function(t) local out = nil
  if t.ClassName ~= "Model" then out = t and t.Character and module.ffcoc(t.Character, "Humanoid")
  else out = t and module.ffcoc(t, "Humanoid")
  end return out
end

module.random_string = function(leng)
  local str, out = "abcdefgh1234567890", ""
  leng = leng or 2
  for idx = 1, leng do
    local sub_str = math.random(1, #str)
    out = out .. str:sub(sub_str, sub_str)
  end return out
end

return module, vars
