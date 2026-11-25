local FILE = "assets/fonts/Bitcount-Regular.ttf"
local Fonts = {}

function Fonts.load()
    Fonts.title = love.graphics.newFont(FILE, 64)
    Fonts.menu = love.graphics.newFont(FILE, 28)
    Fonts.hud = love.graphics.newFont(FILE, 20)
end

return Fonts