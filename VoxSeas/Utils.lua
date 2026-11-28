-- VoxSeas Utils v0.01 --
local ws, plrs, reps, tws
ws = game:GetService("Workspace")
plrs = game:GetService("Players")
reps = game:GetService("ReplicatedStorage")
tws = game:GetService("TweenService")

repeat task.wait() until game:IsLoaded() or _G.skipLoad

local vars, module, plr
vars = {}
module = {}
plr = plrs.LocalPlayer

function enemys() return ws.Playability:FindFirstChild("Enemys") end
function rcv_remote() return reps.NetworkInstances:FindFirstChild("RemoteEvents") end
function model_pos(t) return t:GetBoundingBox().Position end
function has_item(t, n) return t and t.Backpack and t.Backpack:FindFirstChild(n) or t:FindFirstChild(n) end
function has_equip(t, n) return t and t.Character and t.Character:FindFirstChild(n) or t:FindFirstChild(n) end
function rcv_hmoid(t) return t and t.Character and t.Character:FindFirstChildOfClass("Humanoid") or t:FindFirstChildOfClass("Humanoid") end
function rcv_hrp(t) return t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") or t:FindFirstChild("HumanoidRootPart") end

function rcv_nearby_enm()
  local enms, out = enemys(), nil
  if enms and #enms:GetChildren() > 0 then
    local t = {n = nil, m = math.huge}
    for _, enm in pairs(enms:GetChildren()) do
      if enm and enm:IsA("Model") and rcv_hrp(plr) and enm:GetAttribute("Render") ~= false then
        local dst = (rcv_hrp(plr).Position - model_pos(enm)).magnitude
        if dst < t.m then t.m = dst
          t.n = enm
        end
      end
    end out = t.n
  end return out
end

function create_tw(t)
  local hrp, hmoid = rcv_hrp(plr), rcv_hmoid(plr)
  if hrp and hmoid and hmoid.Health > 0 then
    return tws:Create(hrp, TweenInfo.new((t - hrp.Position).magnitude / 150), {CFrame = CFrame.new(t)})
  end
end

vars.gun = {
  call = false, delay = 0.1
} module.firegun = function(gun_name)
  local enm, rmt = rcv_nearby_enm(), rcv_remote()
  if enm and rmt and rmt.CombatTools2 and has_equip(plr, gun_name or "Flintlock") and not vars.gun.call then vars.gun.call = true
    rmt.CombatTools2:FireServer("Custom", gun_name or "Flintlock", {
      CallTime = tick(), MouseHit = model_pos(enm), DelayTime = 0.2, Combo = 2
    }) task.wait(vars.gun.delay)
    vars.gun.call = false
  else
    local hmoid = rcv_hmoid(plr)
    if has_item(plr, gun_name or "Flintlock") and hmoid and hmoid.Health > 0 then
      hmoid:EquipTool(has_item(plr, gun_name or "Flintlock"))
    end
  end
end

vars.tween = {
  current = nil
} module.tween = function(pos)
  if pos and typeof(pos):lower() == "vector3" then
    if not vars.tween.current then
      vars.tween.current = create_tw(pos)
      local current = vars.tween.current
      current:Play()
      current.Completed:Wait()
      vars.tween.current = nil
    end
  end
end

print("[HHxScripts: Utils loaded.]")
return module, vars
