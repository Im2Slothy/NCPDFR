local Utils = require("utils")
local Duty = require("duty")

registerForEvent("onInit", function()
    print("[NCPDFR] Mod loaded!")
end)

-- Register hotkey for duty toggle
registerHotkey("ToggleDuty", "Toggle Police Duty", function()
    -- Only allow toggle when near station
    local player = Game.GetPlayer()
    if not player then return end
    
    local playerPos = player:GetWorldPosition()
    local Config = require("config")
    
    local distance = math.sqrt(
        (playerPos.x - Config.OnDutyCoords.x)^2 + 
        (playerPos.y - Config.OnDutyCoords.y)^2 + 
        (playerPos.z - Config.OnDutyCoords.z)^2
    )
    
    if distance <= Config.OnDutyRadius then
        Duty.ToggleDutyStatus()
    else
        Utils.ShowNotification("You must be at the police station to change duty status")
    end
end)

-- Main update loop
local timer = 0
registerForEvent("onUpdate", function(deltaTime)
    timer = timer + deltaTime
    if timer >= 1.0 then
        timer = 0
        Duty.CheckDutyInteraction()
    end
end)