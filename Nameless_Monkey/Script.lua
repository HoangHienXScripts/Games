-- Nameless_Monkey Script --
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
s_aim.MouseButton1Click:Connect(utils.silent_aim)

local vars, idte
vars = {
  version = "0.01",
  btns = {},
  cons = {}
} idte = identifyexecutor

if idte and type(idte) == "function" then idte = idte()
else idte = "Unknown"
end

function fox(n) return "HHxScripts - "..n end
function new_cnt(n, t) if not vars.cons[n] then vars.cons[n] = rs.Heartbeat:Connect(t) end end
function exit_cnt(n) if vars.cons[n] then for name, _ in next, vars.cons do if name == n then vars.cons[name]:Disconnect() vars.cons[name] = nil end end end end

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

vars.silent_aim_ui = false
vars.btns.silent_aim = ui.add_button("Silent Aim [OFF]", function()
  local btn, itp, prset = vars.btns.silent_aim, vars.silent_aim_ui, "Silent Aim [ST]"
  if not itp then s_aim.Visible = true
    ui.btn.new_text(btn, prset:gsub("ST", "ON"), {0, 1, 0})
  else s_aim.Visible = false
    ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
  end vars.silent_aim_ui = not vars.silent_aim_ui
end)

vars.btns.tp_label = ui.add_label(fox"Teleport")

vars.btns.tp_gun = ui.add_button("Tp Gun", function()
  if utils and type(utils) == "table" and utils.tp_gun then
    utils.tp_gun()
  end
end)

vars.btns.tp_hiding_spot = ui.add_button("Tp Hiding-Spot", function()
  if utils and type(utils) == "table" and utils.hiding then
    utils.hiding()
  end
end)

ui.ntfc("Executor: "..idte)
ui.ntfc("Version: "..vars.version..", By HHxScripts")
