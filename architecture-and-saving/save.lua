-- Save and load a Lua table as a file in Love2D's save folder.
local Save = {}

local FILE = "save.dat"

local function serialize(v)
    local t = type(v)
    if t == "number" or t == "boolean" then
        return tostring(v)
    elseif t == "string" then
        return string.format("%q", v)
    elseif t == "table" then
        local keys = {}
        for k in pairs(v) do table.insert(keys, k) end
        table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
        local parts = {}
        for _, k in ipairs(keys) do
            table.insert(parts, "[" .. serialize(k) .. "]=" .. serialize(v[k]))
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    error("cannot save a " .. t)
end

function Save.write(data)
    return love.filesystem.write(FILE, "return " .. serialize(data))
end

-- Returns the saved table, or `default` if there is no usable save.
function Save.read(default)
    local chunk = love.filesystem.load(FILE)   -- nil if the file is missing
    if not chunk then return default end
    local ok, data = pcall(chunk)              -- survive a damaged file
    if ok and type(data) == "table" then return data end
    return default
end

Save.serialize = serialize

return Save
