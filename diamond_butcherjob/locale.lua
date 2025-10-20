----------------------------------------
-- 🌐 Locale (safe/shared)
----------------------------------------

-- Ensure these globals exist even if config hasn't run yet
Locales = Locales or {}
Config  = Config  or {}

-- Default language
Config.Locale = Config.Locale or 'en'

-- Optional: auto-create missing language tables
setmetatable(Locales, {
    __index = function(t, k)
        t[k] = {}
        return t[k]
    end
})

-- ✨ Translator helper
function _L(key, ...)
    local lang = Config.Locale or 'en'
    local bucket = (Locales[lang] and next(Locales[lang]) and Locales[lang]) or Locales['en'] or {}
    local text = bucket[key]
    if not text then
        -- fallback: show key so you know what's missing
        return ('[%s]'):format(key)
    end
    if select('#', ...) > 0 then
        return string.format(text, ...)
    end
    return text
end

-- ░░░ English strings ░░░
Locales['en'] = Locales['en'] or {}
for k,v in pairs({
    -- Server-used
    no_raw_meat      = "You don’t have any raw meat to process!",
    inventory_full   = "Your inventory is full — make some room first.",
    processing_done  = "You processed %d %s successfully!",
    sold_all         = "You sold all processed goods and earned $%d!",
    sold_items       = "You sold %d %s for $%d!",
    nothing_to_sell  = "You have no packaged goods to sell.",
    no_items         = "You don’t have any of that item.",
    invalid_quantity = "Invalid quantity entered.",
    not_sellable     = "That item cannot be sold here.",

    -- Client dialogs / menus
    btn_ok                 = "OK",
    btn_close              = "CLOSE",
    btn_got_it             = "GOT IT",
    dialog_header          = "💬 Conversation",
    dialog_end_header      = "💬 Conversation Ended",
    dialog_end_body        = "Butcher:\n\nAlright then, don’t forget to bring me some fresh cuts next time!",

    butcher_menu_title     = "Butcher's Counter",
    butcher_menu_sell_title= "🪓 Sell Processed Goods",
    butcher_menu_sell_desc = "Sell all or choose a specific item + quantity.",
    butcher_menu_job_title = "💬 Ask about the job",
    butcher_menu_job_desc  = "Learn how the butcher trade works.",
    butcher_menu_tips_title= "🧠 Tips for Beginners",
    butcher_menu_tips_desc = "Find out how to get raw meat and start processing.",
    butcher_menu_leave_title= "👋 Leave Conversation",
    butcher_menu_leave_desc = "Say goodbye to the butcher.",
    butcher_job_dialog     = "Butcher:\n\nThis trade’s all about patience and precision.\nBring me some raw cuts and I’ll show you how to turn them into profit.",
    butcher_tips_dialog    = "Butcher:\n\nYou can hunt animals around the countryside — soon, we’ll have our own hunting grounds.\nProcess what you gather here to make good money.",
    butcher_default_dialog = "Butcher:\n\nHm… I don’t have much to say about that right now.",

    -- Processing / stations (client checks)
    no_conveyor            = "No conveyor belt found nearby.",
    processing_cancelled   = "Processing cancelled.",
    grinding_cancelled     = "Grinding cancelled.",
    packaging_cancelled    = "Packaging cancelled.",
    no_required_generic    = "You don't have any %s!",
    no_required_to_grind   = "You don't have any %s to grind!",
    no_required_to_package = "You don't have any %s to package!",

    -- Selling dialogs
    sell_title        = "Sell Processed Goods",
    sell_mode_label   = "Choose mode",
    sell_mode_all     = "Sell ALL sellable items",
    sell_mode_one     = "Sell a SPECIFIC item",
    no_sellables_title= "No Sellable Items",
    no_sellables_body = "You have nothing I can buy right now.",
    sell_choose_title = "Choose Item to Sell",
    sell_item_label   = "Item",
    sell_qty_label    = "Quantity",
    sell_qty_desc     = "Enter how many to sell",
    invalid_entry_title = "Invalid Entry",
    invalid_entry_body  = "Please choose an item and a valid quantity.",

    -- Prop fix
    propfix_done      = "All stuck props removed successfully!",
    propfix_none      = "No props attached to you.",
}) do
    Locales['en'][k] = v
end

-- You can change this default language
Config.Locale = 'en'
