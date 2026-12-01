-- Nameless_Monkey Utils v0.1 --
local ws, plrs
ws = game:GetService("Workspace")
plrs = game:GetService("Players")

local vars, module, plr
vars = {}
module = {}
plr = plrs.LocalPlayer

function atb(t, n) return t:GetAttribute(n) end
function model_pos(t) return t:GetBoundingBox().Position end
function rcv_hrp(t) return t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") or t:FindFirstChild("HumanoidRootPart") end
function is_prey(t) local out = false if atb(t, "MonkeyBody") then out = true end return out end

function rcv_monkeys()
  local out = {}
  for _, usr in pairs(ws:GetChildren()) do
    if usr and usr:IsA("Model") and plrs:FindFirstChild(usr.Name) then
      if usr:GetAttribute("MonkeyBody") then
        out[usr.Name] = "Prey"
      else
        out[usr.Name] = "Hunter"
      end
    end
  end return out
end

function rcv_nearby_prey()
  local t = {n = nil, m = math.huge}
  for _, usr in pairs(plrs:GetPlayers()) do
    if usr and usr ~= plr and usr.Character and plr.Character then
      local dst = (model_pos(usr.Character) - model_pos(plr.Character)).magnitude
      if dst < t.m and is_prey(usr.Character) then t.m = dst
        t.n = usr
        break
      end
    end
  end return t.n
end

function rcv_map()
  local out = nil
  for _, map in pairs(ws:GetChildren()) do
    if map and map:IsA("Model") and map.Name:lower():sub(1, 4) == "map_" then
      out = map
      break
    end
  end return out
end

module.tp_prey = function()
  local prey = rcv_nearby_prey()
  if prey then local hrp, phrp = rcv_hrp(plr), rcv_hrp(prey)
    if hrp and phrp then
      hrp.CFrame = phrp.CFrame * CFrame.new(0, 0, 3.5)
    end
  end
end

module.tp_gun = function()
  local hrp, map = rcv_hrp(plr), rcv_map()
  if hrp and map and map:FindFirstChild("Weapons") then
    local item = map.Weapons:GetChildren()
    if item and #item > 0 then
      hrp.CFrame = CFrame.new(model_pos(item[1]))
    end
  end
end

print("[HHxScripts: Utils loaded.]")
return module, vars
