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

local function bind(lhs, action, opts)
    lhs = shifted_keys[lhs]
        or (lhs:match("^[A-Z]$") and "shift+" .. lhs:lower())
        or lhs
    rex.bind("ctrl+b>" .. lhs, action, opts)
end

local function bind2(lhs, action, opts)
    bind(lhs, action, opts)
    bind("ctrl+" .. lhs, action, opts)
end

-- Pane navigation
bind2("h", "pane.focus", { direction = "left" })
bind2("j", "pane.focus", { direction = "down" })
bind2("k", "pane.focus", { direction = "up" })
bind2("l", "pane.focus", { direction = "right" })
bind("ctrl+b", "toggle_last_focused_pane")

-- Pane splits
bind2("-", "pane.split", { direction = "down" })
bind2("\\", "pane.split", { direction = "right" })

-- Pane zoom
bind2("z", "pane.zoom")

-- Pane copy mode
bind2("[", "pane.copy_mode.enter")

-- Tab switching
bind2("c", "client.tab.new")
bind2("p", "client.tab.previous")
bind2("n", "client.tab.next")
bind2("s", "session.switch")

-- Rename tab and session
bind(",", "client.tab.rename")
bind("$", "session.rename")

-- Reload configuration
bind2("r", "client.config.reload")
