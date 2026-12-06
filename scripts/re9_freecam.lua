-- REFramework Lua helper for RE9 / Pragmata freecam and FOV controls
local freecam_enabled = false
local move_speed = 1.25

re.on_draw_ui(function()
    if imgui.tree_node("RE9 Freecam Helper") then
        local changed, val = imgui.checkbox("Enable Freecam", freecam_enabled)
        if changed then freecam_enabled = val end
        local s_changed, s_val = imgui.slider_float("Camera Speed", move_speed, 0.1, 5.0)
        if s_changed then move_speed = s_val end
        imgui.tree_pop()
    end
end)
