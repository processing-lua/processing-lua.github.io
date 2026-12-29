--[[
  Multiple Particle Systems
  by Daniel Shiffman.

  Click the mouse to generate a burst of particles
  at mouse position.

  Each burst is one instance of a particle system
  with Particles and CrazyParticles (a subclass of Particle).
  Note use of Inheritance and Polymorphism.
]]

local systems

function setup()
  size(640, 360)
  systems = {}
end

function draw()
  background(0)
  for _, ps in ipairs(systems) do
    ps:run()
    ps:addParticle()
  end
  if #systems == 0 then
    fill(255)
    textAlign(CENTER)
    text("click mouse to add particle systems", width / 2, height / 2)
  end
end

function mousePressed()
  table.insert(systems, ParticleSystem.new(1, createVector(mouseX, mouseY)))
end
