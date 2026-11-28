-- VoxSeas --
local ui, utils, rs
ui = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Modules/refs/heads/main/btns_list.lua"))()
utils = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Games/refs/heads/main/VoxSeas/Utils.lua"))()
rs = game:GetService("RunService")

local vars
vars = {
  version = "v0.01",
  btns = {},
  cons = {}
}

function fox(n) return "HHxScripts - "..n end
function new_cnt(n, t) if not vars.cons[n] then vars.cons[n] = t end end
function exit_cnt(n) if vars.cons[n] then vars.cons[n]:Disconnect() vars.cons[n] = nil end end

vars.btns.main_label = ui.add_label(fox"Main")

vars.gun = {
  auto = false
} vars.btns.gun_shoot = ui.add_button("Auto ShootGun [OFF]", function()
  local btn, prset = vars.btns.gun_shoot, "Auto ShootGun [ST]"
  if not vars.gun.auto then
    new_cnt("auto_firegun", rs.Heartbeat:Connect(function()
      if utils and type(utils) == "table" and utils.firegun then
        utils.firegun()
      end
    end)) ui.btn.new_text(btn, prset:gsub("ST", "ON"), {0, 1, 0})
  else
    exit_cnt("auto_firegun")
    ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
  end vars.gun.auto = not vars.gun.auto
end)

print("[VoxSeas Script by HHxScripts, "..vars.version.."]")
