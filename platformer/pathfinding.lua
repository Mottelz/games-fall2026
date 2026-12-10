local Pathfinding = {}

local function key(c, r) return r * 256 + c end

local function buildPath(came, c, r)
    local path, k = {}, key(c, r)
    while k do
        table.insert(path, 1, { c = k % 256, r = math.floor(k / 256) })
        k = came[k]
    end
    return path
end

function Pathfinding.bfs(isBlocked, sc, sr, gc, gr, limit)
    limit = limit or 2000
    local queue, head = { {sc, sr} }, 1
    local came = { [key(sc, sr)] = false }
    local dirs = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }

    while head <= #queue and head <= limit do
        local c, r = queue[head][1], queue[head][2]
        head = head + 1
        if c == gc and r == gr then return buildPath(came, c, r) end
        for _, d in ipairs(dirs) do
            local nc, nr = c + d[1], r + d[2]
            local nk = key(nc, nr)
            if came[nk] == nil and not isBlocked(nc, nr) then
                came[nk] = key(c, r)
                table.insert(queue, { nc, nr })
            end
        end
    end
    return nil
end

return Pathfinding