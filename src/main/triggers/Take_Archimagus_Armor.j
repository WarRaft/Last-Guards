trigger gg_trg_Take_Archimagus_Armor = null

function Trig_Take_Archimagus_Armor_Actions
    unit hero = GetTriggerUnit()
    integer h = GetHandleId(hero)
    effect ef
    if LoadReal(udg_hash, h, 'h') < 1. then
        ef = AddSpecialEffectTarget("Effects\\MagicShieldBlue.mdx", hero, "origin")
        SaveBoolean(udg_hash, h, 'f', true)
        SaveEffectHandle(udg_hash, h, 'g', ef)
        if LoadBoolean(udg_hash, h, 'j') == false then
            SaveReal(udg_hash, GetHandleId(hero), 'i', 500. + GetHeroInt(hero, true) * 3.)
        endif
    endif
endfunction

function Trig_Take_Archimagus_Armor_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I05A' and CountItemOfTypeOnUnit(GetTriggerUnit(), 'I05A') == 1
endfunction

function InitTrig_Take_Archimagus_Armor
    integer index = 0
    gg_trg_Take_Archimagus_Armor = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Take_Archimagus_Armor, Player(index), EVENT_PLAYER_UNIT_PICKUP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Take_Archimagus_Armor, Condition(function Trig_Take_Archimagus_Armor_Conditions))
    TriggerAddAction(gg_trg_Take_Archimagus_Armor, function Trig_Take_Archimagus_Armor_Actions)
endfunction
