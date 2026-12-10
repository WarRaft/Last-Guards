trigger gg_trg_Boots_Rescue = null

function Trig_Boots_Rescue_Remove_Effects_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    SetUnitLifeAndManaRegeneration(caster, "life", -25)
    SetUnitLifeAndManaRegeneration(target, "life", -25)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Boots_Rescue_Destroy_Lightning_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    lightning l = LoadLightningHandle(udg_hash, h, 1)
    DestroyLightning(l)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Boots_Rescue_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    player p = GetOwningPlayer(caster)
    unit dammi = CreateUnit(p, 'h00U', xc, yc, .0)
    unit dammi2 = CreateUnit(p, 'h00U', xc, yc, .0)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    lightning l = AddLightningEx("MBUR", true, xc, yc, 50., xt, yt, 50.)
    timer t2 = CreateTimer()
    integer h2 = GetHandleId(t2)
    SetUnitX(caster, xt)
    SetUnitY(caster, yt)
    SetUnitX(target, xc)
    SetUnitY(target, yc)
    SetUnitLifeAndManaRegeneration(caster, "life", 25)
    SetUnitLifeAndManaRegeneration(target, "life", 25)
    UnitApplyTimedLife(dammi, 'BTLF', 1.)
    UnitApplyTimedLife(dammi2, 'BTLF', 1.)
    UnitAddAbility(dammi, 'A0IY')
    UnitAddAbility(dammi2, 'A0IY')
    IssueTargetOrderById(dammi, $D008E, caster)
    IssueTargetOrderById(dammi2, $D008E, target)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 2, target)
    SaveLightningHandle(udg_hash, h2, 1, l)
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl", caster, "origin"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl", target, "origin"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\MirrorImage\\MirrorImageCaster.mdl", caster, "origin"))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\MirrorImage\\MirrorImageCaster.mdl", target, "origin"))
    TimerStart(t, 6., false, function Trig_Boots_Rescue_Remove_Effects_Actions)
    TimerStart(t2, .5, false, function Trig_Boots_Rescue_Destroy_Lightning_Actions)
endfunction

function Trig_Boots_Rescue_Conditions returns boolean
    return GetSpellAbilityId() == 'A0JE'
endfunction

function InitTrig_Boots_Rescue
    integer index = 0
    gg_trg_Boots_Rescue = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Boots_Rescue, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Boots_Rescue, Condition(function Trig_Boots_Rescue_Conditions))
    TriggerAddAction(gg_trg_Boots_Rescue, function Trig_Boots_Rescue_Actions)
endfunction
