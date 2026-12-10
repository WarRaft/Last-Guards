trigger gg_trg_Power_of_Skeletons = null

function Trig_Power_of_Skeletons_Remove_Bonuses_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer damagebonus = LoadInteger(udg_hash, h, 1)
    integer asbonus = LoadInteger(udg_hash, h, 2)
    integer regenbonus = LoadInteger(udg_hash, h, 3)
    unit target = LoadUnitHandle(udg_hash, h, 4)
    SetAttackAbilityLevel(target, -damagebonus)
    SetAttackSpeedAbilityLevel(target, -asbonus)
    SetUnitLifeAndManaRegeneration(target, "life", -regenbonus)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Power_of_Skeletons_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A0B6')
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real time = 14.
    integer damagebonus = $A + 5 * lvl
    integer asbonus = $F + 5 * lvl
    integer regenbonus = 3 + 5 * lvl
    if IsUnitType(target, UNIT_TYPE_HERO) then
        damagebonus = $F + $A * lvl
        asbonus = 20 + $A * lvl
    endif
    SetAttackAbilityLevel(target, damagebonus)
    SetAttackSpeedAbilityLevel(target, asbonus)
    SetUnitLifeAndManaRegeneration(target, "life", regenbonus)
    SaveInteger(udg_hash, h, 1, damagebonus)
    SaveInteger(udg_hash, h, 2, asbonus)
    SaveInteger(udg_hash, h, 3, regenbonus)
    SaveUnitHandle(udg_hash, h, 4, target)
    TimerStart(t, time, false, function Trig_Power_of_Skeletons_Remove_Bonuses_Actions)
endfunction

function Trig_Power_of_Skeletons_Conditions returns boolean
    return GetSpellAbilityId() == 'A0B6'
endfunction

function InitTrig_Power_of_Skeletons
    integer index = 0
    gg_trg_Power_of_Skeletons = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Power_of_Skeletons, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Power_of_Skeletons, Condition(function Trig_Power_of_Skeletons_Conditions))
    TriggerAddAction(gg_trg_Power_of_Skeletons, function Trig_Power_of_Skeletons_Actions)
endfunction
