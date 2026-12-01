-- Nameless_Monkey Utils v0.1 --
local ws, plrs
ws = game:GetService("Workspace")
plrs = game:GetService("Players")

local vars, module, plr
vars = {}
module = {}
plr = plrs.LocalPlayer

function rcv_monkeys()
  local out = {}
  for _, usr in pairs(ws:GetChildren()) do
    if usr and usr:IsA("Model") and plrs:FindFirstChild(usr.Name) then
      if usr:GetAttribute("MonkeyBody") then
        out["Prey"] = usr
      else
        out["Hunter"] = usr
      end
    end
  end return out
end

function rcv_weapons()
  local out = {}
  for _, map in pairs(ws:GetChildren()) do
    if map and map:IsA("Model") and map.Name:lower():sub(1, 4) == "Map_" then
      local weapons = map:FindFirstChild("Weapons")
      if weapons and #weapons:GetChildren() > 0 then
        table.insert(out, weapons:GetChildren()[1])
      end
    end
  end return out
end

print("[HHxScripts: Utils loaded.]")
return module, vars
