local ROW_H = 56
local ROW_W = 320

local UI = {}

local function rowRect(menu, i)
    local x = (love.graphics.getWidth() - ROW_W) / 2
    return x, menu.y + (i - 1) * ROW_H, ROW_W, ROW_H - 8
end

function UI.menu(items, y)
    return { items = items, y = y, selected = 1 }
end

function UI.draw(menu, font)
    love.graphics.setFont(font)
    for i, item in ipairs(menu.items) do
        local x, y, w, h = rowRect(menu, i)
        if i == menu.selected then
            love.graphics.setColor(1, 0.71, 0.28)
            love.graphics.rectangle("fill", x, y, w, h, 10, 10)
            love.graphics.setColor(0.08, 0.09, 0.17)
        else
            love.graphics.setColor(0.12, 0.14, 0.25)
            love.graphics.rectangle("fill", x, y, w, h, 10, 10)
            love.graphics.setColor(0.96, 0.95, 0.92)
        end
        local textY = y + (h - font:getHeight()) / 2
        love.graphics.printf(item.label, x, textY, w, "center")
    end
end

function UI.keypressed(menu, key)
    if key == "up" then
        menu.selected = (menu.selected - 2) % #menu.items + 1
    elseif key == "down" then
        menu.selected = menu.selected % #menu.items + 1
    elseif key == "return" then
        menu.items[menu.selected].action()
    end
end

function UI.mousepressed(menu, mx, my)
    for i, item in ipairs(menu.items) do
        local x, y, w, h = rowRect(menu, i)
        if mx >= x and mx <= x + w and my >= y and my <= y + h then
            menu.selected = i
            item.action()
        end
    end
end

return UI