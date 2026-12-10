trigger gg_trg_Lost_Archimagus_Armor = null

function Trig_Lost_Archimagus_Armor_Actions
    unit hero = GetTriggerUnit()
    integer h = GetHandleId(hero)
    effect ef = LoadEffectHandle(udg_hash, h, 'g')
    DestroyEffect(ef)
    SaveBoolean(udg_hash, h, 'f', false)
    SaveEffectHandle(udg_hash, h, 'g', null)
endfunction

function Trig_Lost_Archimagus_Armor_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I05A' and CountItemOfTypeOnUnit(GetTriggerUnit(), 'I05A') == 1
endfunction

function InitTrig_Lost_Archimagus_Armor
    integer index = 0
    gg_trg_Lost_Archimagus_Armor = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Lost_Archimagus_Armor, Player(index), EVENT_PLAYER_UNIT_DROP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Lost_Archimagus_Armor, Condition(function Trig_Lost_Archimagus_Armor_Conditions))
    TriggerAddAction(gg_trg_Lost_Archimagus_Armor, function Trig_Lost_Archimagus_Armor_Actions)
endfunction
