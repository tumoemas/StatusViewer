--------------------------------------------------
-- Require
--------------------------------------------------

require "StatusViewerConfig"
require "StatusViewerStats"
require "StatusViewerUI"

--------------------------------------------------
-- Status Viewer
--------------------------------------------------

StatusViewer = {}

--------------------------------------------------
-- Configurable Keybind
--------------------------------------------------

local statusViewerOptions = PZAPI.ModOptions:create(
    "StatusViewer",
    "Status Viewer"
)

local statusViewerKey = statusViewerOptions:addKeyBind(
    "ToggleStatusViewer",
    "Status Viewer",
    Keyboard.KEY_F7,
    "Toggle Status Viewer"
)

local panel = nil

--------------------------------------------------
-- Create Panel
--------------------------------------------------

local function createPanel()

    panel = StatusViewerUI:new(
        StatusViewerConfig.Window.DefaultX,
        StatusViewerConfig.Window.DefaultY,
        StatusViewerConfig.Window.Width,
        StatusViewerConfig.Window.Height
    )

    panel:initialise()
    panel:addToUIManager()

end

--------------------------------------------------
-- Remove Panel
--------------------------------------------------

local function destroyPanel()

    if panel then
        panel:removeFromUIManager()
        panel = nil
    end

end

--------------------------------------------------
-- Theme Cycle
--------------------------------------------------

local themeCycle = {
    "Default",
    "Green",
    "Red"
}

local themeIndex = 1

--------------------------------------------------
-- Toggle + Theme Cycle
--------------------------------------------------

function StatusViewer.toggle()

    -- If panel is visible, hide it
    if panel then

        destroyPanel()

        return

    end

    -- Apply current theme
    StatusViewerConfig.Theme = themeCycle[themeIndex]

    -- Show panel
    createPanel()

    -- Move to next theme for the next opening
    themeIndex = themeIndex + 1

    if themeIndex > #themeCycle then
        themeIndex = 1
    end

end

--------------------------------------------------
-- Key Event
--------------------------------------------------

local function onKeyPressed(key)

    if key == statusViewerKey:getValue() then
        StatusViewer.toggle()
    end

end

Events.OnKeyPressed.Add(onKeyPressed)