trigger gg_trg_spirits_of_water_dead = null

function Trig_spirits_of_water_dead_Conditions returns boolean
    integer id = GetUnitTypeId(GetDyingUnit())
    return id == 'h017' or id == 'h01D' or id == 'h01E' or id == 'h01F' or id == 'h01G' or id == 'h01H' and IsUnitIllusion(GetDyingUnit()) == false
endfunction

function Trig_spirits_of_water_dead_Actions
    unit elemental = GetDyingUnit()
    unit hero = LoadUnitHandle(udg_hash, GetHandleId(elemental), 63)
    SaveInteger(udg_hash, GetHandleId(hero), 64, LoadInteger(udg_hash, GetHandleId(hero), 64) - 1)
    DestroyEffect(LoadEffectHandle(udg_hash, GetHandleId(elemental), '{'))
    FlushChildHashtable(udg_hash, GetHandleId(elemental))
endfunction

function InitTrig_spirits_of_water_dead
    integer index = 0
    gg_trg_spirits_of_water_dead = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_spirits_of_water_dead, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_spirits_of_water_dead, Condition(function Trig_spirits_of_water_dead_Conditions))
    TriggerAddAction(gg_trg_spirits_of_water_dead, function Trig_spirits_of_water_dead_Actions)
endfunction
