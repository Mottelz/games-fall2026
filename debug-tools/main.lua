local Debug = require("debugtools")
local ErrorLog = require("errorlog")

ErrorLog.install()

local dots = {}

function love.load()
    Debug.watch("dots", function() return #dots end)
    Debug.watch("mouse", function()
        local x, y = love.mouse.getPosition()
        return x .. ", " .. y
    end)
end

function love.update(dt)
    if love.keyboard.isDown("space") then
        for _ = 1, 5 do
            local x, y = love.math.random(800), love.math.random(600)
            table.insert(dots, { x = x, y = y })
        end
    end
end

function love.keypressed(key)
    if key == "f3" then Debug.toggle() end
    if key == "c" then dots = {} end
    -- X crashes on purpose, so you can see the error log
    if key == "x" then error("test crash") end
    if key == "escape" then love.event.quit() end
end

function love.draw()
    love.graphics.setColor(0.36, 0.84, 0.66)
    for _, d in ipairs(dots) do
        love.graphics.rectangle("fill", d.x, d.y, 4, 4)
    end
    love.graphics.setColor(1, 1, 1)
    local help = "Hold Space: add dots   C: clear   F3: overlay   X: crash"
    love.graphics.print(help, 10, 580)
    Debug.draw()
end
