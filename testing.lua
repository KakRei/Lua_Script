-- Config
local TargetItem = { id = 3722, name = "Ghost-in-a-jar", threshold = 200 }
local SaveWorld = "ORKAYGIJJ:REI123"
local EctoWorld = {""}

function dropItem(itemID, amount)
    local success, err = pcall(function()
        SendPacket(2, "action|drop\n|itemID|" .. itemID)
        Sleep(800)
        SendPacket(2, "action|dialog_return\ndialog_name|drop_item\nitemID|" .. itemID .. "|\ncount|" .. amount)
    end)
    if not success then
        LogToConsole("Drop error: " .. err)
    end
    Sleep(1500)
end

function checkItemAmount(id)
    for _, item in pairs(GetInventory()) do
        if item.id == id then
            return item.amount
        end
    end
    return 0
end

function warp(worldname)
    SendPacket(3, "action|join_request\nname|"..worldname.."\ninvitedWorld|0")
    Sleep(5000)
end

function warpDoor(world, doorID)
    local pkt = "action|join_request\n"..
                "name|" .. world .. "\n" ..
                "doorid|" .. doorID .. "\n" ..
                "invitedWorld|0"
    SendPacket(3, pkt)
    Sleep(5000)
end

-- Optional: hide in-game drop dialogs
AddHook(function(var)
    if var.v1 == "OnDialogRequest" then
        return true
    end
    return false
end, "OnVariant")

-- Main loop
while true do
    Sleep(1000)
    local amount = checkItemAmount(TargetItem.id)
    if amount == TargetItem.threshold then
        warpDoor(SaveWorld, "REI123")
        growtopia.notify("Dropping "..TargetItem.name)
        dropItem(TargetItem.id, amount)
    elseif amount < TargetItem.threshold then
        LogToConsole("Not enough GIJ or No GIJ")
    end
end