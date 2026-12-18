local Orb = {}
Orb.__index = Orb

function Orb.new(x, y)
    return setmetatable({ x = x, y = y, r = 12, age = 0 }, Orb)
end

function Orb:update(dt)
    self.age = self.age + dt
    if self.age > 8 then self.dead = true end    -- expires
end

function Orb:draw()
    love.graphics.setColor(1, 0.71, 0.28)
    love.graphics.circle("fill", self.x, self.y, self.r)
end

return Orb
