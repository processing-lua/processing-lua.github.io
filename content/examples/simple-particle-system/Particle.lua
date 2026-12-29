-- A simple Particle class

Particle = {}
Particle.__index = Particle

function Particle.new(l)
  local self = setmetatable({}, Particle)
  self.acceleration = createVector(0, 0.05)
  self.velocity = createVector(random(-1, 1), random(-2, 0))
  self.position = l:copy()
  self.lifespan = 255.0
  return self
end

function Particle:run()
  self:update()
  self:display()
end

-- Method to update position
function Particle:update()
  self.velocity:add(self.acceleration)
  self.position:add(self.velocity)
  self.lifespan = self.lifespan - 1.0
end

-- Method to display
function Particle:display()
  stroke(255, self.lifespan)
  fill(255, self.lifespan)
  ellipse(self.position.x, self.position.y, 8, 8)
end

-- Is the particle still useful?
function Particle:isDead()
  if self.lifespan < 0.0 then
    return true
  else
    return false
  end
end
