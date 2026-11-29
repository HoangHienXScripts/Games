local ids = game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Games/refs/heads/main/Loader/Utils.lua")
ids = ids:split(",\n")

if #ids > 0 then
  local new_ids, plc = {}, tostring(game.PlaceId)
  for i = 1, #ids do
    local id = ids[i]:split("[+]")
    new_ids[id[1]] = id[2]
  end if new_ids[plc] and #new_ids[plc]:sub(1, 5):match("https") then
    local ss, er = pcall(function() loadstring(game:HttpGet(new_ids[plc]))() end)
    if not ss then print("[Failed, Error: "..er.."]") end
  end
end
