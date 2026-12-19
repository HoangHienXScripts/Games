-- Fun_MiniGame: Rubik Cube 3x3 --
local module, vars = {}, {current = nil}

function replace(p, s)
  if vars.current and p and s and type(vars.current) == "table" and type(p) == "number" and type(s) == "table" then
    table.remove(vars.current, p)
    table.insert(vars.current, p, s[p])
  end
end

module.new = function()
  local cube, side, color = {}, {
    "left", "right", "up", "down", "front", "back"
  }, {
    "green", "blue", "white", "yellow", "red", "orange"
  } for i = 1, #side do cube[side[i]] = {} end
  for i = 1, #side do for x = 1, 9 do table.insert(cube[side[i]], color[i]) end
  end return cube
end

module.turn = function(t, s)
  if t and s and type(t) == "table" and type(s) == "string" then
    if s == "l" then
      vars.current = t.front replace(1, t.up) replace(4, t.up) replace(7, t.up)
      vars.current = t.up replace(1, t.back) replace(4, t.back) replace(7, t.back)
      vars.current = t.back replace(1, t.down) replace(4, t.down) replace(7, t.down)
      vars.current = t.down replace(1, t.front) replace(4, t.front) replace(7, t.front)
    elseif s == "l'" then
      vars.current = t.front replace(1, t.down) replace(4, t.down) replace(7, t.down)
      vars.current = t.up replace(1, t.front) replace(4, t.front) replace(7, t.front)
      vars.current = t.back replace(1, t.up) replace(4, t.up) replace(7, t.up)
      vars.current = t.down replace(1, t.back) replace(4, t.back) replace(7, t.back)
    elseif s == "r" then
      vars.current = t.front replace(3, t.down) replace(6, t.down) replace(9, t.down)
      vars.current = t.up replace(3, t.front) replace(6, t.front) replace(9, t.front)
      vars.current = t.back replace(3, t.up) replace(6, t.up) replace(9, t.up)
      vars.current = t.down replace(3, t.back) replace(6, t.back) replace(9, t.back)
    elseif s == "r'" then
      vars.current = t.front replace(3, t.up) replace(6, t.up) replace(9, t.up)
      vars.current = t.up replace(3, t.back) replace(6, t.back) replace(9, t.back)
      vars.current = t.back replace(3, t.down) replace(6, t.down) replace(9, t.down)
      vars.current = t.down replace(3, t.front) replace(6, t.front) replace(9, t.front)
    elseif s == "u" then
      vars.current = t.front replace(1, t.right) replace(2, t.right) replace(3, t.right)
      vars.current = t.right replace(1, t.back) replace(2, t.back) replace(3, t.back)
      vars.current = t.back replace(1, t.left) replace(2, t.left) replace(3, t.left)
      vars.current = t.left replace(1, t.front) replace(2, t.front) replace(3, t.front)
    elseif s == "u'" then
      vars.current = t.front replace(1, t.left) replace(2, t.left) replace(3, t.left)
      vars.current = t.right replace(1, t.front) replace(2, t.front) replace(3, t.front)
      vars.current = t.back replace(1, t.right) replace(2, t.right) replace(3, t.right)
      vars.current = t.left replace(1, t.back) replace(2, t.back) replace(3, t.back)
    elseif s == "d" then
      vars.current = t.front replace(7, t.right) replace(8, t.right) replace(9, t.right)
      vars.current = t.right replace(7, t.back) replace(8, t.back) replace(9, t.back)
      vars.current = t.back replace(7, t.left) replace(8, t.left) replace(9, t.left)
      vars.current = t.left replace(7, t.front) replace(8, t.front) replace(9, t.front)
    elseif s == "d'" then
      vars.current = t.front replace(7, t.left) replace(8, t.left) replace(9, t.left)
      vars.current = t.right replace(7, t.front) replace(8, t.front) replace(9, t.front)
      vars.current = t.back replace(7, t.right) replace(8, t.right) replace(9, t.right)
      vars.current = t.left replace(7, t.back) replace(8, t.back) replace(9, t.back)
    elseif s == "f" then
      vars.current = t.up replace(7, t.left) replace(8, t.left) replace(9, t.left)
      vars.current = t.right replace(7, t.up) replace(8, t.up) replace(9, t.up)
      vars.current = t.down replace(7, t.right) replace(8, t.right) replace(9, t.right)
      vars.current = t.left replace(7, t.down) replace(8, t.down) replace(9, t.down)
    elseif s == "f'" then
      vars.current = t.up replace(7, t.right) replace(8, t.right) replace(9, t.right)
      vars.current = t.right replace(7, t.down) replace(8, t.down) replace(9, t.down)
      vars.current = t.down replace(7, t.left) replace(8, t.left) replace(9, t.left)
      vars.current = t.left replace(7, t.up) replace(8, t.up) replace(9, t.up)
    elseif s == "b" then
      vars.current = t.up replace(1, t.right) replace(2, t.right) replace(3, t.right)
      vars.current = t.right replace(1, t.down) replace(2, t.down) replace(3, t.down)
      vars.current = t.down replace(1, t.left) replace(2, t.left) replace(3, t.left)
      vars.current = t.left replace(1, t.up) replace(2, t.up) replace(3, t.up)
    elseif s == "b'" then
      vars.current = t.up replace(1, t.left) replace(2, t.left) replace(3, t.left)
      vars.current = t.right replace(1, t.up) replace(2, t.up) replace(3, t.up)
      vars.current = t.down replace(1, t.right) replace(2, t.right) replace(3, t.right)
      vars.current = t.left replace(1, t.down) replace(2, t.down) replace(3, t.down)
    end return t
  end
end

module.render = function(obj)
  print(obj.Name)
end

print("[Fun_MiniGame: Rubik Cube 3x3]\n[Loaded... by HHxScripts.]")
return module
