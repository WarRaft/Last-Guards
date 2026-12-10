trigger gg_trg_MultiShotSwitch = null

function Trig_MultiShotSwitch_Actions
    unit caster = GetTriggerUnit()
    unit death = GetDyingUnit()
    integer id = 'A0EF'
    integer orderId
    if GetUnitAbilityLevel(death, id) > 0 then
        UnitRemoveAbility(death, id)
    endif
    orderId = $D0057
    if GetIssuedOrderId() == orderId then
        UnitAddAbility(caster, id)
        SetUnitAbilityLevel(caster, 'A0ED', 1 + GetUnitAbilityLevel(caster, 'A0EP'))
        UnitMakeAbilityPermanent(caster, true, id)
        UnitMakeAbilityPermanent(caster, true, 'A0ED')
    endif
    orderId = $D0058
    if GetIssuedOrderId() == orderId then
        UnitRemoveAbility(caster, id)
    endif
endfunction

function Trig_MultiShotSwitch_Conditions returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), 'A0EE') > 0 or GetUnitAbilityLevel(GetDyingUnit(), 'A0EE') > 0
endfunction

function InitTrig_MultiShotSwitch
    integer index = 0
    gg_trg_MultiShotSwitch = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_MultiShotSwitch, Player(index), EVENT_PLAYER_UNIT_ISSUED_ORDER, null)
        TriggerRegisterPlayerUnitEvent(gg_trg_MultiShotSwitch, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_MultiShotSwitch, Condition(function Trig_MultiShotSwitch_Conditions))
    TriggerAddAction(gg_trg_MultiShotSwitch, function Trig_MultiShotSwitch_Actions)
endfunction
