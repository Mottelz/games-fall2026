local Tween = { active = {} }

Tween.easing = {
    linear = function(t) return t end,
    quadOut = function(t) return 1 - (1 - t) * (1 - t) end,
    backOut = function(t)
        local c1 = 1.70158
        local c3 = c1 + 1
        return 1 + c3 * (t - 1) ^ 3 + c1 * (t - 1) ^ 2
    end,
}

function Tween.to(target, props, duration, easing, OnDone)
    local from = {}
    for k in pairs(props) do from[k] = target[k] end
    table.insert(Tween.active, {
    target = target, from = from, to = props, t = 0,
    duration = duration, onDone = onDone,
    ease = Tween.easing[easing or "linear"],
    })
end

function Tween.update(dt)
    for i = #Tween.active, 1, -1 do
        local tw = Tween.active[i]
        tw.t = math.min(tw.t + dt, tw.duration)
        local k = tw.ease(tw.t / tw.duration)
        for key, goal in pairs(tw.to) do
            tw.target[key] = tw.from[key] + (goal - tw.from[key]) * k
        end
        if tw.t >= tw.duration then
            table.remove(Tween.active, i)
            if tw.onDone then tw.onDone() end
        end
    end
end

return Tween