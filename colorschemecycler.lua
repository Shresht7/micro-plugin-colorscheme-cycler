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

--- Cycle the colorscheme by delta
---@param delta integer
local function cycle(delta)
    delta = delta or 1

    -- Get available schemes
    local schemes = getColorSchemes()
    if #schemes == 0 then
        micro.InfoBar():Error("colorscheme-cycler: no colorscheme found")
        return
    end

    -- Find current index
    local current = config.GetGlobalOption("colorscheme")
    local idx = nil
    for i, name in ipairs(schemes) do
        if name == current then
            idx = i
            break
        end
    end

    -- Determine the next index based on delta
    local nextIdx
    if idx == nil then
        -- If the active scheme isn't in the list, start at the first or last entry
        nextIdx = (delta > 0) and 1 or #schemes
    else
        nextIdx = ((idx - 1 + delta) % #schemes) + 1
    end

    -- Set the new scheme
    local target = schemes[nextIdx]
    local err = config.SetGlobalOption("colorscheme", target)
    if err ~= nil then
        micro.InfoBar():Error("colorscheme-cycler: " .. tostring(err))
        return
    end

    micro.InfoBar():Message(string.format("ColorScheme: %s (%d/%d)", target, nextIdx, #schemes))
end


-- ========
-- COMMANDS
-- ========

---@param bp BufPane
local function cycleNext(bp)
    cycle(1)
end

---@param bp BufPane
local function cyclePrev(bp)
    cycle(-1)
end

-- ====
-- INIT
-- ====

function preinit()
    -- Register Global Configuration Option
    config.RegisterGlobalOption("colorscheme-cycler", "schemes", "*")
end

--- Plugin Initialization. Called after buffers are ready
function init()
    -- Register Commands
    config.MakeCommand("colorscheme-cycle-next", cycleNext, config.NoComplete)
    config.MakeCommand("colorscheme-cycle-prev", cyclePrev, config.NoComplete)

    -- Default Keybindings (overwrite = false preserves any existing user bindings)
    config.TryBindKey("Alt-=", "command:colorscheme-cycle-next", false)
    config.TryBindKey("Alt--", "command:colorscheme-cycle-prev", false)

    -- Register Help
    config.AddRuntimeFile("colorscheme-cycler", config.RTHelp, "help/colorscheme-cycler.md")
end
