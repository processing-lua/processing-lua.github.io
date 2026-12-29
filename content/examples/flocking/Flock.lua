-- The Flock (a list of Boid objects)

Flock = {}
Flock.__index = Flock

-- An ArrayList for all the boids
function Flock.new()
  local self = setmetatable({}, Flock)
  self.boids = {}  -- Initialize the ArrayList
  return self
end

function Flock:run()
  for _, b in ipairs(self.boids) do
    b:run(self.boids)  -- Passing the entire list of boids to each boid individually
  end
end

function Flock:addBoid(b)
  table.insert(self.boids, b)
end
