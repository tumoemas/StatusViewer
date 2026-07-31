require "ISUI/ISPanel"

--------------------------------------------------
-- Status Viewer UI
--------------------------------------------------

StatusViewerUI = ISPanel:derive("StatusViewerUI")

--------------------------------------------------
-- Constructor
--------------------------------------------------

function StatusViewerUI:new(x, y, w, h)

    local o = ISPanel:new(x, y, w, h)

    setmetatable(o, self)
    self.__index = self

    o.backgroundColor = {
        r = 0,
        g = 0,
        b = 0,
        a = StatusViewerConfig.Window.BackgroundAlpha
    }

    o.borderColor = {
        r = StatusViewerConfig.Window.Border.R,
        g = StatusViewerConfig.Window.Border.G,
        b = StatusViewerConfig.Window.Border.B,
        a = StatusViewerConfig.Window.Border.A
    }

    o.isDragging = false
    o.dragX = 0
    o.dragY = 0

    o.titleHeight = StatusViewerConfig.Layout.TitleHeight

    return o

end

--------------------------------------------------
-- Mouse
--------------------------------------------------

function StatusViewerUI:onMouseDown(x, y)

    if y <= self.titleHeight then

        self.isDragging = true
        self.dragX = x
        self.dragY = y

        self:bringToTop()

    end

end

function StatusViewerUI:onMouseMove(dx, dy)

    if self.isDragging then

        self:setX(self:getX() + dx)
        self:setY(self:getY() + dy)

    end

end

function StatusViewerUI:onMouseUp()

    self.isDragging = false

end

--------------------------------------------------
-- Draw Helper
--------------------------------------------------

local function drawStat(panel, name, value, y)

    panel:drawText(
        string.format("%-10s : %3.0f%%", name, value * 100),
        StatusViewerConfig.Layout.MarginLeft,
        y,
        1,
        1,
        1,
        1,
        UIFont.Small
    )

end

--------------------------------------------------
-- Draw
--------------------------------------------------

function StatusViewerUI:prerender()

    ISPanel.prerender(self)

    self:drawTextCentre(
        "STATUS VIEWER",
        self:getWidth() / 2,
        8,
        1,
        1,
        1,
        1,
        UIFont.Medium
    )

    local stats = {
        {"Thirst",    StatusViewerStats.getThirst()},
        {"Hunger",    StatusViewerStats.getHunger()},
        {"Fatigue",   StatusViewerStats.getFatigue()},
        {"Endurance", StatusViewerStats.getEndurance()},
        {"Panic",     StatusViewerStats.getPanic()},
        {"Sickness",  StatusViewerStats.getSickness()},
    }

    local layout = StatusViewerConfig.Layout

    self:setHeight(
        layout.HeaderY +
        (#stats * layout.LineHeight) +
        layout.FooterHeight +
        layout.Padding
    )

    local y = layout.HeaderY

    for _, stat in ipairs(stats) do

        drawStat(self, stat[1], stat[2], y)

        y = y + layout.LineHeight

    end

    self:drawText(
        "Version " .. StatusViewerConfig.Version,
        layout.MarginLeft,
        y + 8,
        0.7,
        0.7,
        0.7,
        1,
        UIFont.Small
    )

end