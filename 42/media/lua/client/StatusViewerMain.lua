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
-- Position Saving
--------------------------------------------------

local function getSavedPosition()

    local player = getPlayer()

    if not player then
        return nil, nil
    end

    local modData = player:getModData()

    return modData.StatusViewerX, modData.StatusViewerY

end

local function savePanelPosition()

    if not panel then
        return
    end

    local player = getPlayer()

    if not player then
        return
    end

    local modData = player:getModData()

    modData.StatusViewerX = panel:getX()
    modData.StatusViewerY = panel:getY()

end

--------------------------------------------------
-- Create Panel
--------------------------------------------------

local function createPanel()

    local savedX, savedY = getSavedPosition()

    local x = savedX or StatusViewerConfig.Window.DefaultX
    local y = savedY or StatusViewerConfig.Window.DefaultY

    panel = StatusViewerUI:new(
        x,
        y,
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

        savePanelPosition()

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