-- Untitled-Monkey Script --
local ui, utils, rs
ui = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Modules/refs/heads/main/btns_list.lua"))()
utils = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Games/refs/heads/main/Nameless_Monkey/Utils.lua"))()
rs = game:GetService("RunService")

repeat task.wait() until game:IsLoaded() or _G.skipLoad

local s_aim = Instance.new("TextButton", ui.scroll.Parent)
s_aim.Name = "Silent:Aiming_Shoot_#"..tostring(math.random(1000, 9000))
s_aim.BackgroundTransparency = 0.5
s_aim.BackgroundColor3 = Color3.new(0, 0, 0)
s_aim.Position = UDim2.new(0.75, 0, 0.5, 0)
s_aim.Size = UDim2.new(0.05, 0, 0.125, 0)
s_aim.TextScaled = true
s_aim.TextSize = 12
s_aim.TextColor3 = Color3.new(1, 1, 1)
s_aim.Text = "Shoot"
s_aim.Font = Enum.Font.Code
s_aim.Visible = false
Instance.new("UICorner", s_aim).CornerRadius = UDim.new(1, 0)

local s_hide = s_aim:Clone()
s_hide.Parent = s_aim.Parent
s_hide.Name = s_aim.Name:gsub("Aiming_Shoot", "Hiding")
s_hide.Position = UDim2.new(0.675, 0, 0.5, 0)
s_hide.Text = "Hide"

local s_pick = s_aim:Clone()
s_pick.Parent = s_aim.Parent
s_pick.Name = s_aim.Name:gsub("Aiming_Shoot", "PickGun")
s_pick.Position = UDim2.new(0.75, 0, 0.627, 0)
s_pick.Text = "Gun"

s_aim.MouseButton1Click:Connect(utils.silent_aim)
s_pick.MouseButton1Click:Connect(utils.tp_gun)
s_hide.MouseButton1Click:Connect(function()
  s_hide.TextColor3 = Color3.new(table.unpack(({["false"] = {1, 1, 1}, ["true"] = {0, 1, 0}})[utils.toggle_hiding()] or {1, 1, 1}))
end)

local vars, idte
vars = {
  version = "0.12",
  btns = {},
  cons = {}
} idte = identifyexecutor

if idte and type(idte) == "function" then idte = idte()
else idte = "Unknown"
end

function fox(n) return "HHxScripts - "..n end
function new_cnt(n, t) if not vars.cons[n] then vars.cons[n] = rs.Heartbeat:Connect(t) end end
function exit_cnt(n) if vars.cons[n] then for name, _ in next, vars.cons do if name == n then vars.cons[name]:Disconnect() vars.cons[name] = nil end end end end

function color_based_on(val) val = val or 0
  local out = {255, 255, 255}
  if val > 0 and val <= 0.25 then
    out = {0, 255, 0}
  elseif val > 0.25 and val <= 0.5 then
    out = {255, 255, 0}
  elseif val > 0.5 and val <= 0.75 then
    out = {200, 190, 0}
  elseif val > 0.75 and val <= 1 then
    out = {255, 0, 0}
  end return out
end

vars.btns.main_label = ui.add_label(fox"Main")

vars.tp = {
  prey_tp = false
} vars.btns.tp_prey = ui.add_button("Get Prey [OFF]", function()
  local btn, itp, prset = vars.btns.tp_prey, vars.tp.prey_tp, "Get Prey [ST]"
  if utils and type(utils) == "table" and utils.tp_prey and not itp then
    new_cnt("tp_prey", function()
      utils.tp_prey()
    end) ui.btn.new_text(btn, prset:gsub("ST", "ON"), {0, 1, 0})
  else
    exit_cnt("tp_prey")
    ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
  end vars.tp.prey_tp = not vars.tp.prey_tp
end)

vars.tp.troll = false
vars.btns.tp_troll = ui.add_button("Flashback Tp [OFF]", function()
  local btn, itp, prset = vars.btns.tp_troll, vars.tp.troll, "Flashback Tp [ST]"
  if utils and type(utils) == "table" and utils.tp_flashback and not itp then
    new_cnt("tp_flashback_trolling", function()
      local scale_x = utils.tp_flashback(125)
      ui.show_progress(scale_x / 125, "String: "..tostring(scale_x), 0, color_based_on(scale_x / 125))
    end) ui.btn.new_text(btn, prset:gsub("ST", "ON"), {0, 1, 0})
  else
    exit_cnt("tp_flashback_trolling")
    if utils and type(utils) == "table" and utils.clear_flashback then
      utils.clear_flashback()
      ui.hide_progress()
    end ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
  end vars.tp.troll = not vars.tp.troll
end)

vars.tp.auto_hide = false
vars.tp.auto_hide_dct_range = 35
vars.btns.auto_hide = ui.add_button("Auto Hiding [OFF]", function()
  local btn, itp, prset = vars.btns.auto_hide, vars.tp.auto_hide, "Auto Hiding [ST]"
  if utils and type(utils) == "table" and utils.auto_hiding and not itp then
    new_cnt("auto_hiding_spt", function()
      local scale_x = utils.auto_hiding(vars.tp.auto_hide_dct_range)
      ui.show_progress(vars.tp.auto_hide_dct_range / scale_x, "Hunter: "..tostring(math.floor(scale_x)), 0, color_based_on(vars.tp.auto_hide_dct_range / scale_x))
    end) ui.btn.new_text(btn, prset:gsub("ST", "ON"), {0, 1, 0})
  else
    exit_cnt("auto_hiding_spt")
    ui.hide_progress()
    ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
  end vars.tp.auto_hide = not vars.tp.auto_hide
end)

vars.silent_aim_ui = false
vars.btns.silent_aim = ui.add_button("Silent Aim [OFF]", function()
  local btn, itp, prset = vars.btns.silent_aim, vars.silent_aim_ui, "Silent Aim [ST]"
  if not itp then s_aim.Visible = not itp
    s_hide.Visible = not itp
    s_pick.Visible = not itp
    ui.btn.new_text(btn, prset:gsub("ST", "ON"), {0, 1, 0})
  else s_aim.Visible = not itp
    s_hide.Visible = not itp
    s_pick.Visible = not itp
    ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
  end vars.silent_aim_ui = not vars.silent_aim_ui
end)

vars.btns.tp_label = ui.add_label(fox"Teleport")

vars.btns.tp_prey_single = ui.add_button("Tp Prey", function()
  if utils and type(utils) == "table" and utils.tp_prey then
    utils.tp_prey()
  end
end)

vars.btns.tp_hunter_single = ui.add_button("Tp Hunter", function()
  if utils and type(utils) == "table" and utils.tp_hunter then
    utils.tp_hunter()
  end
end)

vars.btns.tp_gun = ui.add_button("Tp Gun", function()
  if utils and type(utils) == "table" and utils.tp_gun then
    utils.tp_gun()
  end
end)

vars.btns.tp_objective = ui.add_button("Tp Task", function()
  if utils and type(utils) == "table" and utils.tp_objective then
    utils.tp_objective()
  end
end)

vars.btns.tp_hiding_spot = ui.add_button("Tp Hiding-Spot", function()
  if utils and type(utils) == "table" and utils.hiding then
    utils.hiding()
  end
end)

vars.btns.sc_label = ui.add_label(fox"Settings")

vars.fixcam_loop = false
vars.btns.fixcam = ui.add_button("3RD-Person View [OFF]", function()
  local btn, itp, prset = vars.btns.fixcam, vars.fixcam_loop, "3RD-Person View [ST]"
  if utils and type(utils) == "table" and utils.fixcam and not itp then
    new_cnt("third_person_view", function()
      utils.fixcam(20)
    end) ui.btn.new_text(btn, prset:gsub("ST", "ON"), {0, 1, 0})
  else
    exit_cnt("third_person_view")
    ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
  end vars.fixcam_loop = not vars.fixcam_loop
end)

ui.ntfc("Executor: "..idte)
ui.ntfc("Version: "..vars.version..", By HHxScripts")
