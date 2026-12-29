-- A class to describe a group of Particles
-- An ArrayList is used to manage the list of Particles

ParticleSystem = {}
ParticleSystem.__index = ParticleSystem

function ParticleSystem.new(position)
  local self = setmetatable({}, ParticleSystem)
  self.origin = position:copy()
  self.particles = {}
  return self
end

function ParticleSystem:addParticle()
  table.insert(self.particles, Particle.new(self.origin))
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
