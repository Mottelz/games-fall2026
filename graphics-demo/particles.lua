local Particles = {}

local function dotImage()
    local data = love.image.newImageData(8, 8)
    data:mapPixel(function(x, y)
        local d = math.sqrt((x - 3.5) ^ 2 + (y - 3.5) ^ 2)
        return 1, 1, 1, d < 4 and 1 or 0
    end)
    return love.graphics.newImage(data)
end

function Particles.load()
    local ps = love.graphics.newParticleSystem(dotImage(), 200)
    ps:setParticleLifetime(0.3, 0.8)
    -- seconds alive
    ps:setSpeed(100, 320)
    ps:setSpread(math.pi * 2)
    -- every direction
    ps:setLinearAcceleration(0, 300, 0, 500) -- gravity
    ps:setSizes(1.2, 0.2)
    -- shrink
    ps:setColors(1, 0.71, 0.28, 1,
    -- start: amber
    0.9, 0.25, 0.3, 0)
    -- end: clear red
    Particles.system = ps
end

function Particles.burst(x, y, count)
    Particles.system:setPosition(x,y)
    Particles.system:emit(count or 30)
end

function Particles.update(dt) Particles.system:update(dt) end

function Particles.draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(Particles.system)
end

return Particles