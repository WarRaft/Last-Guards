trigger gg_trg_InitSystem = null

function Trig_InitSystem_ForGroup
    SetPlayerAbilityAvailable(GetEnumPlayer(), 'A66B', false)
endfunction

function Trig_InitSystem_Actions
    group g = CreateGroup()
    unit Picked
    ForForce(bj_FORCE_ALL_PLAYERS, function Trig_InitSystem_ForGroup)
    GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitType(Picked, UNIT_TYPE_STRUCTURE) != true then
            GroupAddUnit(udg_DamageGroup, Picked)
            UnitAddAbility(Picked, 'A66B')
            UnitMakeAbilityPermanent(Picked, true, 'A66B')
            UnitMakeAbilityPermanent(Picked, true, 'A666')
            TriggerRegisterUnitEvent(gg_trg_AddDamage, Picked, EVENT_UNIT_DAMAGED)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    DestroyGroup(g)
endfunction

function InitTrig_InitSystem
    gg_trg_InitSystem = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_InitSystem, .01, false)
    TriggerAddAction(gg_trg_InitSystem, function Trig_InitSystem_Actions)
endfunction
