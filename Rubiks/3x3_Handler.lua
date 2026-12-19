local cube, side, color = {}, {
  "left", "right", "up", "down", "front", "back"
}, {
  "green", "blue", "white", "yellow", "red", "orange"
}

for i = 1, #side do
  cube[side[i]] = {}
end for i = 1, #side do
  for x = 1, #color do
    table.insert(cube[side[i]], color[i])
  end
end

return cube
