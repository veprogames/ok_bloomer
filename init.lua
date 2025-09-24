local S, PS = core.get_translator("ok_bloomer")

core.register_chatcommand("config_bloom", {
    params = {},
    description = S("Open the Bloom Configuration Menu"),
    func = function(name, params)
        core.chat_send_all(name)
        local player = core.get_player_by_name(name)
        if player == nil then
            return
        end
        local bloom = player:get_lighting().bloom
        core.show_formspec(name, "ok_bloomer:config", string.format([[
            formspec_version[10]
            size[10,7]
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

    local bloom_intensity = fields.bloom_intensity
    if bloom_intensity ~= nil then
        bloom_intensity = tonumber(string.sub(bloom_intensity, 5))
        bloom_intensity = bloom_intensity / 1000
        player:set_lighting({
            bloom = {
                intensity = bloom_intensity
            }
        })
    end

    local bloom_strength_factor = fields.bloom_strength_factor
    if bloom_strength_factor ~= nil then
        bloom_strength_factor = tonumber(string.sub(bloom_strength_factor, 5))
        bloom_strength_factor = bloom_strength_factor / 1000
        player:set_lighting({
            bloom = {
                strength_factor = bloom_strength_factor
            }
        })
    end

    local bloom_radius = fields.bloom_radius
    if bloom_radius ~= nil then
        bloom_radius = tonumber(string.sub(bloom_radius, 5))
        bloom_radius = bloom_radius / 1000
        player:set_lighting({
            bloom = {
                radius = bloom_radius
            }
        })
    end
end)
