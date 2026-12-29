Orb = {}
Orb.__index = Orb

-- Orb has positio and velocity
-- A damping of 80% slows it down when it hits the ground
function Orb.new(x, y, r_)
  local self = setmetatable({}, Orb)
  self.damping = 0.8
  self.position = createVector(x, y)
  self.velocity = createVector(0.5, 0)
  self.r = r_
  return self
end

function Orb:move()
  -- Move orb
  self.velocity:add(gravity)
  self.position:add(self.velocity)
end

function Orb:display()
  -- Draw orb
  noStroke()
  fill(200)
  ellipse(self.position.x, self.position.y, self.r * 2, self.r * 2)
end

-- Check boundaries of window
function Orb:checkWallCollision()
  if self.position.x > width - self.r then
    self.position.x = width - self.r
    self.velocity.x = self.velocity.x * -self.damping
  elseif self.position.x < self.r then
    self.position.x = self.r
    self.velocity.x = self.velocity.x * -self.damping
  end
end

function Orb:checkGroundCollision(groundSegment)
  -- Get difference between orb and ground
  local deltaX = self.position.x - groundSegment.x
  local deltaY = self.position.y - groundSegment.y

  -- Precalculate trig values
  local cosine = cos(groundSegment.rot)
  local sine = sin(groundSegment.rot)

  --[[
     Rotate ground and velocity to allow
         orthogonal collision calculations
  ]]
  local groundXTemp = cosine * deltaX + sine * deltaY
  local groundYTemp = cosine * deltaY - sine * deltaX
  local velocityXTemp = cosine * self.velocity.x + sine * self.velocity.y
  local velocityYTemp = cosine * self.velocity.y - sine * self.velocity.x

  --[[
     Ground collision - check for surface
         collision and also that orb is within
         left/rights bounds of ground segment
  ]]
  if groundYTemp > -self.r and self.position.x > groundSegment.x1 and self.position.x < groundSegment.x2 then
    -- keep orb from going into ground
    groundYTemp = -self.r
    -- bounce and slow down orb
    velocityYTemp = velocityYTemp * -1.0
    velocityYTemp = velocityYTemp * self.damping
  end

  -- Reset ground, velocity and orb
  deltaX = cosine * groundXTemp - sine * groundYTemp
  deltaY = cosine * groundYTemp + sine * groundXTemp
  self.velocity.x = cosine * velocityXTemp - sine * velocityYTemp
  self.velocity.y = cosine * velocityYTemp + sine * velocityXTemp
  self.position.x = groundSegment.x + deltaX
  self.position.y = groundSegment.y + deltaY
end
