local Tilemap = require("tilemap")
local T = Tilemap.TILE

local Physics = { GRAVITY = 1500 }

function Physics.step(b, dt, map)
    b.hitWall = false
    b.x = b.x + b.vx * dt
    if Tilemap.hits(map, b) then
        if b.vx > 0 then
            b.x = math.floor((b.x + b.w) / T) * T - b.w
        else
            b.x = (math.floor(b.x / T) + 1) * T
        end
        b.hitWall = true
    end

    b.vy = b.vy + Physics.GRAVITY * dt
    b.y = b.y + b.vy * dt
    b.onGround = false
    if Tilemap.hits(map, b) then
        if b.vy > 0 then
            b.y = math.floor((b.y + b.h) / T) * T - b.h
            b.onGround = true
        else
            b.y = (math.floor(b.y / T) + 1) * T
        end
        b.vy = 0
    end
end

return Physics