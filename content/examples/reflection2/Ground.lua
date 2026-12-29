Ground = {}
Ground.__index = Ground

-- Constructor
function Ground.new(x1, y1, x2, y2)
  local self = setmetatable({}, Ground)
  self.x1 = x1
  self.y1 = y1
  self.x2 = x2
  self.y2 = y2
  self.x = (x1 + x2) / 2
  self.y = (y1 + y2) / 2
  self.len = dist(x1, y1, x2, y2)
  self.rot = atan2((y2 - y1), (x2 - x1))
  return self
end
