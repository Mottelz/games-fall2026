local Shake = { time = 0, duration = 0, magnitude = 0 }

function Shake.start(magnitude, duration)
    Shake.magnitude = magnitude
    Shake.duration = duration
    Shake.time = duration
end

function Shake.update(dt)
    Shake.time = math.max(Shake.time - dt, 0)
end

function Shake.attach()
    love.graphics.push()
    if Shake.time > 0 then
        local strength = Shake.magnitude * (Shake.time / Shake.duration)
        love.graphics.translate(
            (love.math.random() * 2 - 1) * strength,
            (love.math.random() * 2 - 1) * strength
        )
    end
end

return Shake