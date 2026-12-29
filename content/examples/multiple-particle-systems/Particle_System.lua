-- An ArrayList is used to manage the list of Particles

ParticleSystem = {}
ParticleSystem.__index = ParticleSystem

-- An arraylist for all the particles
-- An origin point for where particles are birthed
function ParticleSystem.new(num, v)
  local self = setmetatable({}, ParticleSystem)
  self.particles = {}  -- Initialize the arraylist
  self.origin = v:copy()  -- Store the origin point
  for i = 1, num do
    table.insert(self.particles, Particle.new(self.origin))  -- Add "num" amount of particles to the arraylist
  end
  return self
end

function ParticleSystem:run()
  -- Cycle through the ArrayList backwards, because we are deleting while iterating
  for i = #self.particles - 1, 0, -1 do
    local p = self.particles[i + 1]
    p:run()
    if p:isDead() then
      table.remove(self.particles, i + 1)
    end
  end
end

-- Adds p, or a new particle when it's called without one
function ParticleSystem:addParticle(p)
  if p == nil then
    -- Add either a Particle or CrazyParticle to the system
    if int(random(0, 2)) == 0 then
      p = Particle.new(self.origin)
    else
      p = CrazyParticle.new(self.origin)
    end
  end
  table.insert(self.particles, p)
end

-- A method to test if the particle system still has particles
function ParticleSystem:dead()
  return #self.particles == 0
end
