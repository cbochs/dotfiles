require("actions")

local shifted_keys = {
    ["!"] = "shift+1",
    ['"'] = "shift+'",
    ["#"] = "shift+3",
    ["$"] = "shift+4",
    ["%"] = "shift+5",
    ["&"] = "shift+7",
    ["("] = "shift+9",
    [")"] = "shift+0",
    ["*"] = "shift+8",
    ["+"] = "shift+=",
    [":"] = "shift+;",
    ["<"] = "shift+,",
    [">"] = "shift+.",
    ["?"] = "shift+/",
    ["@"] = "shift+2",
    ["^"] = "shift+6",
    ["_"] = "shift+-",
    ["{"] = "shift+[",
    ["|"] = "shift+\\",
    ["}"] = "shift+]",
    ["~"] = "shift+`",
}

local bind = rex.bind

local function bind_tmux(lhs, action, opts)
    lhs = shifted_keys[lhs]
        or (lhs:match("^[A-Z]$") and "shift+" .. lhs:lower())
        or lhs
    rex.bind("ctrl+b>" .. lhs, action, opts)
    rex.bind("ctrl+b>ctrl+" .. lhs, action, opts)
end

-- Pane navigation
bind_tmux("h", "pane.focus", { direction = "left" })
bind_tmux("j", "pane.focus", { direction = "down" })
bind_tmux("k", "pane.focus", { direction = "up" })
bind_tmux("l", "pane.focus", { direction = "right" })
bind("ctrl+b>ctrl+b", "toggle_last_focused_pane")

-- Pane splits
bind_tmux("-", "pane.split", { direction = "down" })
bind_tmux("\\", "pane.split", { direction = "right" })

-- Pane zoom
bind_tmux("z", "pane.zoom")

-- Pane copy mode
bind_tmux("[", "pane.copy_mode.enter")
bind("ctrl+c", "pane.copy_mode.exit")

-- Tab switching
bind_tmux("c", "client.tab.new")
bind_tmux("p", "client.tab.previous")
bind_tmux("n", "client.tab.next")
bind_tmux("s", "session.switch")

-- Rename tab and session
bind_tmux(",", "client.tab.rename")
bind_tmux("$", "session.rename")

-- Reload configuration
bind_tmux("r", "client.config.reload")
