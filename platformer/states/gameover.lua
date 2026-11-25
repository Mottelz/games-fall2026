local GameOver = {}

function GameOver.enter(info)
    info = info or {}
    coins = info.coins or 0
    title = info.title or "GAME OVER"
    menu = UI.menu({
    { label = "Try Again", action = function() State.switch("play") end },
    { label = "Main Menu", action = function() State.switch("menu") end },
    }, 340)
end

function GameOver.draw()
    local w, h = love.graphics.getDimensions()
    love.graphics.setColor(0, 0, 0, 0.65)
    love.graphics.rectangle("fill", 0, 0, w, h)
    love.graphics.setColor(0.96, 0.95, 0.92)
    love.graphics.setFont(Fonts.title)
    love.graphics.printf(title, 0, 170, w, "center")
    love.graphics.setFont(Fonts.menu)
    love.graphics.printf("Coins: " .. coins, 0, 260, w, "center")
    UI.draw(menu, Fonts.menu)
end

function GameOver.keypressed(key) UI.keypressed(menu, key) end
function GameOver.mousepressed(x, y) UI.mousepressed(menu, x, y) end

return GameOver