-- A simple Particle class, renders the particle as an image

Particle = {}
Particle.__index = Particle

function Particle.new(l, img_)
  local self = setmetatable({}, Particle)
  self.acc = createVector(0, 0)
  local vx = randomGaussian() * 0.3
  local vy = randomGaussian() * 0.3 - 1.0
  self.vel = createVector(vx, vy)
  self.loc = l:copy()
  self.lifespan = 100.0
  self.img = img_
  return self
end

function Particle:run()
  self:update()
  self:render()
end

-- Method to apply a force vector to the Particle object
-- Note we are ignoring "mass" here
function Particle:applyForce(f)
  self.acc:add(f)
end

-- Method to update position
function Particle:update()
  self.vel:add(self.acc)
  self.loc:add(self.vel)
  self.lifespan = self.lifespan - 2.5
  self.acc:mult(0)  -- clear Acceleration
end

-- Method to display
function Particle:render()
  imageMode(CENTER)
  tint(255, self.lifespan)
  image(self.img, self.loc.x, self.loc.y)
  -- Drawing a circle instead
  -- fill(255,lifespan);
  -- noStroke();
  -- ellipse(loc.x,loc.y,img.width,img.height);
end

-- Is the particle still useful?
function Particle:isDead()
  if self.lifespan <= 0.0 then
    return true
  else
    return false
  end
end
