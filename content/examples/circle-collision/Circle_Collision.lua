--[[
  Circle Collision with Swapping Velocities
  by Ira Greenberg.

  Based on Keith Peter's Solution in
  Foundation Actionscript Animation: Making Things Move!
]]

local balls

function setup()
  size(640, 360)
  balls = {Ball.new(100, 400, 20), Ball.new(700, 400, 80)}
end

function draw()
  background(51)

  for _, b in ipairs(balls) do
    b:update()
    b:display()
    b:checkBoundaryCollision()
  end

  balls[1]:checkCollision(balls[2])
end
