local Player = {}
local Physics = require("physics")

local SPEED = 250
local JUMP = -600

function Player.new(x, y)
  return {
    x = x, y = y, w = 24, h = 36, vx = 0, vy = 0,
    onGround = false, invulnerable = 0,
  }
end

function Player.update(p, dt, map)
    local k = love.keyboard
    local move = 0

    if k.isDown("left", "a") then move = -1 end
    if k.isDown("right", "d") then move = 1 end
    p.vx = move * SPEED

    Physics.step(p, dt, map)
    p.invulnerable = math.max(0, p.invulnerable - dt)
end

function Player.jump(p)
    if p.onGround then p.vy = JUMP end
end

function Player.releaseJump(p)
    if p.vy < 0 then p.vy = p.vy * 0.5 end
end

function Player.draw(p)
    local blink = math.floor(p.invulnerable * 12) % 2 == 0
    if p.invulnerable > 0 and blink then return end
    love.graphics.setColor(0.36, 0.84, 0.66)
    love.graphics.rectangle("fill", p.x, p.y, p.w, p.h)
end

function Player.bounce(p)
    p.vy = -450
end

return Player