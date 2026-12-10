local Shaders = {}

local FLASH = [[
extern number amount;
vec4 effect(vec4 color, Image tex, vec2 uv, vec2 screen) {
    vec4 px = Texel(tex, uv) * color;
    return vec4(mix(px.rgb, vec3(1.0), amount), px.a);
}
]]


local VIGNETTE = [[
vec4 effect(vec4 color, Image tex, vec2 uv, vec2 screen) {
    vec4 px = Texel(tex, uv) * color;
    float d = distance(uv, vec2(0.5));
    float dark = smoothstep(0.35, 0.85, d);
    return vec4(px.rgb * (1.0 - dark * 0.6), px.a);
}
]]

function Shaders.load()
    Shaders.flash = love.graphics.newShader(FLASH)
    Shaders.vignette = love.graphics.newShader(VIGNETTE)
end

return Shaders