-- VoxSeas --
local ui, utils, rs
ui = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Modules/refs/heads/main/btns_list.lua"))()
utils, utils_v = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Games/refs/heads/main/VoxSeas/Utils.lua"))()
rs = game:GetService("RunService")

local vars
vars = {
  version = "0.04",
  btns = {},
  cons = {}
}

function fox(n) return "HHxScripts - "..n end
function new_cnt(n, t) if not vars.cons[n] then vars.cons[n] = t end end
function exit_cnt(n) local found = false for idx, _ in next, vars.cons do if idx == n then vars.cons[idx]:Disconnect() vars.cons[idx] = nil found = true break end end if found then found = "[-]: disconnect successful." else found = "[!]: name mismatch." end return found end
function twcl() if utils_v.tween.current then utils_v.tween.current:Cancel() if utils_v.tween.obj then local bv = utils_v.tween.obj:FindFirstChildOfClass("BodyVelocity") if bv and bv.Name:lower():match("_f") then bv:Destroy() end end end end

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
    ui.ntfc("Enemy must be in range!")
  else
    exit_cnt("auto_firegun")
    ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
    ui.ntfc("Great...")
  end vars.gun.auto = not vars.gun.auto
end)

vars.safe_spot = false
vars.btns.safe_spot = ui.add_button("Safe Farm [OFF]", function()
  local btn, itp, prset = vars.btns.safe_spot, vars.safe_spot, "Safe Farm [ST]"
  if utils and utils.safe_farm and not itp then ui.btn.new_text(btn, prset:gsub("ST", "ON"), {0, 1, 0})
    utils.safe_farm("create")
  else ui.btn.new_text(btn, prset:gsub("ST", "OFF"), {1, 1, 1})
    utils.safe_farm("clear")
  end vars.safe_spot = not vars.safe_spot
end)

vars.btns.teleport_label = ui.add_label(fox"Teleport")

vars.tp = {
  locations = {
    ["Weapon Dealer"] = {33.9, 23.8, 405.9},
    ["Gacha"] = {-1860, 19, -5347},
    ["NPC"] = utils.npcquest,
    ["Fruit"] = utils.fruitpos
  }, is_tp = false
}

vars.btns.to_recpos = ui.add_button("Recommended Quest", function()
  local btn, itp, nps = vars.btns.to_recpos, vars.tp.is_tp, vars.tp.locations["NPC"]("lvl")
  if nps and not itp then
    ui.ntfc("Tweening to Leveling Quest")
    utils.tween(nps)
    vars.tp.is_tp = false
  else
    ui.ntfc("Canceling, Wait...") twcl()
  end
end)

vars.btns.to_islpos = ui.add_button("Island Quest", function()
  local btn, itp, nps = vars.btns.to_islpos, vars.tp.is_tp, vars.tp.locations["NPC"]("stb")
  if nps and not itp then vars.tp.is_tp = true
    ui.ntfc("Tweening to this Island Quest")
    utils.tween(nps)
    vars.tp.is_tp = false
  else
    ui.ntfc("Canceling, Wait...") twcl()
  end
end)

vars.btns.to_enmpos = ui.add_button("Farm Area", function()
  local btn, itp, nps = vars.btns.to_enmpos, vars.tp.is_tp, vars.tp.locations["NPC"]("enm")
  if nps and not itp then vars.tp.is_tp = true
    ui.ntfc("Tweening to Farm Area")
    utils.tween(nps, function()
      local nitp = vars.safe_spot
      if nitp then utils.safe_farm("clear") end
      task.wait(0.05) utils.safe_farm("create") vars.safe_spot = true
      ui.btn.new_text(vars.btns.safe_spot, "Safe Farm [ON]", {0, 1, 0})
    end) vars.tp.is_tp = false
  else
    ui.ntfc("Canceling, Wait...") twcl()
  end
end)

vars.btns.to_fruit = ui.add_button("Get Fruit", function()
  local btn, itp, nps = vars.btns.to_fruit, vars.tp.is_tp, vars.tp.locations["Fruit"]()
  if nps and not itp then vars.tp.is_tp = true
    ui.ntfc("Tweening to Fruit")
    utils.tween(nps)
    vars.tp.is_tp = false
  else
    ui.ntfc("Canceling, Wait...") twcl()
  end
end)

vars.btns.tpbtn_count = 0
for location_nme, i4f in next, vars.tp.locations do
  if i4f and type(i4f) == "table" and type(i4f[1]) == "number" then
    vars.btns.tpbtn_count += 1
    vars.btns["to_location_"..tostring(vars.btns.tpbtn_count)] = ui.add_button(location_nme, function()
      local btn, itp = vars.btns["to_location_"..tostring(vars.btns.tpbtn_count)], vars.tp.is_tp
      if not itp then vars.tp.is_tp = true
        ui.ntfc("Tweening to "..location_nme)
        utils.tween(Vector3.new(table.unpack(i4f)))
        vars.tp.is_tp = false
      else
        ui.ntfc("Canceling, Wait...") twcl()
      end
    end)
  end
end

ui.ntfc("Executor: "..utils.exec_ifo())
ui.ntfc("Version: "..vars.version..", Dev by HHxScripts")
