trigger gg_trg_Upgrade_Summons = null

function Trig_Upgrade_Summons_Actions
    unit summon = GetEnteringUnit()
    integer h = GetUnitTypeId(summon)
    if h == 'n00L' then
        SetAttackAbilityLevel(summon, 5 * CountPlayersInForceBJ(udg_IGRAET))
        SetUnitMaxState(summon, UNIT_STATE_MAX_LIFE, R2I(75. * CountPlayersInForceBJ(udg_IGRAET)))
    endif
    if h == 'n00M' then
        SetAttackAbilityLevel(summon, 3 * CountPlayersInForceBJ(udg_IGRAET))
        SetUnitMaxState(summon, UNIT_STATE_MAX_LIFE, R2I(30. * CountPlayersInForceBJ(udg_IGRAET)))
    endif
    if h == 'n00N' then
        SetAttackAbilityLevel(summon, $C * CountPlayersInForceBJ(udg_IGRAET))
        SetUnitMaxState(summon, UNIT_STATE_MAX_LIFE, R2I(100. * CountPlayersInForceBJ(udg_IGRAET)))
    endif
endfunction

function Trig_Upgrade_Summons_Conditions returns boolean
    return GetOwningPlayer(GetEnteringUnit()) == Player($B)
endfunction

function InitTrig_Upgrade_Summons
    region rectRegion = CreateRegion()
    gg_trg_Upgrade_Summons = CreateTrigger()
    RegionAddRect(rectRegion, gg_rct_6)
    TriggerRegisterEnterRegion(gg_trg_Upgrade_Summons, rectRegion, null)
    TriggerAddCondition(gg_trg_Upgrade_Summons, Condition(function Trig_Upgrade_Summons_Conditions))
    TriggerAddAction(gg_trg_Upgrade_Summons, function Trig_Upgrade_Summons_Actions)
endfunction
