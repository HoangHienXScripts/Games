local cube, side, color, module, vars = {}, {
  "left", "right", "up", "down", "front", "back"
}, {
  "green", "blue", "white", "yellow", "red", "orange"
}, {}, {current = nil}

for i = 1, #side do
  cube[side[i]] = {}
end for i = 1, #side do
  for x = 1, #color do
    table.insert(cube[side[i]], color[i])
  end
end

function replace(p, s)
  if vars.current and p and s and type(vars.current) == "table" and type(p) == "number" and type(s) == "string" then
    table.remove(vars.current, p)
    table.insert(vars.current, p, s)
  end
end

module.turn = function(t, s)
  if t and s and type(t) == "table" and type(s) == "string" then
    if s == "l" then
      vars.current = t.front replace(1, t.up[1]) replace(4, t.up[4]) replace(7, t.up[7])
      vars.current = t.up replace(1, t.back[1]) replace(4, t.back[4]) replace(7, t.back[7])
      vars.current = t.back replace(1, t.down[1]) replace(4, t.down[4]) replace(7, t.down[7])
      vars.current = t.down replace(1, t.front[1]) replace(4, t.front[4]) replace(7, t.front[7])
    elseif s == "l'" then
      vars.current = t.front replace(1, t.down[1]) replace(4, t.down[4]) replace(7, t.down[7])
      vars.current = t.up replace(1, t.front[1]) replace(4, t.front[4]) replace(7, t.front[7])
      vars.current = t.back replace(1, t.up[1]) replace(4, t.up[4]) replace(7, t.up[7])
      vars.current = t.down replace(1, t.back[1]) replace(4, t.back[4]) replace(7, t.back[7])
    elseif s == "r" then
      vars.current = t.front replace(3, t.down[3]) replace(6, t.down[6]) replace(9, t.down[9])
      vars.current = t.up replace(3, t.front[3]) replace(6, t.front[6]) replace(9, t.front[9])
      vars.current = t.back replace(3, t.up[3]) replace(6, t.up[6]) replace(9, t.up[9])
      vars.current = t.down replace(3, t.back[3]) replace(6, t.back[6]) replace(9, t.back[9])
    elseif s == "r'" then
      vars.current = t.front replace(3, t.up[3]) replace(6, t.up[6]) replace(9, t.up[9])
      vars.current = t.up replace(3, t.back[3]) replace(6, t.back[6]) replace(9, t.back[9])
      vars.current = t.back replace(3, t.down[3]) replace(6, t.down[6]) replace(9, t.down[9])
      vars.current = t.down replace(3, t.front[3]) replace(6, t.front[6]) replace(9, t.front[9])
    elseif s == "u" then
      vars.current = t.front replace(1, t.right[1]) replace(2, t.right[2]) replace(3, t.right[3])
      vars.current = t.right replace(1, t.back[1]) replace(2, t.back[2]) replace(3, t.back[3])
      vars.current = t.back replace(1, t.left[1]) replace(2, t.left[2]) replace(3, t.left[3])
      vars.current = t.left replace(1, t.front[1]) replace(2, t.front[2]) replace(3, t.front[3])
    elseif s == "u'" then
      vars.current = t.front replace(1, t.left[1]) replace(2, t.left[2]) replace(3, t.left[3])
      vars.current = t.right replace(1, t.front[1]) replace(2, t.front[2]) replace(3, t.front[3])
      vars.current = t.back replace(1, t.right[1]) replace(2, t.right[2]) replace(3, t.right[3])
      vars.current = t.left replace(1, t.back[1]) replace(2, t.back[2]) replace(3, t.back[3])
    end
  end
end

return module
