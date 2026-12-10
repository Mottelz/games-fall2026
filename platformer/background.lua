local Background = {}

local layers = {
    { factor = 0.15, colour = { 0.16, 0.18, 0.33 }, height = 260, step = 320 },
    { factor = 0.4, colour = { 0.20, 0.23, 0.42 }, height = 170, step = 220 },
    { factor = 0.65, colour = { 0.24, 0.32, 0.56 }, height = 90, step = 190 },
}

function Background.draw(cameraX)
    local w, h = love.graphics.getDimensions()
    love.graphics.setColor(0.09, 0.10, 19)
    love.graphics.rectangle("fill", 0, 0, w, h)

    for _, layer in ipairs(layers) do
        love.graphics.setColor(layer.colour)
        local shift = (cameraX * layer.factor) % layer.step
        for x = -layer.step, w + layer.step, layer.step do
            local left, right = x - shift, x - shift + layer.step
            local mid, top = left + layer.step / 2, h - layer.height
            love.graphics.polygon("fill", left, h, mid, top, right, h)
        end
    end
end

return Background