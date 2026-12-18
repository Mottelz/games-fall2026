-- Write every crash to crash.log in the save folder, then show Love2D's
-- normal blue error screen.
local ErrorLog = {}

function ErrorLog.install()
    local original = love.errorhandler or love.errhand
    love.errorhandler = function(msg)
        local trace = debug.traceback(tostring(msg), 2)
        love.filesystem.append("crash.log",
            os.date("%Y-%m-%d %H:%M:%S") .. "\n" .. trace .. "\n\n")
        if original then return original(msg) end
    end
end

return ErrorLog
