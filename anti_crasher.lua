-- anti crasher ( anti santet )
--
-- This script will block items like RPGs, camera flash effects, and bombs/grenades.
-- The primary purpose is to block the detonator weapon, which causes crashes in GTA SA-MP Mobile.
-- Consequently, anyone using the detonator is likely using a crash exploit intended to force-close your game;
-- weapons other than the detonator will not be affected.

local samp = require "samp.events"
local camModes = {7, 8, 34, 45, 46, 51, 65}
local warning = 0

function main()
    while true do
        wait(0)
        if warning >= 1 then
            wait(10000)
            warning = 0
        end
    end
end
function samp.onAimSync(playerId, data)
    for k, v in pairs(camModes) do
        if data.camMode == v then
            if not isCurrentCharWeapon(select(2, sampGetCharHandleBySampPlayerId(playerId)), 34) then
                if warning <= 1 then
                    sampAddChatMessage("player "..sampGetPlayerNickname(playerId).."["..playerId.."] use onfoot crasher", 0xFFFF0000)
                    warning = warning + 1
                end
                data.camMode = 4
                return {playerId, data} 
            end
        end
    end
end
