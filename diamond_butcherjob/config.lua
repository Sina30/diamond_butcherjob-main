Config = Config or {}
Config.NotificationSystem = 'ox_lib' -- Options: 'core_notify', 'ox_lib', 'mythic_notify' , 'esx', 'print'

--------------------------------------------------------------------------------
-- ⚙️ FRAMEWORK DETECTION SYSTEM - KEEP OUT IF YOU DON'T KNOW WHAT YOU'RE DOING
--------------------------------------------------------------------------------

-- Set to 'auto' to detect, or manually: 'esx', 'qbcore', 'standalone'
Config.Framework = 'auto'

-- Cached objects (populated on startup)
Config.ESX = nil
Config.QBCore = nil

-- Framework detection thread
CreateThread(function()
    if Config.Framework == 'auto' then
        if GetResourceState('es_extended') == 'started' then
            Config.Framework = 'esx'
            Config.ESX = exports['es_extended']:getSharedObject()
            print('[Diamond Butcher Job] Framework detected: ESX')
        elseif GetResourceState('qb-core') == 'started' then
            Config.Framework = 'qbcore'
            Config.QBCore = exports['qb-core']:GetCoreObject()
            print('[Diamond Butcher Job] Framework detected: QB-Core')
        else
            Config.Framework = 'standalone'
            print('[Diamond Butcher Job] Running in Standalone mode (ox_inventory only)')
        end
    elseif Config.Framework == 'esx' then
        Config.ESX = exports['es_extended']:getSharedObject()
    elseif Config.Framework == 'qbcore' then
        Config.QBCore = exports['qb-core']:GetCoreObject()
    end
end)

--------------------------------------------------------------------------------
-- 🧰 UNIVERSAL PLAYER GETTER - KEEP OUT IF YOU DON'T KNOW WHAT YOU'RE DOING
--------------------------------------------------------------------------------
Config.GetPlayer = function(src)
    if Config.Framework == 'esx' and Config.ESX then
        return Config.ESX.GetPlayerFromId(src)
    elseif Config.Framework == 'qbcore' and Config.QBCore then
        return Config.QBCore.Functions.GetPlayer(src)
    else
        return nil -- standalone or ox_inventory only
    end
end

--------------------------------------------------------------------------------
-- 💰 UNIVERSAL ADD/REMOVE ITEM WRAPPER - KEEP OUT IF YOU DON'T KNOW WHAT YOU'RE DOING
--------------------------------------------------------------------------------
Config.AddItem = function(src, item, count)
    local added = false
    if Config.Framework == 'esx' and Config.ESX then
        local xPlayer = Config.ESX.GetPlayerFromId(src)
        if xPlayer then xPlayer.addInventoryItem(item, count) added = true end
    elseif Config.Framework == 'qbcore' and Config.QBCore then
        local Player = Config.QBCore.Functions.GetPlayer(src)
        if Player then Player.Functions.AddItem(item, count) added = true end
    else
        added = exports.ox_inventory:AddItem(src, item, count)
    end
    return added
end

Config.RemoveItem = function(src, item, count)
    local removed = false
    if Config.Framework == 'esx' and Config.ESX then
        local xPlayer = Config.ESX.GetPlayerFromId(src)
        if xPlayer and xPlayer.getInventoryItem(item).count >= count then
            xPlayer.removeInventoryItem(item, count)
            removed = true
        end
    elseif Config.Framework == 'qbcore' and Config.QBCore then
        local Player = Config.QBCore.Functions.GetPlayer(src)
        if Player then Player.Functions.RemoveItem(item, count) removed = true end
    else
        removed = exports.ox_inventory:RemoveItem(src, item, count)
    end
    return removed
end


----------------------------------------
-- 🥩 Conveyor Belt (Raw Meat Processing)
----------------------------------------
Config.Conveyor = {
    label = 'Process Meat',
    icon = 'fa-solid fa-cut',
    coords = vec3(998.27, -2142.66, 29.53),
    model = `p_beefsplitter_s`,
    prop = `v_ind_coo_half`,
    requiredItem = 'raw_meat',
    rewardItem = 'processed_meat',
    searchRadius = 25.0,
    offsetRight = 0.00,
    offsetUp = -0.05,
    travelDistance = 2.50,
    travelTimeMs = 9000,
    reverse = true,
    radius = 3.5
}

----------------------------------------
-- ⚙️ Grinder (Processed Meat to Ground)
----------------------------------------
Config.Grinder = {
    label = 'Grind Processed Meat',
    icon = 'fa-solid fa-blender',
    coords = vec3(975.20, -2120.03, 31.38),
    prop = `prop_cs_steak`,
    requiredItem = 'processed_meat',
    rewardItem = 'ground_beef',
    duration = 7000,
    distance = 1.8,
    heightGain = 0.45,
    attachProp = `prop_cs_steak`, -- acid prop to hold
    radius = 3.0
}

----------------------------------------
-- 📦 Packaging Stations (Ground → Packed)
----------------------------------------
Config.PackagingStations = {
    {
        coords = vec3(984.91, -2117.55, 30.76),
        requiredItem = 'ground_beef',
        rewardItem = 'packed_groundbeef',
        label = 'Package Ground Beef',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(984.48, -2121.57, 30.76),
        requiredItem = 'ground_beef',
        rewardItem = 'packed_groundbeef',
        label = 'Package Ground Beef',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(984.29, -2123.88, 30.76),
        requiredItem = 'ground_beef',
        rewardItem = 'packed_groundbeef',
        label = 'Package Ground Beef',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(982.39, -2123.96, 30.76),
        requiredItem = 'ground_beef',
        rewardItem = 'packed_groundbeef',
        label = 'Package Ground Beef',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(982.49, -2121.66, 30.76),
        requiredItem = 'ground_beef',
        rewardItem = 'packed_groundbeef',
        label = 'Package Ground Beef',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(982.83, -2118.14, 30.76),
        requiredItem = 'ground_beef',
        rewardItem = 'packed_groundbeef',
        label = 'Package Ground Beef',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    }
}

----------------------------------------
-- 🐔 Chicken Processing Line
----------------------------------------

-- 🪶 Plucking Stations (raw_chicken → plucked_chicken)
Config.ChickenPlucking = {
    {
        coords = vec3(-92.83, 6240.18, 31.09),
        requiredItem = 'raw_chicken',
        rewardItem = 'plucked_chicken',
        label = 'Pluck Chicken',
        icon = 'fa-solid fa-feather-pointed',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-91.81, 6239.31, 31.09),
        requiredItem = 'raw_chicken',
        rewardItem = 'plucked_chicken',
        label = 'Pluck Chicken',
        icon = 'fa-solid fa-feather-pointed',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-91.01, 6237.55, 31.09),
        requiredItem = 'raw_chicken',
        rewardItem = 'plucked_chicken',
        label = 'Pluck Chicken',
        icon = 'fa-solid fa-feather-pointed',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-90.00, 6235.68, 31.09),
        requiredItem = 'raw_chicken',
        rewardItem = 'plucked_chicken',
        label = 'Pluck Chicken',
        icon = 'fa-solid fa-feather-pointed',
        duration = 6000,
        radius = 1.5
    }
}

----------------------------------------
-- 🔪 Gutting Stations (plucked_chicken → gutted_chicken)
----------------------------------------
Config.ChickenGutting = {
    {
        coords = vec3(-77.95, 6228.39, 31.09),
        requiredItem = 'plucked_chicken',
        rewardItem = 'gutted_chicken',
        label = 'Gut Chicken',
        icon = 'fa-solid fa-drumstick-bite',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-78.59, 6229.28, 31.09),
        requiredItem = 'plucked_chicken',
        rewardItem = 'gutted_chicken',
        label = 'Gut Chicken',
        icon = 'fa-solid fa-drumstick-bite',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-79.05, 6229.94, 31.09),
        requiredItem = 'plucked_chicken',
        rewardItem = 'gutted_chicken',
        label = 'Gut Chicken',
        icon = 'fa-solid fa-drumstick-bite',
        duration = 6000,
        radius = 1.5
    }
}

----------------------------------------
-- 🔪 Chopping Stations (gutted_chicken → chopped_chicken)
----------------------------------------
Config.ChickenChopping = {
    {
        coords = vec3(-95.61, 6207.73, 31.23),
        requiredItem = 'gutted_chicken',
        rewardItem = 'chopped_chicken',
        label = 'Chop Chicken',
        icon = 'fa-solid fa-knife',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-98.95, 6205.64, 31.23),
        requiredItem = 'gutted_chicken',
        rewardItem = 'chopped_chicken',
        label = 'Chop Chicken',
        icon = 'fa-solid fa-knife',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-100.08, 6201.98, 31.13),
        requiredItem = 'gutted_chicken',
        rewardItem = 'chopped_chicken',
        label = 'Chop Chicken',
        icon = 'fa-solid fa-knife',
        duration = 6000,
        radius = 1.5
    }
}

----------------------------------------
-- 📦 Packaging Stations (chopped_chicken → packaged_chicken)
----------------------------------------
Config.ChickenPackaging = {
    {
        coords = vec3(-101.06, 6211.60, 31.03),
        requiredItem = 'chopped_chicken',
        rewardItem = 'packaged_chicken',
        label = 'Package Chicken',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-102.61, 6209.33, 31.03),
        requiredItem = 'chopped_chicken',
        rewardItem = 'packaged_chicken',
        label = 'Package Chicken',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-105.03, 6207.07, 31.03),
        requiredItem = 'chopped_chicken',
        rewardItem = 'packaged_chicken',
        label = 'Package Chicken',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    },
    {
        coords = vec3(-107.07, 6205.12, 31.03),
        requiredItem = 'chopped_chicken',
        rewardItem = 'packaged_chicken',
        label = 'Package Chicken',
        icon = 'fa-solid fa-box',
        duration = 6000,
        radius = 1.5
    }
}

----------------------------------------
-- 🐔 Processing Yields (server-enforced)
-- Format: [requiredItem][rewardItem] = { min = X, max = Y }
----------------------------------------
Config.ProcessingYields = {
  -- Beef line
  raw_meat = {
    processed_meat = { min = 1, max = 3 }   -- 1:1
  },
  processed_meat = {
    ground_beef = { min = 1, max = 3 }      -- 1:1
  },
  ground_beef = {
    packed_groundbeef = { min = 1, max = 3 } -- 1:1
  },

  -- Chicken line
  raw_chicken = {
    plucked_chicken = { min = 1, max = 1 }  -- 1:1 (pluck)
  },
  plucked_chicken = {
    gutted_chicken = { min = 1, max = 1 }   -- 1:1 (gut)
  },
  gutted_chicken = {
    chopped_chicken = { min = 1, max = 1 }  -- 1:1 (chop)
  },
  chopped_chicken = {
    packaged_chicken = { min = 1, max = 3 } -- 1–3 (package) ✅
  }
}


----------------------------------------
-- 👨‍🍳 Sell Point Ped Configuration
----------------------------------------

Config.SellPed = {
    model = 'IG_Ortega',   -- default butcher ped
    coords = vec4(464.215393, -700.839539, 27.510620, 87.874016), -- x, y, z, heading
    scenario = 'WORLD_HUMAN_STAND_IMPATIENT', -- idle animation
    distance = 40.0, -- distance to stream ped
    freeze = true,   -- ped won’t wander off
    invincible = true,
    targetLabel = 'Talk to the Butcher',
    targetIcon = 'fa-solid fa-cash-register'
}

----------------------------------------
-- 🧾 Sell Point (what can be sold + price)
----------------------------------------
Config.SellPoint = {
    -- change these numbers anytime
    prices = {
        processed_meat     = 18,  -- $/each
        packed_groundbeef  = 30,
        packaged_chicken   = 24,
        chopped_chicken    = 16,
    }
}


-- Define how each system shows messages
Config.Notify = function(type, message, duration)
    local dur = duration or 4000

    if Config.NotificationSystem == 'core_notify' then
        if type == 'success' then
            exports['core_notify']:ShowSuccess(message, true, dur)
        elseif type == 'error' then
            exports['core_notify']:ShowError(message, true, dur)
        else
            exports['core_notify']:ShowInfo(message, true, dur)
        end

    elseif Config.NotificationSystem == 'ox_lib' then
        if type == 'success' then
            lib.notify({ title = 'Success', description = message, type = 'success', duration = dur })
        elseif type == 'error' then
            lib.notify({ title = 'Error', description = message, type = 'error', duration = dur })
        else
            lib.notify({ title = 'Info', description = message, type = 'inform', duration = dur })
        end

    elseif Config.NotificationSystem == 'mythic_notify' then
        if type == 'success' then
            exports['mythic_notify']:SendAlert('success', message, dur)
        elseif type == 'error' then
            exports['mythic_notify']:SendAlert('error', message, dur)
        else
            exports['mythic_notify']:SendAlert('inform', message, dur)
        end

    elseif Config.NotificationSystem == 'esx' then
        if Config.ESX then
            if type == 'success' then
                Config.ESX.ShowNotification('✅ ' .. message)
            elseif type == 'error' then
                Config.ESX.ShowNotification('❌ ' .. message)
            else
                Config.ESX.ShowNotification('ℹ️ ' .. message)
            end
        else
            print('[Diamond Butcher Job] ESX not initialized yet for notifications.')
        end

    else
        print(('Notification [%s]: %s'):format(type, message))
    end
end

