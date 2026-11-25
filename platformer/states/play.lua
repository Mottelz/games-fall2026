local Play = {}
local Player = require("player")
local Collision = require("collision")

local player, solids, coins, collected

function Play.enter()
    Audio.load()
    player = Player.new(100, 300)
    solids = {  
        { x = 0, y = 560, w = 480, h = 40 },
        { x = 560, y = 560, w = 240, h = 40 },
        { x = 150, y = 450, w = 160, h = 20 },
        { x = 380, y = 370, w = 160, h = 20 },
        { x = 600, y = 290, w = 160, h = 20 },   
    }

    coins = {
        { x = 222, y = 410, w = 16, h = 16 },
        { x = 452, y = 330, w = 16, h = 16 },
        { x = 672, y = 250, w = 16, h = 16 },
    }

    collected = 0
    Audio.startMusic()
end

function Play.update(dt)
    dt = math.min(dt, 1/30) 
    Player.update(player, dt, solids)
    for i = #coins, 1, -1 do
        if Collision.overlap(player, coins[i]) then
            table.remove(coins, i)
            collected = collected + 1
            Audio.play("coin")
        end
    end

    if player.y > love.graphics.getHeight() then
        Audio.play("hit")
        Audio.stopMusic()
        State.switch("gameover", {title = "You died, idiot!", coins = collected})
    end
end

function Play.draw()
    -- Draw solids
    love.graphics.setColor(0.4, 0.4, 0.5)
    for _, s in ipairs(solids) do
        love.graphics.rectangle("fill", s.x, s.y, s.w, s.h)
    end

    -- Draw coins
    love.graphics.setColor(1, 0.71, 0.28)
    for _, c in ipairs(coins) do
        love.graphics.circle("fill", c.x + 8, c.y + 8, 8)
    end

    Player.draw(player)
    love.graphics.setColor(1, 1, 1)

    love.graphics.setFont(Fonts.hud)
    love.graphics.print("Coins: " .. collected, 10, 10)
end

function Play.keypressed(key)
    if key == "space" or key == "up" or key == "w" then
        if player.onGround then Audio.play("jump") end
        Player.jump(player)
    elseif key == "p" then
        State.push("pause")
    end
end

function Play.keyreleased(key)
    if key == "space" or key == "up" or key == "w" then
        Player.releaseJump(player)
    end
end

return Play