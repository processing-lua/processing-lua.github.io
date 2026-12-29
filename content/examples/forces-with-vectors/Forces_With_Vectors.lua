--[[
  Forces (Gravity and Fluid Resistence) with Vectors
  by Daniel Shiffman.

  Demonstration of multiple forces acting on bodies.
  Bodies experience gravity continuously and fluid
  resistance when in "water".
]]

-- Five moving bodies
local movers = {}

-- Liquid
local liquid

function setup()
  size(640, 360)
  reset()
  -- Create liquid object
  liquid = Liquid.new(0, height / 2, width, height / 2, 0.1)
end

function draw()
  background(0)

  -- Draw water
  liquid:display()

  for _, mover in ipairs(movers) do
    -- Is the Mover in the liquid?
    if liquid:contains(mover) then
      -- Calculate drag force
      local drag = liquid:drag(mover)
      -- Apply drag force to Mover
      mover:applyForce(drag)
    end

    -- Gravity is scaled by mass here!
    local gravity = createVector(0, 0.1 * mover.mass)
    -- Apply gravity
    mover:applyForce(gravity)

    -- Update and display
    mover:update()
    mover:display()
    mover:checkEdges()
  end

  fill(255)
  text("click mouse to reset", 10, 30)
end

function mousePressed()
  reset()
end

-- Restart all the Mover objects randomly
function reset()
  for i = 0, 9 do
    movers[i + 1] = Mover.new(random(0.5, 3), 40 + i * 70, 0)
  end
end
