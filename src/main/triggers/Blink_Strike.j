trigger gg_trg_Blink_Strike = null

function Trig_Blink_Strike_Remove_Buff_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    effect ef
    ef = LoadEffectHandle(udg_hash, h, 2)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 3)
    DestroyEffect(ef)
    SetAttackSpeedAbilityLevel(caster, -$C8)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Blink_Strike_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef
    SetAttackSpeedAbilityLevel(caster, $C8)
    SetUnitPosition(caster, xt - 75. * Cos(angle * bj_DEGTORAD), yt - 75. * Sin(angle * bj_DEGTORAD))
    IssueTargetOrderById(caster, $D000F, target)
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayDamage.mdl", target, "origin"))
    ef = AddSpecialEffectTarget("Abilities\\Weapons\\DruidoftheTalonMissile\\DruidoftheTalonMissile.mdl", caster, "hand,left")
    SaveEffectHandle(udg_hash, h, 2, ef)
    ef = AddSpecialEffectTarget("Abilities\\Weapons\\DruidoftheTalonMissile\\DruidoftheTalonMissile.mdl", caster, "weapon")
    SaveEffectHandle(udg_hash, h, 3, ef)
    SaveUnitHandle(udg_hash, h, 1, caster)
    TimerStart(t, 2., false, function Trig_Blink_Strike_Remove_Buff_Actions)
endfunction

function Trig_Blink_Strike_Conditions returns boolean
    return GetSpellAbilityId() == 'A09P'
endfunction

function InitTrig_Blink_Strike
    integer index = 0
    gg_trg_Blink_Strike = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Blink_Strike, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Blink_Strike, Condition(function Trig_Blink_Strike_Conditions))
    TriggerAddAction(gg_trg_Blink_Strike, function Trig_Blink_Strike_Actions)
endfunction
