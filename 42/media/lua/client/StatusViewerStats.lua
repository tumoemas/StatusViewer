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

    if not stats then
        return 0
    end

    return stats:get(CharacterStat.THIRST)

end

function StatusViewerStats.getHunger()

    local stats = getStats()

    if not stats then
        return 0
    end

    return stats:get(CharacterStat.HUNGER)

end

function StatusViewerStats.getFatigue()

    local stats = getStats()

    if not stats then
        return 0
    end

    return stats:get(CharacterStat.FATIGUE)

end

function StatusViewerStats.getEndurance()

    local stats = getStats()

    if not stats then
        return 0
    end

    return stats:get(CharacterStat.ENDURANCE)

end

function StatusViewerStats.getPanic()

    local stats = getStats()

    if not stats then
        return 0
    end

    return stats:get(CharacterStat.PANIC) / 100

end

function StatusViewerStats.getPain()

    local body = getBodyDamage()

    if not body then
        return 0
    end

    return body:getOverallBodyPain() / 100

end

function StatusViewerStats.getSickness()

    local stats = getStats()

    if not stats then
        return 0
    end

    return stats:get(CharacterStat.SICKNESS) / 100

end