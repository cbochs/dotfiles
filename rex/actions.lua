local toggle_state = {}

local function toggle_last_focused_pane(ctx)
    local current_block_id = ctx.block_id
    local pane_pair = toggle_state.pane_pair

    if pane_pair and current_block_id == toggle_state.expected_block_id then
        local direction = toggle_state.next_direction
        rex.client.queue("client.navigate." .. direction)

        if direction == "back" then
            toggle_state.expected_block_id = pane_pair.to
            toggle_state.next_direction = "forward"
        else
            toggle_state.expected_block_id = pane_pair.from
            toggle_state.next_direction = "back"
        end
        return
    end

    if
        toggle_state.pending_block_id
        and current_block_id ~= toggle_state.pending_block_id
    then
        local from_block_id = toggle_state.pending_block_id
        toggle_state.pane_pair = { from = from_block_id, to = current_block_id }
        toggle_state.pending_block_id = nil
        toggle_state.expected_block_id = from_block_id
        toggle_state.next_direction = "back"
        rex.client.queue("client.navigate.forward")
        return
    end

    toggle_state.pane_pair = nil
    toggle_state.pending_block_id = current_block_id
    toggle_state.expected_block_id = nil
    toggle_state.next_direction = "back"
    rex.client.queue("client.navigate.back")
end

-- Back discovers the pane pair; later presses alternate until focus changes elsewhere.
rex.action({
    name = "toggle_last_focused_pane",
    title = "Toggle Last Focused Pane",
    description = "Switch between the two most recently focused panes.",
    category = "Navigation",
    run = toggle_last_focused_pane,
})
