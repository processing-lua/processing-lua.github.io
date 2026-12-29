--[[
  Forces (Gravity and Fluid Resistence) with Vectors
  by Daniel Shiffman.

  Demonstration of multiple force acting on bodies (Mover class)
  Bodies experience gravity continuously
  Bodies experience fluid resistance when in "water"
]]

Mover = {}
Mover.__index = Mover

-- position, velocity, and acceleration
-- Mass is tied to size
function Mover.new(m, x, y)
  local self = setmetatable({}, Mover)
  self.mass = m
  self.position = createVector(x, y)
  self.velocity = createVector(0, 0)
  self.acceleration = createVector(0, 0)
  return self
end

-- Newton's 2nd law: F = M * A
-- or A = F / M
function Mover:applyForce(force)
  -- Divide by mass
  local f = (force / self.mass)
  -- Accumulate all forces in acceleration
  self.acceleration:add(f)
end

function Mover:update()
  -- Velocity changes according to acceleration
  self.velocity:add(self.acceleration)
  -- position changes by velocity
  self.position:add(self.velocity)
  -- We must clear acceleration each frame
  self.acceleration:mult(0)
end

-- Draw Mover
function Mover:display()
  stroke(255)
  strokeWeight(2)
  fill(255, 200)
  ellipse(self.position.x, self.position.y, self.mass * 16, self.mass * 16)
end

-- Bounce off bottom of window
function Mover:checkEdges()
  if self.position.y > height then
    self.velocity.y = self.velocity.y * -0.9  -- A little dampening when hitting the bottom
    self.position.y = height
  end
end
