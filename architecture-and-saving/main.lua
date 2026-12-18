local Events = require("events")
local Save = require("save")
local World = require("world")
local Orb = require("orb")

local player = { x = 400, y = 300, r = 16 }
local score, best = 0, 0
local spawnTimer = 0

function love.load()
    local data = Save.read({ best = 0 })
    best = data.best

    -- the score system listens for events instead of being called directly
    Events.on("orb_collected", function()
        score = score + 1
        if score > best then best = score end
    end)
end

function love.update(dt)
    local speed = 280
    local k = love.keyboard
    if k.isDown("left", "a") then player.x = player.x - speed * dt end
    if k.isDown("right", "d") then player.x = player.x + speed * dt end
    if k.isDown("up", "w") then player.y = player.y - speed * dt end
    if k.isDown("down", "s") then player.y = player.y + speed * dt end

    spawnTimer = spawnTimer - dt
    if spawnTimer <= 0 then
        spawnTimer = 0.8
        local x, y = love.math.random(40, 760), love.math.random(40, 560)
        World.add(Orb.new(x, y))
    end

    World.update(dt)
    for _, e in ipairs(World.entities) do
        local dx, dy = e.x - player.x, e.y - player.y
        if not e.dead and dx * dx + dy * dy < (e.r + player.r) ^ 2 then
            e.dead = true
            Events.emit("orb_collected", e)
        end
    end
end

function love.quit()
    Save.write({ best = best })   -- runs when the window closes
end

function love.keypressed(key)
    if key == "escape" then love.event.quit() end
    if key == "r" then score = 0 end
end

function love.draw()
    World.draw()
    love.graphics.setColor(0.36, 0.84, 0.66)
    love.graphics.circle("fill", player.x, player.y, player.r)
    love.graphics.setColor(1, 1, 1)
    local hud = "Score: " .. score .. "   Best: " .. best
    hud = hud .. "   Orbs: " .. World.count()
    love.graphics.print(hud, 10, 10)
end
