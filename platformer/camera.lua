local Camera = { x = 0 }

local function goalFor(target, mapWidth, viewWidth)
    local goal = target.x + target.w / 2 - viewWidth / 2
    return math.max(0, math.min(mapWidth - viewWidth, goal))
end

function Camera.follow(target, mapWidth, viewWidth, dt)
    local goal = goalFor(target, mapWidth, viewWidth)
    Camera.x = Camera.x + (goal - Camera.x) * math.min(1, dt * 8)
end

function Camera.snap(target, mapWidth, viewWidth)
    Camera.x = goalFor(target, mapWidth, viewWidth)
end

function Camera.attach()
    love.graphics.push()
    love.graphics.translate(-math.floor(Camera.x), 0)
end

function Camera.detach()
    love.graphics.pop()
end

return Camera