trigger gg_trg_Lost_Cuirass_of_Invulnerable = null

function Trig_Lost_Cuirass_of_Invulnerable_Actions
    unit hero = GetTriggerUnit()
    integer h = GetHandleId(hero)
    effect ef = LoadEffectHandle(udg_hash, h, 95)
    DestroyEffect(ef)
    SaveBoolean(udg_hash, h, 94, true)
    SaveEffectHandle(udg_hash, h, 95, null)
endfunction

function Trig_Lost_Cuirass_of_Invulnerable_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I048' and CountItemOfTypeOnUnit(GetTriggerUnit(), 'I048') == 1
endfunction

function InitTrig_Lost_Cuirass_of_Invulnerable
    integer index = 0
    gg_trg_Lost_Cuirass_of_Invulnerable = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Lost_Cuirass_of_Invulnerable, Player(index), EVENT_PLAYER_UNIT_DROP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Lost_Cuirass_of_Invulnerable, Condition(function Trig_Lost_Cuirass_of_Invulnerable_Conditions))
    TriggerAddAction(gg_trg_Lost_Cuirass_of_Invulnerable, function Trig_Lost_Cuirass_of_Invulnerable_Actions)
endfunction
