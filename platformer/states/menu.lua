local Menu = {}


function Menu.draw()
    local w = love.graphics.getWidth()
    love.graphics.setColor(0.96, 0.95, 0.92)
    love.graphics.setFont(Fonts.title)
    love.graphics.printf("PLATFORMER", 0, 150, w, "center")
    UI.draw(menu, Fonts.menu)
end

function Menu.enter()
    Audio.stopMusic()
    menu = UI.menu({
        { label = "Play", action = function() State.switch("play") end },
        { label = "Quit", action = function() love.event.quit() end }
    }, 300)
end

function Menu.keypressed(key) UI.keypressed(menu, key) end
function Menu.mousepressed(x, y) UI.mousepressed(menu, x, y) end


return Menu