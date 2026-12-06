-- Monster Hunter Wilds lightweight HUD and vignette toggle
local hide_vignette = true

re.on_draw_ui(function()
    if imgui.tree_node("MH Wilds Display Tweaks") then
        local changed, val = imgui.checkbox("Disable Vignette Pass", hide_vignette)
        if changed then hide_vignette = val end
        imgui.tree_pop()
    end
end)
