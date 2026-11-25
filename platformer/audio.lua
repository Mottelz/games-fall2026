local Audio = {}
local sounds, music = {}, nil

function Audio.load()
    for _, name in ipairs({"coin", "jump", "hit"}) do
        local path = "assets/" .. name .. ".wav"
        sounds[name] = love.audio.newSource(path, "static")
    end

    music = love.audio.newSource("assets/music.wav", "stream")
    music:setLooping(true)
    music:setVolume(0.4)
end

function Audio.stopMusic() music:stop() end
function Audio.startMusic() music:play() end

function Audio.play(name)
    local s = sounds[name]
    if s then
        s:stop()
        s:play()
    end
end

return Audio