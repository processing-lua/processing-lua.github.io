--[[
  Non-orthogonal Collision with Multiple Ground Segments
  by Ira Greenberg.

  Based on Keith Peter's Solution in
  Foundation Actionscript Animation: Making Things Move!
]]

-- a table of n values, counted from 1 (rows of tables for more sizes)
local function newArray(n, ...)
  local t = {}
  for i = 1, n do
    if select("#", ...) > 1 then t[i] = newArray(...) else t[i] = (...) end
  end
  return t
end

local gravity, ground, orb

gravity = createVector(0, 0.05)
-- The ground is an array of "Ground" objects
local segments = 40
ground = newArray(segments, nil)

function setup()
  size(640, 360)
  -- An orb object that will fall and bounce around
  orb = Orb.new(50, 50, 3)

  -- Calculate ground peak heights
  local peakHeights = newArray(segments + 1, 0)
  for i = 1, #peakHeights do
    peakHeights[i] = random(height - 40, height - 30)
  end

  --[[
     Float value required for segment width (segs)
       calculations so the ground spans the entire
       display window, regardless of segment number.
  ]]
  local segs = segments
  for i = 0, segments - 1 do
    ground[i + 1] = Ground.new(width / segs * i, peakHeights[i + 1], width / segs * (i + 1), peakHeights[i + 1 + 1])
  end
end

function draw()
  -- Background
  noStroke()
  fill(0, 15)
  rect(0, 0, width, height)

  -- Move and display the orb
  orb:move()
  orb:display()
  -- Check walls
  orb:checkWallCollision()

  -- Check against all the ground segments
  for i = 1, segments do
    orb:checkGroundCollision(ground[i])
  end

  -- Draw ground
  fill(127)
  beginShape()
  for i = 1, segments do
    vertex(ground[i].x1, ground[i].y1)
    vertex(ground[i].x2, ground[i].y2)
  end
  vertex(ground[segments].x2, height)
  vertex(ground[1].x1, height)
  endShape(CLOSE)
end
