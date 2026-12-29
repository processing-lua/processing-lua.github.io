-- A subclass of Particle

-- Particle is looked up when it's used, because this file is read before Particle.lua
CrazyParticle = setmetatable({}, { __index = function(_, key) return Particle[key] end })
CrazyParticle.__index = CrazyParticle

-- Just adding one new variable to a CrazyParticle
-- It inherits all other fields from "Particle", and we don't have to retype them!
-- The CrazyParticle constructor can call the parent class (super class) constructor
function CrazyParticle.new(l)
  local self = setmetatable(Particle.new(l), CrazyParticle)
  -- "super" means do everything from the constructor in Particle

  -- One more line of code to deal with the new variable, theta
  self.theta = 0.0
  return self
end

-- Notice we don't have the method run() here; it is inherited from Particle
-- This update() method overrides the parent class update() method
function CrazyParticle:update()
  Particle.update(self)
  -- Increment rotation based on horizontal velocity
  local theta_vel = (self.velocity.x * self.velocity:mag()) / 10.0
  self.theta = self.theta + theta_vel
end

-- This display() method overrides the parent class display() method
function CrazyParticle:display()
  -- Render the ellipse just like in a regular particle
  Particle.display(self)
  -- Then add a rotating line
  pushMatrix()
  translate(self.position.x, self.position.y)
  rotate(self.theta)
  stroke(255, self.lifespan)
  line(0, 0, 25, 0)
  popMatrix()
end
