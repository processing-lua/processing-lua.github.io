--[[
  Simple Particle System
  by Daniel Shiffman.

  Particles are generated each cycle through draw(),
  fall with gravity, and fade out over time.
  A ParticleSystem object manages a variable size (ArrayList)
  list of particles.
]]

local ps

function setup()
  size(640, 360)
  ps = ParticleSystem.new(createVector(width / 2, 50))
end

function draw()
  background(0)
  ps:addParticle()
  ps:run()
end
