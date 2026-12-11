-- Дополнительные бинды для Caelestia
hl.bind("SUPER + O", hl.dsp.exec_cmd("obs"), { description = "[Applications] OBS Studio", })

hl.bind("SUPER + D", function()
    local active = hl.get_active_special_workspace()
    local on_correct = active and active.name == "special:communication"

    if not on_correct then
        hl.dispatch(hl.dsp.focus({ workspace = "special:communication" }))
    end
    if on_correct then
        hl.dispatch(hl.dsp.workspace.toggle_special("communication"))
    end

    hl.dispatch(hl.dsp.exec_cmd("pgrep -x vesktop >/dev/null || vesktop"))
end, {
    description = "[Applications] Communication workspace",
})

hl.device({
    name    = "pnp0c50:0b-36b6:c001-touchpad",
    enabled = false,
})

hl.device({
    name    = "pnp0c50:0b-36b6:c001-mouse",
    enabled = false,
})
