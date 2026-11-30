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
function atb(t, n) return t:GetAttribute(n) end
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
      if enm and enm:IsA("Model") and rcv_hrp(plr) and atb(enm, "Render") ~= false and atb(enm, "Dead") ~= true then
        local dst = (rcv_hrp(plr).Position - model_pos(enm)).magnitude
        if dst < t.m then t.m = dst
          t.n = enm
        end
      end
    end out = t.n
  end return out
end

function rcv_random_str()
  local keys, out = "abcdefgh12345678", ""
  for idx = 1, #keys do
    local rdv = math.random(1, #keys)
    out = out..keys:sub(rdv, rdv)
  end return out
end

function create_tw(t)
  local hrp, hmoid = rcv_hrp(plr), rcv_hmoid(plr)
  if hrp and hmoid and hmoid.Health > 0 then
    return tws:Create(hrp, TweenInfo.new((t - hrp.Position).magnitude / 150), {CFrame = CFrame.new(t)})
  end
end

function island()
  local out = ""
  if atb(plr, "CurrentLocation") then
    out = atb(plr, "CurrentLocation")
  end return out
end

function set_data(n, v)
  local stsd, v = reps.NetworkInstances.RemoteEvents:FindFirstChild("SettingsData"), tostring(v) or "false"
  if stsd and stsd:IsA("RemoteEvent") then
    stsd:FireServer("NewValue", n, ({["false"] = 1, ["true"] = 2})[v])
  end
end

function item_mastery()
  local ahd = plr.PlayerGui.ScreenGuis.MainUI:FindFirstChild("AbilityHUD")
  if ahd and ahd:FindFirstChild("MasteryBackground") then
    return tonumber(ahd.MasteryBackground.Level.Text) or 0
  end
end

function rcv_user_stats(t)
  local eds = reps.NetworkInstances.RemoteFunctions:FindFirstChild("Elysium_DataStore")
  if eds then return eds:InvokeServer("FetchData", t, {"Statistics"}) end
end

module.exec_ifo = function()
  local idte = identifyexecutor
  if idte and type(idte) == "function" then idte = idte()
  else idte = "Unknown"
  end return idte
end

module.randomfruit = function()
  local fg = reps.NetworkInstances.RemoteFunctions:FindFirstChild("FruitGacha")
  if fg then fg:InvokeServer("Spin") end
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
  current = nil, obj = nil
} module.tween = function(pos, fi, ...)
  local hrp, rdstr = rcv_hrp(plr), rcv_random_str()
  if hrp and pos and typeof(pos):lower() == "vector3" then
    if not vars.tween.current then
      vars.tween.current = create_tw(pos)
      vars.tween.obj = hrp
      local current = vars.tween.current
      if not hrp:FindFirstChild("_F"..rdstr) then
        local flt = Instance.new("BodyVelocity", hrp)
        flt.Name = "_F"..rdstr
        flt.Velocity = Vector3.new(0, 0, 0)
        flt.MaxForce = Vector3.new(9e9, 9e9, 9e9)
      end current:Play()
      current.Completed:Wait()
      if fi and type(fi) == "function" then
        fi(...)
      end vars.tween.current = nil
      if hrp:FindFirstChild("_F"..rdstr) then
        hrp["_F"..rdstr]:Destroy()
      end
    end
  end
end

module.npcquest = function(n)
  local bp = ws.IgnoreList.Data.BillboardPoints:GetChildren()
  local srt = {["lvl"] = "Recommended", ["enm"] = "Defeat", ["str"] = "History", ["stb"] = island()}
  local out = nil
  if bp and #bp > 0 and n and type(n) == "string" and srt[n] then
    if srt[n] == island() then
      local npc = ws.IgnoreList.Int.NPCs.Quests.Grinding[srt[n]]:GetChildren()[1]
      if npc then out = model_pos(npc) end
    else
      for _, pt in pairs(bp) do
        if pt and pt:FindFirstChild(srt[n].."Quest") then
          out = pt.Position
          break
        end
      end
    end
  end return out
end

module.fruitpos = function()
  local fruit, out = ws.Playability.DroppedTools:FindFirstChildOfClass("Tool"), nil
  if fruit then out = model_pos(fruit) end
  return out
end

vars.safe = {
  farm = nil
} module.safe_farm = function(m)
  local hrp = rcv_hrp(plr)
  if hrp then if m and type(m) == "string" then
    if m == "create" then
      vars.safe.farm = Instance.new("Part", ws)
      local part, pos = vars.safe.farm, hrp.Position
      part.Anchored = true
      part.CanCollide = true
      part.Transparency = 0.85
      part.Material = Enum.Material.Neon
      part.Position = hrp.Position + Vector3.new(0, 145, 0)
      part.Size = Vector3.new(10, 1, 10)
      task.wait(0.5) module.tween(part.Position + Vector3.new(0, 2, 0))
    elseif m == "clear" then
      if vars.safe.farm then
        vars.safe.farm:Destroy()
        vars.safe.farm = nil
      end
    end
  end end
end

set_data("AutoRepeatQuest", true)
print("[HHxScripts: Utils loaded.]")
return module, vars
