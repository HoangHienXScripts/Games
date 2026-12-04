-- Nameless_Monkey Utils v0.1 --
local ws, plrs, reps
ws = game:GetService("Workspace")
plrs = game:GetService("Players")
reps = game:GetService("ReplicatedStorage")

local vars, module, plr
vars = {}
module = {}
plr = plrs.LocalPlayer

local fign = Instance.new("Folder", ws)
fign.Name = "HHxScripts:Objects"
local fpnt = Instance.new("Part", fign)
fpnt.Name = "Current_Pos"
fpnt.Anchored = true
fpnt.CanCollide = false
fpnt.Transparency = 1
fpnt.Material = Enum.Material.Plastic
fpnt.Position = Vector3.new(0, 9999, 0)
fpnt.Size = Vector3.new(0.2, 0.2, 0.2)

function atb(t, n) return t:GetAttribute(n) end
function model_pos(t) return t:GetBoundingBox().Position end
function rcv_hrp(t) return t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") or t:FindFirstChild("HumanoidRootPart") end
function is_role(t, k) local out = false if atb(t, k) then out = true end return out end

function rcv_prompt(t)
  local descen, out = t and t:GetDescendants(), nil
  if descen and #descen > 0 then
    for _, item in pairs(descen) do
      if item and item:IsA("ProximityPrompt") then
        out = item
        break
      end
    end
  end return out
end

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

function rcv_nearby_usr(role)
  local t = {n = nil, m = math.huge}
  for _, usr in pairs(plrs:GetPlayers()) do
    if usr and usr ~= plr and usr.Character and plr.Character then
      local dst = (model_pos(usr.Character) - model_pos(plr.Character)).magnitude
      if dst < t.m and is_role(usr.Character, role) then t.m = dst
        t.n = usr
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

function rcv_unfinished_object()
  local map, out = rcv_map(), nil
  if map and map:FindFirstChild("Tasks") then
    for _, obj in pairs(map.Tasks:GetChildren()) do
      if obj and obj:IsA("Model") and not atb(obj, "TaskCompleted") then
        out = obj
        break
      end
    end
  end return out
end

module.tp_prey = function()
  local prey = rcv_nearby_usr("MonkeyBody")
  if prey then local hrp, phrp = rcv_hrp(plr), rcv_hrp(prey)
    if hrp and phrp then
      hrp.CFrame = phrp.CFrame * CFrame.new(0, 0, 3.5)
    end
  end
end

module.tp_hunter = function()
  local hunter = rcv_nearby_usr("Body")
  if hunter then local hrp, phrp = rcv_hrp(plr), rcv_hrp(hunter)
    if hrp and phrp then
      hrp.CFrame = phrp.CFrame * CFrame.new(0, 0, 4.5)
    end
  end
end

module.tp_objective = function()
  local obj = rcv_unfinished_object()
  if obj then local hrp, pos = rcv_hrp(plr), model_pos(obj)
    if hrp and pos then
      hrp.CFrame = CFrame.new(pos + Vector3.new(0, -3.5, 0))
    end
  end
end

vars.body = {
  lastpos = nil, tp = false
} module.tp_gun = function()
  local hrp, map = rcv_hrp(plr), rcv_map()
  if hrp and map and map:FindFirstChild("Weapons") then
    local item = map.Weapons:GetChildren()
    if item and #item > 0 then
      local prompt = rcv_prompt(item[1])
      if prompt and not vars.body.tp then vars.body.tp = true
        vars.body.lastpos = hrp.Position
        task.wait(0.3) hrp.CFrame = CFrame.new(model_pos(item[1]))
        task.wait(0.3) fireproximityprompt(prompt)
        task.wait(0.3) hrp.CFrame = CFrame.new(vars.body.lastpos)
        task.wait(0.1) vars.body.tp = false
      end
    end
  end
end

module.silent_aim = function()
  local hunter = rcv_nearby_usr("Body")
  if hunter then local hrp, phrp = rcv_hrp(plr), rcv_hrp(hunter)
    if hrp and phrp then
      local rmt, dir = reps.Remotes:FindFirstChild("Weapon"), (phrp.Position - hrp.Position).Unit
      if rmt and dir then
        rmt:FireServer({Kind = "Use", Origin = hrp.Position, Dir = dir})
      end
    end
  end
end

vars.flashback_tp = nil
vars.flashback_pnt = nil
module.tp_flashback = function(max_dst)
  local hrp, max_dst = rcv_hrp(plr), max_dst or 100
  if hrp then if not vars.flashback_tp then vars.flashback_tp = hrp.Position
      local pnt = Instance.new("Part", ws)
      pnt.Name = "StayP_#"..tostring(math.random(1000, 9000))
      pnt.Transparency = 0.25
      pnt.Material = Enum.Material.Neon
      pnt.Anchored = true
      pnt.CanCollide = false
      pnt.Color = Color3.new(0, 1, 1)
      pnt.Size = Vector3.new(0.2, 0.2, 0.2)
      pnt.Position = hrp.Position
      vars.flashback_pnt = pnt
    end local dst = (hrp.Position - vars.flashback_tp).magnitude
    if dst and dst >= max_dst then hrp.CFrame = CFrame.new(vars.flashback_tp) end return dst or 0
  end
end

module.clear_flashback = function()
  vars.flashback_tp = nil
  if vars.flashback_pnt then
    vars.flashback_pnt:Destroy()
  end
end

module.fixcam = function(xval)
  plr.CameraMinZoomDistance = xval
  plr.CameraMaxZoomDistance = xval
  plr.CameraMode = "Classic"
end

vars.hiding_spots = {
  ["forest"] = {{-234, 10, 4063}},
  ["maze"] = {{90, 49, 2459}},
  ["factory"] = {{1106, 51, 3234}},
  ["backrooms"] = {{294, 51, 3770}}
} module.hiding = function()
  local hrp, map = rcv_hrp(plr), rcv_map()
  if hrp and map then local map_name = map.Name:lower():gsub("map_", "")
    local spots = vars.hiding_spots[map_name]
    if spots and #spots > 0 then
      hrp.CFrame = CFrame.new(table.unpack(spots[math.random(1, #spots)]))
    else
      hrp.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 1000, 0))
    end
  end
end

vars.currently_hide = false
module.toggle_hiding = function()
  local hrp, out = rcv_hrp(plr), "false"
  if hrp then local itp = vars.currently_hide
    if not itp then fpnt.Position = hrp.Position
      task.wait(0.2) module.hiding()
      ws.CurrentCamera.CameraSubject = fpnt
      out = "true"
    else hrp.CFrame = CFrame.new(fpnt.Position)
      task.wait(0.2) fpnt.Position = Vector3.new(0, 9999, 0)
      ws.CurrentCamera.CameraSubject = hrp.Parent:FindFirstChildWhichIsA("Humanoid")
    end vars.currently_hide = not vars.currently_hide
  end return out
end

vars.auto_hiding = {
  is_hiding = false, last_pos = nil
} module.auto_hiding = function(dx_val)
  local hunter = rcv_nearby_usr("Body")
  if hunter then local hrp, phrp = rcv_hrp(plr), rcv_hrp(hunter)
    if hrp and phrp then
      if not vars.auto_hiding.is_hiding then fpnt.Position = hrp.Position end
      local dst = (fpnt.Position - phrp.Position).magnitude
      if dst and dst <= dx_val then
        if not vars.auto_hiding.is_hiding then vars.auto_hiding.is_hiding = true
          vars.auto_hiding.last_pos = hrp.Position
          task.wait(0.5) module.hiding()
          ws.CurrentCamera.CameraSubject = fpnt
        end
      else
        if vars.auto_hiding.is_hiding and vars.auto_hiding.last_pos then
          vars.auto_hiding.is_hiding = false
          hrp.CFrame = CFrame.new(vars.auto_hiding.last_pos)
          ws.CurrentCamera.CameraSubject = hrp.Parent:FindFirstChildWhichIsA("Humanoid")
        end
      end return dst or 0
    end
  end
end

module.weapons_ntf = function(...)
  local cnts, fi = {}, ...
  ws.ChildAdded:Connect(function(cx)
    if cx and cx:IsA("Model") and cx.Name:lower():sub(1, 4) == "map_" then
      local wps = cx:FindFirstChild("Weapons")
      if wps then table.insert(cnts, wps.ChildAdded:Connect(function(acx)
        fi(acx.Name.." has been added")
      end)) end
    end
  end) ws.ChildRemoved:Connect(function(cx)
    if cx and cx:IsA("Model") and cx.Name:lower():sub(1, 4) == "map_" then
      if #cnts > 0 then fi("Map removed, cleared connections")
        for idx = 1, #cnts do
          cnts[idx]:Disconnect()
          cnts[idx] = nil
        end
      end
    end
  end)
end

print("[HHxScripts: Utils loaded.]")
return module, vars
