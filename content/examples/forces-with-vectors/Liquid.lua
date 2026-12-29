--[[
  Forces (Gravity and Fluid Resistence) with Vectors
  by Daniel Shiffman.

  Demonstration of multiple force acting on bodies (Mover class)
  Bodies experience gravity continuously
  Bodies experience fluid resistance when in "water"
]]

Liquid = {}
Liquid.__index = Liquid

-- Liquid is a rectangle
-- Coefficient of drag
function Liquid.new(x_, y_, w_, h_, c_)
  local self = setmetatable({}, Liquid)
  self.x = x_
  self.y = y_
  self.w = w_
  self.h = h_
  self.c = c_
  return self
end

-- Is the Mover in the Liquid?
function Liquid:contains(m)
  local l = m.position
  if l.x > self.x and l.x < self.x + self.w and l.y > self.y and l.y < self.y + self.h then
    return true
  else
    return false
  end
end

-- Calculate drag force
function Liquid:drag(m)
  -- Magnitude is coefficient * speed squared
  local speed = m.velocity:mag()
  local dragMagnitude = self.c * speed * speed

  -- Direction is inverse of velocity
  local drag = m.velocity:copy()
  drag:mult(-1)

  -- Scale according to magnitude
  drag:setMag(dragMagnitude)
  return drag
end

function Liquid:display()
  noStroke()
  fill(127)
  rect(self.x, self.y, self.w, self.h)
end
