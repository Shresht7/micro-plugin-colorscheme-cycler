VERSION = "0.1.0"

-- Library
local micro = import("micro")
local config = import("micro/config")

-- =======
-- HELPERS
-- =======

---@param s string
local function trim(s)
    return s:match("^%s*(.-)%s*$")
end

-- =============
-- COLOR SCHEMES
-- =============

--- Returns the list of Color Schemes to cycle through
---@return string[]
local function getColorSchemes()
    local schemes = {}
    local seen = {}

    local function addUnique(name)
        name = trim(name)
        if name ~= "" and not seen[name] then
            seen[name] = true
            table.insert(schemes, name)
        end
    end

    local option = config.GetGlobalOption("colorscheme-cycler.schemes")
    local setting = option ~= nil and trim(tostring(option)) or "*"
    if setting == "" or setting == "*" then
        -- ListRuntimeFiles returns a Go []string of all loaded colorscheme names
        local colorSchemeFiles = config.ListRuntimeFiles(config.RTColorscheme)
        for i = 1, #colorSchemeFiles do
            addUnique(colorSchemeFiles[i])
        end
        table.sort(schemes)
    else
        -- Preserve the user's configured order
        for item in setting:gmatch("[^,]+") do
            addUnique(item)
        end
    end

    return schemes
end

-- ========
-- COMMANDS
-- ========

--- Command to say hello
--- @param bp BufPane The current buffer pane
local function helloCommand(bp)
    micro.InfoBar():Message("Hello from Plugin")
end

-- ====
-- INIT
-- ====

--- Plugin Initialization. Called after buffers are ready
function init()
    config.MakeCommand("hello", helloCommand, config.NoComplete)
    config.TryBindKey("Ctrl-r", "lua:hello.helloCommand", true)
end
