trigger gg_trg_Spiritual_Communication = null

function Trig_Spiritual_Communication_Ligtning_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    lightning l = LoadLightningHandle(udg_hash, h, 3)
    real time = LoadReal(udg_hash, h, 4)
    location locc = GetUnitLoc(caster)
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    location loct = GetUnitLoc(target)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real dx = xc - xt
    real dy = yc - yt
    real dist = SquareRoot(dx * dx + dy * dy)
    integer liferegen
    integer manaregen
    if GetUnitState(caster, UNIT_STATE_LIFE) > .405 and GetUnitState(target, UNIT_STATE_LIFE) > .0 and dist <= 700. and time > .0 then
        time = time - .04
        SaveReal(udg_hash, h, 4, time)
        MoveLightningEx(l, true, xc, yc, 50. + GetLocationZ(locc), xt, yt, 50. + GetLocationZ(loct))
    else
        UnitRemoveAbility(caster, 'B022')
        UnitRemoveAbility(target, 'B022')
        UnitRemoveAbility(caster, 'B023')
        UnitRemoveAbility(target, 'B023')
        liferegen = LoadInteger(udg_hash, h, 5)
        manaregen = LoadInteger(udg_hash, h, 6)
        SetUnitLifeAndManaRegeneration(caster, "life", -1 * liferegen)
        SetUnitLifeAndManaRegeneration(target, "life", -1 * liferegen)
        SetUnitLifeAndManaRegeneration(caster, "mana", -1 * manaregen)
        SetUnitLifeAndManaRegeneration(target, "mana", -1 * manaregen)
        DestroyLightning(l)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    RemoveLocation(locc)
    RemoveLocation(loct)
endfunction

function Trig_Spiritual_Communication_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    unit dammi
    location locc = GetUnitLoc(caster)
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    location loct = GetUnitLoc(target)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    lightning l = AddLightningEx("SPLK", true, xc, yc, 50. + GetLocationZ(locc), xt, yt, 50. + GetLocationZ(loct))
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A04P')
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real time = 10. + .05 * GetHeroInt(caster, true)
    integer liferegen = $A + $A * lvl
    integer manaregen = 5 * lvl
    SetUnitLifeAndManaRegeneration(caster, "life", liferegen)
    SetUnitLifeAndManaRegeneration(target, "life", liferegen)
    SetUnitLifeAndManaRegeneration(caster, "mana", manaregen)
    SetUnitLifeAndManaRegeneration(target, "mana", manaregen)
    dammi = CreateUnit(p, 'h00U', xt, yt, .0)
    UnitApplyTimedLife(dammi, 'BTLF', 1.5)
    UnitAddAbility(dammi, 'A0ER')
    SetUnitAbilityLevel(dammi, 'A0ER', lvl)
    IssueTargetOrderById(dammi, $D0085, caster)
    dammi = null
    if GetOwningPlayer(target) != Player($D) then
        dammi = CreateUnit(p, 'h00U', xt, yt, .0)
        UnitApplyTimedLife(dammi, 'BTLF', 1.5)
        UnitAddAbility(dammi, 'A0ER')
        SetUnitAbilityLevel(dammi, 'A0ER', lvl)
        IssueTargetOrderById(dammi, $D0085, target)
    endif
    dammi = CreateUnit(p, 'h00U', xt, yt, .0)
    UnitApplyTimedLife(dammi, 'BTLF', 1.5)
    UnitAddAbility(dammi, 'A032')
    SetUnitAbilityLevel(dammi, 'A032', lvl)
    IssueTargetOrderById(dammi, $D0062, caster)
    dammi = CreateUnit(p, 'h00U', xt, yt, .0)
    UnitApplyTimedLife(dammi, 'BTLF', 1.5)
    UnitAddAbility(dammi, 'A032')
    SetUnitAbilityLevel(dammi, 'A032', lvl)
    IssueTargetOrderById(dammi, $D0062, target)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 2, target)
    SaveLightningHandle(udg_hash, h, 3, l)
    SaveReal(udg_hash, h, 4, time)
    SaveInteger(udg_hash, h, 5, liferegen)
    SaveInteger(udg_hash, h, 6, manaregen)
    TimerStart(t, .04, true, function Trig_Spiritual_Communication_Ligtning_Move_Actions)
    RemoveLocation(locc)
    RemoveLocation(loct)
endfunction

function Trig_Spiritual_Communication_Conditions returns boolean
    return (GetSpellAbilityId() == 'A04P' and IsUnitType(GetSpellAbilityUnit(), UNIT_TYPE_HERO)) != null
endfunction

function InitTrig_Spiritual_Communication
    integer index = 0
    gg_trg_Spiritual_Communication = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Spiritual_Communication, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Spiritual_Communication, Condition(function Trig_Spiritual_Communication_Conditions))
    TriggerAddAction(gg_trg_Spiritual_Communication, function Trig_Spiritual_Communication_Actions)
endfunction
