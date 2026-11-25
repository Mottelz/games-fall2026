local Pause = {}

function Pause.draw()
    local w, h = love.graphics.getDimensions()
    love.graphics.setColor(0, 0, 0, 0.6)
    love.graphics.rectangle("fill", 0, 0, w, h)
    love.graphics.setColor(1, 1, 1)
    love.graphics.setFont(Fonts.title)
    love.graphics.printf("PAUSED", 0, 200, w, "center")
    UI.draw(menu, Fonts.menu)
end

function Pause.enter() 
    Audio.stopMusic()
    menu = UI.menu({
        {label = "Continue", action = function() State.pop() end},
        {label = "Main Menu", action = function() State.switch("menu") end}       
    }, 300) 
end

function Pause.leave() Audio.startMusic() end

function Pause.keypressed(key)
    UI.keypressed(menu, key)
end

function Pause.mousepressed(x, y) UI.mousepressed(menu, x, y) end

return Pause