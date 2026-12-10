trigger gg_trg_Weakness = null

function Trig_Weakness_10second_last_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    string s = LoadStr(udg_hash, h, 2)
    if s == "str" then
        SetUnitMaxState(target, UNIT_STATE_MAX_LIFE, 'd')
        SetUnitLifeAndManaRegeneration(target, "life", $A)
    endif
    if s == "agi" then
        SetAttackAbilityLevel(target, $F)
        SetAttackSpeedAbilityLevel(target, $A)
    endif
    if s == "int" then
        SetUnitMaxState(target, UNIT_STATE_MAX_MANA, 50)
        SetUnitLifeAndManaRegeneration(target, "mana", 5)
    endif
    if s == "mob" then
        SetArmorAbilityLevel(target, 7)
    endif
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Weakness_Actions
    unit target = GetSpellTargetUnit()
    string smainstat
    string s
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    if IsUnitType(target, UNIT_TYPE_HERO) then
        smainstat = LoadStr(udg_hash, GetUnitTypeId(target), 70)
        if smainstat == "str" then
            SetUnitMaxState(target, UNIT_STATE_MAX_LIFE, -'d')
            SetUnitLifeAndManaRegeneration(target, "life", -$A)
            s = "str"
        endif
        if smainstat == "agi" then
            SetAttackAbilityLevel(target, -$F)
            SetAttackSpeedAbilityLevel(target, -$A)
            s = "agi"
        endif
        if smainstat == "int" then
            SetUnitMaxState(target, UNIT_STATE_MAX_MANA, -50)
            SetUnitLifeAndManaRegeneration(target, "mana", -5)
            s = "int"
        endif
    else
        SetArmorAbilityLevel(target, -7)
        s = "mob"
    endif
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\WingedSerpentMissile\\WingedSerpentMissile.mdl", target, "chest"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\WingedSerpentMissile\\WingedSerpentMissile.mdl", target, "hand,left"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\WingedSerpentMissile\\WingedSerpentMissile.mdl", target, "hand,right"))
    SaveUnitHandle(udg_hash, h, 1, target)
    SaveStr(udg_hash, h, 2, s)
    TimerStart(t, 12., false, function Trig_Weakness_10second_last_Actions)
endfunction

function Trig_Weakness_Conditions returns boolean
    return GetSpellAbilityId() == 'A0ES'
endfunction

function InitTrig_Weakness
    integer index = 0
    gg_trg_Weakness = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Weakness, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Weakness, Condition(function Trig_Weakness_Conditions))
    TriggerAddAction(gg_trg_Weakness, function Trig_Weakness_Actions)
endfunction
