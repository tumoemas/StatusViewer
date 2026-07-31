--------------------------------------------------
-- Status Viewer Stats
--------------------------------------------------

StatusViewerStats = {}

--------------------------------------------------
-- Local Helpers
--------------------------------------------------

local function getStats()

    local player = getPlayer()

    if not player then
        return nil
    end

    return player:getStats()

end

local function getBodyDamage()

    local player = getPlayer()

    if not player then
        return nil
    end

    return player:getBodyDamage()

end

--------------------------------------------------
-- Stats
--------------------------------------------------

function StatusViewerStats.getThirst()

    local stats = getStats()
    return stats and stats:getThirst() or 0

end

function StatusViewerStats.getHunger()

    local stats = getStats()
    return stats and stats:getHunger() or 0

end

function StatusViewerStats.getFatigue()

    local stats = getStats()
    return stats and stats:getFatigue() or 0

end

function StatusViewerStats.getEndurance()

    local stats = getStats()
    return stats and stats:getEndurance() or 0

end

function StatusViewerStats.getPanic()

    local stats = getStats()
    return stats and stats:getPanic() or 0

end

function StatusViewerStats.getPain()

    local body = getBodyDamage()
    return body and body:getOverallBodyPain() or 0

end

function StatusViewerStats.getSickness()

    local stats = getStats()
    return stats and stats:getSickness() or 0

end