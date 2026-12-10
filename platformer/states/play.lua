local Play = {}
local Player = require("player")
local Collision = require("collision")
local Levels = require("levels")
local Camera = require("camera")
local Background = require("background")
local Enemies = require("enemies")
Tilemap = require("tilemap")

local player, map, collected, levelIndex, enemies, lives

local function respawn()
    player = Player.new(map.spawn.x, map.spawn.y)
    player.invulnerable = 1.5
    Camera.snap(player, map.cols * Tilemap.TILE, love.graphics.getWidth())
end

function Play.enter(opts)
    opts = opts or {}
    levelIndex = opts.level or 1
    collected = opts.coins or 0
    lives = opts.lives or 3
    map = Tilemap.load(require(Levels[levelIndex]))
    enemies = Enemies.spawn(map)
    respawn()
    Audio.startMusic()
end

local function hurt()
    Audio.play("hurt")
    lives = lives - 1
    if lives <= 0 then
        Audio.stopMusic()
        local result = { title = "GAME OVER", coins = collected }
        State.switch("gameover", result)
    else
        respawn()
    end
end

local function finishLevel()
    if levelIndex < #Levels then
        nextLevel = { coins = collected, level = levelIndex + 1, lives = lives }
        State.switch("play", nextLevel)
    else
        Audio.stopMusic()
        local result = { title = "You Win!!!", coins = collected }
        State.switch("gameover", result)
    end
end

function Play.update(dt)
    dt = math.min(dt, 1/30) 
    Player.update(player, dt, map)
    Camera.follow(player, map.cols * Tilemap.TILE, love.graphics.getWidth(), dt)

    for i = #map.coins, 1, -1 do
        if Collision.overlap(player, map.coins[i]) then
            table.remove(map.coins, i)
            collected = collected + 1
            Audio.play("coin")
        end
    end

    for _, s in ipairs(map.spikes) do
        if Collision.overlap(player, s) then
            hurt()
            return
        end
    end

    local bottom = map.rows * Tilemap.TILE + 100
    if player.y > bottom then
        hurt()
        return
    end

    Enemies.update(enemies, dt, map, player)

    for i = #enemies, 1, -1 do
        local e = enemies[i]
        if Collision.overlap(player, e) then
            local feet = player.y + player.h
            local stomp = player.vy > 0 and feet < e.y + e.h * 0.6
            if stomp then
                table.remove(enemies, i)
                Player.bounce(player)
                Audio.play("jump")
            elseif player.invulnerable <= 0 then
                hurt()
                return
            end
        end
    end
    
    if map.goal and Collision.overlap(map.goal, player) then
        finishLevel()
    end
end

function Play.draw()
    Background.draw(Camera.x)
    Camera.attach()
    Tilemap.draw(map)
    Enemies.draw(enemies)
    Player.draw(player)
    love.graphics.setColor(1, 1, 1)

    love.graphics.setFont(Fonts.hud)
    local hud = "Level: " .. levelIndex .. " Coins " .. collected .. " Lives " .. lives
    Camera.detach()
    love.graphics.print(hud, 10, 10)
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