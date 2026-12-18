-- A list of entities. Each entity may have update(self, dt) and draw(self),
-- and sets dead = true when it should be removed.
local World = { entities = {} }

function World.add(e)
    table.insert(World.entities, e)
    return e
end

function World.update(dt)
    for i = #World.entities, 1, -1 do
        local e = World.entities[i]
        if e.update then e:update(dt) end
        if e.dead then table.remove(World.entities, i) end
    end
end

function World.draw()
    for _, e in ipairs(World.entities) do
        if e.draw then e:draw() end
    end
end

function World.clear() World.entities = {} end
function World.count() return #World.entities end

return World
