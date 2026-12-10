local Tilemap = require("tilemap")
local Physics = require("physics")
local Pathfinding = require("pathfinding")

local Enemies = {}

local FLY_SPEED = 90
local FLY_RANGE = 320
local PATROL_SPEED = 70
local CHASE_SPEED = 130
local SIGHT = 200

local function lineOfSight(map, a, b)
    local ax, ay = a.x + a.w / 2, a.y + a.h / 2
    local bx, by = b.x + b.w / 2, b.y + b.h / 2
    local dist = math.max(math.abs(bx - ax), math.abs(by - ay), 1)
    for i = 0, dist, 8 do
        local t = i / dist
        local x, y = ax + (bx - ax) * t, ay + (by - ay) * t
        if Tilemap.solidAtPixel(map, x, y) then return false end
    end
    return true
end

local function floorAhead(map, e)
    local ahead = (e.vx > 0) and (e.x + e.w + 2) or (e.x - 2)
    return Tilemap.solidAtPixel(map, ahead, e.y + e.h + 2)
end

local function updateFlyer(e, dt, map, player)
    e.t = e.t + dt
    e.repath = e.repath - dt
    
    local ex, ey = e.x + e.w / 2, e.y + e.h / 2
    local px, py = player.x + player.w / 2, player.y + player.h / 2
    
    if math.abs(px - ex) + math.abs(py - ey) > FLY_RANGE then
        e.path = nil
        e.y = e.y + math.sin(e.t * 3) * 20 * dt
        return
    end

    if e.repath <= 0 then
        e.repath = 0.4
        local function blocked(c, r) return Tilemap.isSolid(map, c, r) end
        local sc, sr = math.floor(ex / T) + 1, math.floor(ey / T) + 1
        local gc, gr = math.floor(px / T) + 1, math.floor(py / T) + 1
        e.path = Pathfinding.bfs(blocked, sc, sr, gc, gr)
    end

    local step = e.path and e.path[2]
    if step then
        local tx, ty = (step.c - 0.5) * T, (step.r - 0.5) * T
        local dx, dy = tx - ex, ty - ey
        local len = math.sqrt(dx * dx + dy * dy)
        if len > 1 then
            e.x = e.x + dx / len * FLY_SPEED * dt
            e.y = e.y + dy / len * FLY_SPEED * dt
        end
    end
end

local function updateWalker(e, dt, map, player)
    local dx = (player.x + player.w / 2) - (e.x + e.w / 2)
    local dy = (player.y + player.h / 2) - (e.y + e.h / 2)
    local close = math.abs(dx) < SIGHT and math.abs(dy) < 60
    local sees = close and lineOfSight(map, e, player)

    if e.state == "patrol" and sees then
        e.state = "chase"
    elseif e.state == "chase" and not sees then
        e.state = "patrol"
        local dir = (e.vx ~= 0) and (e.vx > 0 and 1 or -1) or ((dx > 0) and -1 or 1)
        e.vx = dir * PATROL_SPEED
    end

    if e.state == "chase" then
        e.vx = ((dx > 0) and 1 or -1) * CHASE_SPEED
        if not floorAhead(map, e) then e.vx = 0 end
    elseif e.hitWall or not floorAhead(map, e) then
        e.vx = -e.vx
    end

    Physics.step(e, dt, map)
end

function Enemies.spawn(map)
    local list = {}
    for _, e in ipairs(map.enemies) do
        if e.kind == "walker" then
            table.insert(list, {
                kind = "walker", x = e.x + 2, y = e.y + 4, w = 28, h = 28,
                vx = -PATROL_SPEED, vy = 0, state = "patrol",
            })
        elseif e.kind == "flyer" then
            table.insert(list, {
                kind = "flyer", x = e.x + 4, y = e.y + 4, w = 24, h = 24,
                path = nil, repath = 0, t = 0,
            })
        end
    end
    return list
end

function Enemies.update(list, dt,  map, player)
    for _, e in ipairs(list) do
        if e.kind == "walker" then
            updateWalker(e, dt, map, player)
        elseif e.kind == "flyer" then
            updateFlyer(e, dt, map, player)
        end
    end
end

function Enemies.draw(list)
    for _, e in ipairs(list) do
        if e.kind == "walker" then
            if e.state == "chase" then
                love.graphics.setColor(1, 0.45, 0.35)
            else
                love.graphics.setColor(0.9, 0.3, 0.35)
            end
            love.graphics.rectangle("fill", e.x, e.y, e.w, e.h, 6, 6)
        elseif e.kind == "flyer" then
            love.graphics.setColor(0.75, 0.45, 0.95)
            love.graphics.circle("fill", e.x + e.w / 2, e.y + e.h / 2, e.w / 2)
        end
    end
end



return Enemies