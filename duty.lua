local Utils = require("utils")
local Config = require("config")

local Duty = {}

-- Duty state tracking
Duty.isOnDuty = false
Duty.lastNotification = 0
Duty.lastInputCheck = 0
Duty.hasShownNotification = false

-- List of police vehicles to spawn when on duty
Duty.policeVehicles = {
    "Vehicle.v_standard3_chevalier_emperor_police",
    "Vehicle.v_standard2_archer_hella_police", 
    "Vehicle.v_standard2_villefort_cortes_police",
    "Vehicle.v_standard3_militech_hellhound_police",
    "Vehicle.v_sportbike3_brennan_apollo_police",
    "Vehicle.v_standard25_thorton_merrimac_police",
}

function Duty.ToggleDutyStatus()
    Duty.isOnDuty = not Duty.isOnDuty
    
    if Duty.isOnDuty then
        Utils.ShowNotification(Config.DutyOnMessage)
        Duty.AddPoliceVehicles()
        print("[NCPDFR] Player is now ON DUTY")
    else
        Utils.ShowNotification(Config.DutyOffMessage)
        print("[NCPDFR] Player is now OFF DUTY")
    end
end

function Duty.AddPoliceVehicles()
    vs = Game.GetVehicleSystem()
    if not vs then 
        print("[NCPDFR] Could not get vehicle system")
        return 
    end
    
    print("[NCPDFR] Setting up vehicle system...")
    
    for _, vehicleID in ipairs(Duty.policeVehicles) do
        print("[NCPDFR] Adding: " .. vehicleID)
        vs:EnablePlayerVehicle(vehicleID, true, false)
    end
    
    print("[NCPDFR] Police vehicles enabled!")
    Utils.ShowNotification("Police fleet added to garage!")
end

function Duty.CheckDutyInteraction()
    local player = Game.GetPlayer()
    if not player then 
        return 
    end

    local playerPos = player:GetWorldPosition()
    
    local stationX = Config.OnDutyCoords.x
    local stationY = Config.OnDutyCoords.y
    local stationZ = Config.OnDutyCoords.z
    local maxDistance = Config.OnDutyRadius
    
    local distance = math.sqrt(
        (playerPos.x - stationX)^2 + 
        (playerPos.y - stationY)^2 + 
        (playerPos.z - stationZ)^2
    )
    
    if distance > maxDistance then
        Duty.hasShownNotification = false
        return
    end
    
    if Duty.hasShownNotification then
        return
    end
    
    Duty.hasShownNotification = true
    
    if Duty.isOnDuty then
        Utils.ShowNotification("Press F to go OFF DUTY")
    else
        Utils.ShowNotification("Press F to go ON DUTY")
    end
end

return Duty