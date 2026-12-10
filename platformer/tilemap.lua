local Tilemap = { TILE = 32 }
T = Tilemap.TILE

function Tilemap.load(rows)
    local map = {
        cols = #rows[1], rows = #rows,
        grid = {}, coins = {}, spikes = {}, solids = {}, enemies = {},
        spawn = { x = 64, y = 64 }, goal = nil
    }

    for r = 1, map.rows do
        map.grid[r] = {}
        for c = 1, map.cols do
            local ch = rows[r]:sub(c, c)
            local x, y = (c - 1) * T, (r - 1) * T
            map.grid[r][c] = (ch == "#") and 1 or 0
            if ch == "#" then
                table.insert(map.solids, { x = x, y = y, w = T, h = T })
            elseif ch == "c" then
                table.insert(map.coins, { x = x + 8, y = y + 8, w = 16, h = 16 })
            elseif ch == "^" then
                table.insert(map.spikes, { x = x + 4, y = y + 12, w = 24, h = 20 })
            elseif ch == "E" then
                table.insert(map.enemies, { kind = "walker", x = x, y = y })
            elseif ch == "F" then
                table.insert(map.enemies, { kind = "flyer", x = x, y = y })
            elseif ch == "P" then
                map.spawn = { x = x + 2, y = y - 8 }
            elseif ch == "G" then
                map.goal = { x = x, y = y, w = T, h = T }
            end
        end
    end

    return map
end


function Tilemap.draw(map)
    for r = 1, map.rows do
        for c = 1, map.cols do
            if map.grid[r][c] == 1 then
                love.graphics.setColor(0.35, 0.38, 0.6)
                love.graphics.rectangle("fill", (c - 1) * T, (r - 1) * T, T, T)
                love.graphics.setColor(0.42, 0.46, 0.72)
                love.graphics.rectangle("line", (c - 1) * T, (r - 1) * T, T, T)
            end
        end
    end

    love.graphics.setColor(1, 0.71, 0.28)
    for _, c in ipairs(map.coins) do
        love.graphics.circle("fill", c.x + 8, c.y + 8, 8)
    end

    love.graphics.setColor(0.9, 0.3, 0.35)
    for _, s in ipairs(map.spikes) do
        love.graphics.polygon("fill",
        s.x, s.y + s.h, s.x + s.w / 2, s.y, s.x + s.w, s.y + s.h)
    end

    if map.goal then
        love.graphics.setColor(0.36, 0.84, 0.66)
        love.graphics.rectangle("fill", map.goal.x + 12, map.goal.y, 6, T)
        local gx, gy = map.goal.x, map.goal.y
        love.graphics.polygon("fill", gx + 18, gy, gx + 32, gy + 8, gx + 18, gy + 16)
    end
end

function Tilemap.isSolid(map, col, row)
    if col < 1 or col > map.cols or row < 1 then
        return true
    end
    if row > map.rows then return false end
    return map.grid[row][col] == 1
end

function Tilemap.solidAtPixel(map, px, py)
    local col, row = math.floor(px / T) + 1, math.floor(py / T) + 1
    return Tilemap.isSolid(map, col, row)
end

function Tilemap.hits(map, r)
    local eps = 0.001
    local c1 = math.floor(r.x / T) + 1
    local c2 = math.floor((r.x + r.w - eps) / T) + 1
    local r1 = math.floor(r.y / T) + 1
    local r2 = math.floor((r.y + r.h - eps) / T) + 1
    for row = r1, r2 do
        for col = c1, c2 do
            if Tilemap.isSolid(map, col, row) then
                return true
            end
        end
    end
    return false
end

return Tilemap