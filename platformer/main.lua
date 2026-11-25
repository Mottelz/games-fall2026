State = require("state")
Audio = require("audio")
Fonts = require("fonts")
UI = require("ui")


function love.load()
    Audio.load()
    Fonts.load()
    State.register("menu", require("states.menu"))
    State.register("play", require("states.play"))
    State.register("pause", require("states.pause"))
    State.register("gameover", require("states.gameover"))
    State.switch("menu")
    -- State.switch("play")
end

function love.update(dt) State.update(dt) end

function love.draw() State.draw() end

function love.keypressed(...) State.forward("keypressed", ...) end

function love.keyreleased(...) State.forward("keyreleased", ...) end

function love.mousepressed(...) State.forward("mousepressed", ...) end