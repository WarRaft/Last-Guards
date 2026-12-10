trigger gg_trg_Protective_Stand_Switch = null

function Trig_Protective_Stand_Switch_Actions
    unit caster = GetTriggerUnit()
    integer bonus = 5 + 5 * GetUnitAbilityLevel(caster, 'A0EU')
    if caster == GetDyingUnit() then
        SaveBoolean(udg_hash, GetHandleId(caster), 3, true)
    else
        if LoadBoolean(udg_hash, GetHandleId(caster), 3) == false then
            if GetIssuedOrderId() == $D0057 then
                if GetUnitAbilityLevel(caster, 'A0EU') > 0 then
                    SetAttackSpeedAbilityLevel(caster, -bonus)
                endif
                SaveBoolean(udg_hash, GetHandleId(caster), 1, true)
            endif
            if GetIssuedOrderId() == $D0058 then
                if GetUnitAbilityLevel(caster, 'A0EU') > 0 then
                    SetAttackSpeedAbilityLevel(caster, bonus)
                endif
                SaveBoolean(udg_hash, GetHandleId(caster), 1, false)
            endif
        else
            SaveBoolean(udg_hash, GetHandleId(caster), 3, false)
        endif
    endif
endfunction

function Trig_Protective_Stand_Switch_Conditions returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), 'A0ET') > 0
endfunction

function InitTrig_Protective_Stand_Switch
    integer index = 0
    gg_trg_Protective_Stand_Switch = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Protective_Stand_Switch, Player(index), EVENT_PLAYER_UNIT_ISSUED_ORDER, null)
        TriggerRegisterPlayerUnitEvent(gg_trg_Protective_Stand_Switch, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Protective_Stand_Switch, Condition(function Trig_Protective_Stand_Switch_Conditions))
    TriggerAddAction(gg_trg_Protective_Stand_Switch, function Trig_Protective_Stand_Switch_Actions)
endfunction
