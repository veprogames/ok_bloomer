local S, PS = core.get_translator("ok_bloomer")

local parse_value = function(raw)
    if raw == nil then
        return nil
    end
    local number = tonumber(string.sub(raw, 5))
    if number == nil then
        return nil
    end
    return number / 1000
end

core.register_chatcommand("config_bloom", {
    params = {},
    description = S("Open the Bloom Configuration Menu"),
    func = function(name, params)
        local player = core.get_player_by_name(name)
        if player == nil then
            return
        end
        local bloom = player:get_lighting().bloom
        core.show_formspec(name, "ok_bloomer:config", string.format([[
            formspec_version[10]
            size[8,5]
            label[1,1;Intensity]
            scrollbar[1,1.25;6,0.5;horizontal;bloom_intensity;%d]
            label[1,2;Strength Factor]
            scrollbaroptions[max=10000]
            scrollbar[1,2.25;6,0.5;horizontal;bloom_strength_factor;%d]
            label[1,3;Radius]
            scrollbaroptions[max=8000]
            scrollbar[1,3.25;6,0.5;horizontal;bloom_radius;%d]
        ]], bloom.intensity * 1000, bloom.strength_factor * 1000, bloom.radius * 1000))
    end
})

core.register_on_player_receive_fields(function(player, formname, fields)
    if formname ~= "ok_bloomer:config" then
        return
    end

    local lighting = player:get_lighting()

    local intensity = parse_value(fields.bloom_intensity) or lighting.intensity
    local strength_factor = parse_value(fields.bloom_strength_factor) or lighting.strength_factor
    local radius = parse_value(fields.bloom_radius) or lighting.strength_factor

    player:set_lighting({
        bloom = {
            intensity = intensity,
            strength_factor = strength_factor,
            radius = radius,
        }
    })
end)
