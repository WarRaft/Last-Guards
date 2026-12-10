trigger gg_trg_EnterUnit = null

function Trig_EnterUnit_Conditions returns boolean
    return IsUnitInGroup(GetEnteringUnit(), udg_DamageGroup) == false
endfunction

function Trig_EnterUnit_Actions
    unit u = GetEnteringUnit()
    if GetUnitTypeId(u) != 'h00U' and IsUnitType(u, UNIT_TYPE_STRUCTURE) != true and GetUnitTypeId(u) != 'h00C' then
        GroupAddUnit(udg_DamageGroup, u)
        UnitAddAbility(u, 'A66B')
        UnitMakeAbilityPermanent(u, true, 'A66B')
        UnitMakeAbilityPermanent(u, true, 'A666')
        TriggerRegisterUnitEvent(gg_trg_AddDamage, u, EVENT_UNIT_DAMAGED)
    endif
endfunction

function InitTrig_EnterUnit
    region rectRegion = CreateRegion()
    gg_trg_EnterUnit = CreateTrigger()
    RegionAddRect(rectRegion, GetWorldBounds())
    TriggerRegisterEnterRegion(gg_trg_EnterUnit, rectRegion, null)
    TriggerAddCondition(gg_trg_EnterUnit, Condition(function Trig_EnterUnit_Conditions))
    TriggerAddAction(gg_trg_EnterUnit, function Trig_EnterUnit_Actions)
endfunction
