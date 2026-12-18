-- A tiny event bus: modules talk without knowing about each other.
local Events = { handlers = {} }

function Events.on(name, fn)
    Events.handlers[name] = Events.handlers[name] or {}
    table.insert(Events.handlers[name], fn)
end

function Events.emit(name, ...)
    for _, fn in ipairs(Events.handlers[name] or {}) do
        fn(...)
    end
end

return Events
