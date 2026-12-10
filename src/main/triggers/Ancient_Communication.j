trigger gg_trg_Ancient_Communication = null

function Trig_Ancient_Communication_Ligtning_Move_Actions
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
    integer damage
    group g
    unit Picked
    effect ef
    if GetUnitState(caster, UNIT_STATE_LIFE) > .405 and GetUnitState(target, UNIT_STATE_LIFE) > .0 and dist <= 725. and time > .0 then
        time = time - .04
        SaveReal(udg_hash, h, 4, time)
        MoveLightningEx(l, true, xc, yc, 50. + GetLocationZ(locc), xt, yt, 50. + GetLocationZ(loct))
    else
        if GetUnitAbilityLevel(caster, 'A0OO') > 0 then
            ef = LoadEffectHandle(udg_hash, GetHandleId(target), $89)
            DestroyEffect(ef)
            ef = null
            SaveEffectHandle(udg_hash, GetHandleId(target), $89, null)
            SetAttackSpeedAbilityLevel(target, -LoadInteger(udg_hash, GetHandleId(target), $8C))
        endif
        if GetUnitAbilityLevel(caster, 'A0OT') > 0 then
            ef = LoadEffectHandle(udg_hash, GetHandleId(target), $89)
            DestroyEffect(ef)
            SaveEffectHandle(udg_hash, GetHandleId(target), $89, null)
            SetUnitLifeAndManaRegeneration(target, "life", -LoadInteger(udg_hash, GetHandleId(target), $8D))
            SetArmorAbilityLevel(target, -LoadInteger(udg_hash, GetHandleId(target), $8E))
        endif
        UnitRemoveAbility(target, 'B04Z')
        g = LoadGroupHandle(udg_hash, GetHandleId(caster), $88)
        GroupRemoveUnit(g, target)
        Picked = FirstOfGroup(g)
        if Picked == null then
            UnitRemoveAbility(caster, 'B04Z')
        endif
        SaveGroupHandle(udg_hash, GetHandleId(caster), $88, g)
        damage = LoadInteger(udg_hash, h, 5)
        SetAttackAbilityLevel(caster, -damage)
        SetAttackAbilityLevel(target, -damage)
        DestroyLightning(l)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    RemoveLocation(locc)
    RemoveLocation(loct)
endfunction

function Trig_Ancient_Communication_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    unit dammi
    location locc = GetUnitLoc(caster)
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    location loct = GetUnitLoc(target)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    lightning l
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0OM')
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real time = 11. + lvl
    integer damage = 7 + 8 * lvl
    group g = LoadGroupHandle(udg_hash, GetHandleId(caster), $88)
    effect ef
    integer attackspeed
    integer hpregen
    integer armor
    if g == null then
        g = CreateGroup()
    endif
    if IsUnitInGroup(target, g) then
        SimError(GetOwningPlayer(caster), "На этого героя уже наложена Связь Предков.")
        UnitRemoveAbility(caster, 'A0OM')
        UnitAddAbility(caster, 'A0OM')
        SetUnitAbilityLevel(caster, 'A0OM', lvl)
        SetUnitState(caster, UNIT_STATE_MANA, GetUnitState(caster, UNIT_STATE_MANA) + 120. + 5. * lvl)
    else
        l = AddLightningEx("SPLK", true, xc, yc, 50. + GetLocationZ(locc), xt, yt, 50. + GetLocationZ(loct))
        GroupAddUnit(g, target)
        SaveGroupHandle(udg_hash, GetHandleId(caster), $88, g)
        SetAttackAbilityLevel(caster, damage)
        SetAttackAbilityLevel(target, damage)
        dammi = CreateUnit(p, 'h00U', xc, yc, .0)
        UnitApplyTimedLife(dammi, 'BTLF', 1.5)
        UnitAddAbility(dammi, 'A0ON')
        IssueTargetOrderById(dammi, $D0085, caster)
        dammi = CreateUnit(p, 'h00U', xt, yt, .0)
        UnitApplyTimedLife(dammi, 'BTLF', 1.5)
        UnitAddAbility(dammi, 'A0ON')
        IssueTargetOrderById(dammi, $D0085, target)
        if GetUnitAbilityLevel(caster, 'A0OO') > 0 then
            attackspeed = $A + $A * GetUnitAbilityLevel(caster, 'A0OO')
            ef = AddSpecialEffectTarget("Effects\\PyroMissle.mdx", target, "chest")
            SaveEffectHandle(udg_hash, GetHandleId(target), $89, ef)
            ef = null
            SetAttackSpeedAbilityLevel(target, attackspeed)
            SaveInteger(udg_hash, GetHandleId(target), $8C, attackspeed)
        endif
        if GetUnitAbilityLevel(caster, 'A0OT') > 0 then
            armor = 3 + 3 * GetUnitAbilityLevel(caster, 'A0OT')
            hpregen = 5 + $A * GetUnitAbilityLevel(caster, 'A0OT')
            ef = AddSpecialEffectTarget("Effects\\Nebula.mdx", target, "origin")
            SaveEffectHandle(udg_hash, GetHandleId(target), $89, ef)
            SetUnitLifeAndManaRegeneration(target, "life", hpregen)
            SetArmorAbilityLevel(target, armor)
            SaveInteger(udg_hash, GetHandleId(target), $8D, hpregen)
            SaveInteger(udg_hash, GetHandleId(target), $8E, armor)
        endif
        SaveUnitHandle(udg_hash, h, 1, caster)
        SaveUnitHandle(udg_hash, h, 2, target)
        SaveLightningHandle(udg_hash, h, 3, l)
        SaveReal(udg_hash, h, 4, time)
        SaveInteger(udg_hash, h, 5, damage)
        TimerStart(t, .04, true, function Trig_Ancient_Communication_Ligtning_Move_Actions)
    endif
    RemoveLocation(locc)
    RemoveLocation(loct)
endfunction

function Trig_Ancient_Communication_Conditions returns boolean
    return GetSpellAbilityId() == 'A0OM'
endfunction

function InitTrig_Ancient_Communication
    integer index = 0
    gg_trg_Ancient_Communication = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ancient_Communication, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ancient_Communication, Condition(function Trig_Ancient_Communication_Conditions))
    TriggerAddAction(gg_trg_Ancient_Communication, function Trig_Ancient_Communication_Actions)
endfunction
