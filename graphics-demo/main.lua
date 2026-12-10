local Tween = require("tween")
local Shake = require("shake")
local Particles = require("particles")
local Shaders = require("shaders")
local box = { x = 400, y = 300, size = 60, scale = 1, flash = 0 }
local canvas


function love.load()
    Particles.load()
    Shaders.load()
    canvas = love.graphics.newCanvas(800, 600)
end

local function hit()
    Particles.burst(box.x, box.y, 40)
    -- Shake.start(10, 0.25)
    -- box.scale = 1.5
    -- Tween.to(box, { scale = 1 }, 0.35, "backOut")
    -- box.flash = 1
    -- Tween.to(box, { flash = 0 }, 0.2, "quadOut")
end

function love.keypressed(key)
    if key == "space" then hit() end
    if key == "escape" then love.event.quit() end
end

function love.update(dt)
    Tween.update(dt)
    Shake.update(dt)
    Particles.update(dt)
    local speed = 300
    if love.keyboard.isDown("left") then box.x = box.x - speed * dt end
    if love.keyboard.isDown("right") then box.x = box.x + speed * dt end
    if love.keyboard.isDown("up") then box.y = box.y - speed * dt end
    if love.keyboard.isDown("down") then box.y = box.y + speed * dt end
end


local function drawWorld()
    Shake.attach()
    love.graphics.setColor(0.12, 0.14, 0.25)
    love.graphics.rectangle("fill", 0, 0, 800, 600)
    Shaders.flash:send("amount", box.flash)
    love.graphics.setShader(Shaders.flash)
    love.graphics.setColor(0.36, 0.84, 0.66)
    local s = box.size * box.scale
    love.graphics.rectangle("fill", box.x - s / 2, box.y - s / 2, s, s)
    love.graphics.setShader()
    Particles.draw()
    love.graphics.pop()
end

function love.draw()
    love.graphics.setCanvas(canvas)
    love.graphics.clear()
    drawWorld()
    love.graphics.setCanvas()
    love.graphics.setShader(Shaders.vignette)
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(canvas, 0, 0)
    love.graphics.setShader()
    love.graphics.print("Arrows: move Space: hit", 10, 10)
end