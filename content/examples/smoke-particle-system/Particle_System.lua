-- A class to describe a group of Particles
-- An ArrayList is used to manage the list of Particles

ParticleSystem = {}
ParticleSystem.__index = ParticleSystem

-- An arraylist for all the particles
-- An origin point for where particles are birthed
function ParticleSystem.new(num, v, img_)
  local self = setmetatable({}, ParticleSystem)
  self.particles = {}  -- Initialize the arraylist
  self.origin = v:copy()  -- Store the origin point
  self.img = img_
  for i = 1, num do
    table.insert(self.particles, Particle.new(self.origin, self.img))  -- Add "num" amount of particles to the arraylist
  end
  return self
end

function ParticleSystem:run()
  for i = #self.particles - 1, 0, -1 do
    local p = self.particles[i + 1]
    p:run()
    if p:isDead() then
      table.remove(self.particles, i + 1)
    end
  end
end

-- Method to add a force vector to all particles currently in the system
function ParticleSystem:applyForce(dir)
  -- Enhanced loop!!!
  for _, p in ipairs(self.particles) do
    p:applyForce(dir)
  end
end

function ParticleSystem:addParticle()
  table.insert(self.particles, Particle.new(self.origin, self.img))
end
