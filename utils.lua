local Utils = {}

function Utils.ShowNotification(text)
    local player = Game.GetPlayer()
    if not player then 
        print("[NCPDFR] " .. text)
        return 
    end
    
    -- Try SetWarningMessage
    if player.SetWarningMessage then
        player:SetWarningMessage(text)
        print("[NCPDFR] Sent warning message: " .. text)
        return
    end
    
    -- Fallback to console
    print("[NCPDFR] " .. text)
end

return Utils