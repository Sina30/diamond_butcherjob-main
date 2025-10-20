# diamond_butcherjob-main
A fully modular FiveM job built by Snow from the ground up — featuring framework auto-detection, ox_target interactions, immersive meat processing (hunt, pluck, gut, chop, grind, package), and a dynamic selling system. Lightweight, optimized, and 100% free on GitHub.

# Diamond Butcher Job (Config-Driven)

Welcome! 💚  
This script introduces a fully modular and configurable **Diamond Butcher Job** system designed for roleplay and economic expansion servers.  
It includes **multi-step meat and poultry processing**, integrates with `ox_inventory`, `ox_target`, and `ox_lib`, and supports both **ESX** and **QB-Core** frameworks.

> **Recommended hunting source:**  
> For a natural supply of `raw_meat` and `raw_chicken`, install  
> 🐗 **ars_hunting** – a free hunting script from Arius Scripts:  
> 🔗 [https://github.com/Arius-Scripts/ars_hunting](https://github.com/Arius-Scripts/ars_hunting)

---

## ✨ Features

- 🧩 **Config-driven:** Add or edit all stations via `config.lua` (no code edits needed).  
- ⚙️ **Framework detection:** Works with ESX, QB-Core, or standalone automatically.  
- 🔔 **Notification wrapper:** Switch between `core_notify`, `ox_lib`, `mythic_notify` in one line.  
- 🥩 **Beef workflow:**  
  Raw Meat → Processed Meat → Ground Beef → Packed Ground Beef (1–3 yield).  
- 🐔 **Chicken workflow:**  
  Raw Chicken → Plucked → Gutted → Chopped → Packaged Chicken (1–3 yield).  
- 🧹 `/propfix` command: clears stuck props from player hands.

---

## 📦 Dependencies

Required:
- `ox_lib`
- `ox_target`
- `ox_inventory`
- `es_extended` or `qb-core`
- `oxmysql`

Optional:
- `core_notify` / `mythic_notify` / `ox_lib` notify for alerts.

Recommended:
- `ars_hunting` for obtaining `raw_meat` and `raw_chicken` (free). Either you change the required items and rewards in this script or create something in ars_hunting to farm animals. Example below

In ars_hunting add this in the config

["COW_FARM"] = {
        coords = vec3(2268.092285, 4925.578125, 40.939941),
        radius = 50.0,
        maxSpawns = 15,                                                  -- max animals spawned at one time
        allowedWeapons = { "WEAPON_BAT", "WEAPON_MACHETE", "WEAPON_KNIFE" }, -- nil if you want to allow every weapon
        zone_radius = {
            enable = true,
            color = 4,
            opacity = 128,
        },
        blip = {
            enable = true,
            name = 'Cow Farm',
            type = 89,
            scale = 1.0,
        },
        animals = {
            {
                model = "a_c_cow",
                chance = 80, -- chance of spawning
                harvestTime = 5,
                harvestWeapons = { "WEAPON_MACHETE", "WEAPON_KNIFE" },
                blip = {
                    enable = true,
                    name = 'Cow',
                    type = 89,
                    scale = 0.8,
                },
                marker = {
                    enable = true,
                    color = { r = 196, g = 136, b = 77, a = 150 }
                },
                items = {
                    skins = {
                        {
                            item = "skin_cow_ruined",
                            chance = 70,
                            maxQuantity = 1,
                        },
                        {
                            item = "skin_cow_low",
                            chance = 50,
                            maxQuantity = 1,
                        },
                        {
                            item = "skin_cow_medium",
                            chance = 30,
                            maxQuantity = 1,
                        },
                        {
                            item = "skin_cow_good",
                            chance = 25,
                            maxQuantity = 1,
                        },
                        {
                            item = "skin_cow_perfect",
                            chance = 5,
                            maxQuantity = 1,
                        },
                    },
                    meat = {
                        {
                            item = "raw_meat",
                            chance = 100,
                            maxQuantity = 3,
                        },
                        -- {
                        --     item = "raw_meat",
                        --     chance = 100,
                        --     maxQuantity = 10,
                        -- },
                    },
                    extra = { -- rare items
                        {
                            item = "cow_horn",
                            chance = 20,
                            maxQuantity = 1,
                        },
                        -- {
                        --     item = "deer_horn",
                        --     chance = 30,
                        --     maxQuantity = 1,
                        -- },
                    }

                }
            },
        }
    },

---

## ⚙️ Installation

### 1️⃣ Folder structure
resources/[jobs]/diamond_butcherjob/
├── fxmanifest.lua
├── config.lua
├── client/client.lua
└── server/server.lua


### 2️⃣ Add to your `server.cfg`
```cfg
ensure ox_lib
ensure ox_target
ensure ox_inventory
ensure es_extended        # or qb-core
ensure oxmysql

ensure diamond_butcherjob

### 3️⃣ Items to register

Add the contents of the images folder from the diamond_butcherjob/install/images to ox_inventory/web/images
Add these items to your ox_inventory/data/items.lua or equivalent:


["raw_meat"] = {
	label = "Raw Meat",
	weight = 200,
},

["raw_chicken"] = {
	label = "Raw Chicken",
	weight = 100,
},
["processed_meat"] = {
	label = "Processed ground beef",
	weight = 200,
	stack = true,
	close = true,
	description = 'Freshly butchered and processed meat.'
},
["ground_beef"] = {
	label = "Ground Beef",
	weight = 200,
	stack = true,
	close = true,
	description = 'Fresh from the meat grinder and ready to pack.'
},
["packed_groundbeef"] = {
	label = "Ground Beef",
	weight = 200,
	stack = true,
	close = true,
	description = 'Freshly packed ground beef, ready to cook.'
},
["packaged_chicken"] = {
	label = "Chicken fillet",
	weight = 100,
	stack = true,
	close = true,
	description = 'Freshly packed chicken, ready to cook.'
},
['plucked_chicken'] = {
	label = 'Plucked Chicken',
	weight = 100,
	stack = true,
	close = true,
	description = 'Freshly plucked, ready to be gutted.'
},
['gutted_chicken'] = {
	label = 'Gutted Chicken',
	weight = 100,
	stack = true,
	close = true,
	description = 'Freshly gutted chicken, ready to be chopped.'
},
['chopped_chicken'] = {
	label = 'Chopped Chicken',
	weight = 100,
	stack = true,
	close = true,
	description = 'Freshly chopped chicken, ready to pack.'
}

---

## 🧭 TODO – Upcoming Features

### 🎯 Hunting Grounds (Built-In System)
Currently, the script expects raw materials (`raw_meat`, `raw_chicken`) to come from **external sources** like [ars_hunting](https://github.com/Arius-Scripts/ars_hunting).

**Planned Feature:**
- Add a **built-in hunting ground system** so the script can function as a **standalone job** without requiring `ars_hunting`.
- The new hunting system will include:
  - 🦌 Hunting zones with animal spawn points (deer, boar, chicken, etc.)
  - 🎯 Weapon and damage validation (only certain tools allowed)
  - ⚖️ Randomized loot system (chance-based drop for `raw_meat`, `raw_chicken`, `animal_hide`, etc.)
  - 🔊 Optional sound and prop effects for realism
  - ⚙️ Integration with existing butcher process (so hunted animals feed directly into the conveyor/meat process)

Once implemented, players will be able to:
1. Hunt animals in designated zones  
2. Collect raw materials  
3. Process them directly through the butcher job workflow  

> 💡 This feature will make the Diamond Butcher Job **completely self-contained** — no third-party hunting script required.

---


