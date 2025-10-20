----------------------------------------
-- Diamond Butcher Job | Server Script
----------------------------------------

-- 🥩 Generic Processing
RegisterNetEvent('diamond_butcherjob:processGeneric', function(requiredItem, rewardItem)
    local src = source
    local removed = Config.RemoveItem(src, requiredItem, 1)
    if not removed then
        TriggerClientEvent('diamond_butcherjob:notify', src, 'error', _L('no_raw_meat'))
        return
    end

    -- 🔢 Server-enforced yields
    local minY, maxY = 1, 1
    local byRequired = Config.ProcessingYields and Config.ProcessingYields[requiredItem]
    if byRequired and byRequired[rewardItem] then
        minY = byRequired[rewardItem].min or 1
        maxY = byRequired[rewardItem].max or minY
    end
    local yield = math.random(minY, maxY)

    local added = Config.AddItem(src, rewardItem, yield)
    if not added then
        TriggerClientEvent('diamond_butcherjob:notify', src, 'error', _L('inventory_full'))
        return
    end

    TriggerClientEvent('diamond_butcherjob:notify', src, 'success',
        _L('processing_done', yield, rewardItem:gsub("_", " ")))
end)

----------------------------------------
-- 💰 Sell All Processed Goods
----------------------------------------
RegisterNetEvent('diamond_butcherjob:sellGoods', function()
    local src = source
    local inv = exports.ox_inventory
    local totalEarnings = 0

    for item, price in pairs(Config.SellPoint.prices) do
        local count = inv:Search(src, 'count', item)
        if count and count > 0 then
            if inv:RemoveItem(src, item, count) then
                totalEarnings += count * price
            end
        end
    end

    if totalEarnings > 0 then
        if Config.Framework == 'esx' then
            local xPlayer = Config.ESX.GetPlayerFromId(src)
            if xPlayer then xPlayer.addMoney(totalEarnings) end
        elseif Config.Framework == 'qbcore' then
            local Player = Config.QBCore.Functions.GetPlayer(src)
            if Player then Player.Functions.AddMoney('cash', totalEarnings) end
        else
            inv:AddItem(src, 'money', totalEarnings)
        end

        TriggerClientEvent('diamond_butcherjob:notify', src, 'success',
            _L('sold_all', totalEarnings))
    else
        TriggerClientEvent('diamond_butcherjob:notify', src, 'error',
            _L('nothing_to_sell'))
    end
end)


----------------------------------------
-- 💵 Sell a Specific Item + Quantity
----------------------------------------
RegisterNetEvent('diamond_butcherjob:sellSpecific', function(item, qty)
    local src = source
    local inv = exports.ox_inventory
    local prices = Config.SellPoint and Config.SellPoint.prices or {}
    local price = prices[item]

    if not price then
        TriggerClientEvent('diamond_butcherjob:notify', src, 'error',
            _L('not_sellable'))
        return
    end

    local have = inv:Search(src, 'count', item) or 0
    if have < 1 then
        TriggerClientEvent('diamond_butcherjob:notify', src, 'error',
            _L('no_items'))
        return
    end

    local toSell = math.min(tonumber(qty) or 0, have)
    if toSell < 1 then
        TriggerClientEvent('diamond_butcherjob:notify', src, 'error',
            _L('invalid_quantity'))
        return
    end

    local removed = inv:RemoveItem(src, item, toSell)
    if not removed then
        TriggerClientEvent('diamond_butcherjob:notify', src, 'error',
            _L('inventory_full'))
        return
    end

    local earnings = toSell * price

    if Config.Framework == 'esx' and Config.ESX then
        local xPlayer = Config.ESX.GetPlayerFromId(src)
        if xPlayer then xPlayer.addMoney(earnings) end
    elseif Config.Framework == 'qbcore' and Config.QBCore then
        local Player = Config.QBCore.Functions.GetPlayer(src)
        if Player then Player.Functions.AddMoney('cash', earnings) end
    else
        inv:AddItem(src, 'money', earnings)
    end

    TriggerClientEvent('diamond_butcherjob:notify', src, 'success',
        _L('sold_items', toSell, item:gsub('_', ' '), earnings))
end)


----------------------------------------
-- 🧹 Admin Prop Fix Command (optional)
----------------------------------------
RegisterCommand('propfix', function(source, args)
    local target = tonumber(args[1]) or source
    TriggerClientEvent('diamond_butcherjob:propFix', target)
end, true)

RegisterNetEvent('diamond_butcherjob:propFix', function()
    local ped = PlayerPedId()
    local attachedEnt = GetEntityAttachedTo(ped)

    if attachedEnt and attachedEnt ~= 0 then
        DetachEntity(attachedEnt, true, true)
        DeleteEntity(attachedEnt)
        ClearPedTasksImmediately(ped)
        exports['core_notify']:ShowSuccess(_L('propfix_done'), true, 2500)
    end
end)
