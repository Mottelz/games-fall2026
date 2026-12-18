-- An overlay of live numbers. Press F3 to toggle it.
local Debug = { visible = false, counters = {} }

-- Register something to show, for example:
--   Debug.watch("bullets", function() return #Bullets.list end)
function Debug.watch(label, fn)
    table.insert(Debug.counters, { label = label, fn = fn })
end

function Debug.toggle() Debug.visible = not Debug.visible end

function Debug.draw()
    if not Debug.visible then return end
    local stats = love.graphics.getStats()
    local lines = {
        string.format("FPS: %d", love.timer.getFPS()),
        string.format("Frame: %.1f ms", love.timer.getDelta() * 1000),
        string.format("Lua memory: %.0f KB", collectgarbage("count")),
        string.format("Draw calls: %d", stats.drawcalls),
    }
    for _, c in ipairs(Debug.counters) do
        table.insert(lines, c.label .. ": " .. tostring(c.fn()))
    end

    love.graphics.setColor(0, 0, 0, 0.7)
    love.graphics.rectangle("fill", 6, 6, 230, 8 + #lines * 16)
    love.graphics.setColor(0.36, 0.84, 0.66)
    for i, line in ipairs(lines) do
        love.graphics.print(line, 12, 10 + (i - 1) * 16)
    end
    love.graphics.setColor(1, 1, 1)
end

return Debug
