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
-- Toggle
--------------------------------------------------

function StatusViewer.toggle()

    if panel then
        destroyPanel()
    else
        createPanel()
    end

end

--------------------------------------------------
-- Key Event
--------------------------------------------------

local function onKeyPressed(key)

    if key == Keyboard.KEY_F7 then
        StatusViewer.toggle()
    end

end

Events.OnKeyPressed.Add(onKeyPressed)