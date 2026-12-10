trigger gg_trg_Ent_Creation = null

function Trig_Ent_Creation_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 8)
    unit orb = LoadUnitHandle(udg_hash, h, 6)
    effect ef
    real x = GetUnitX(orb)
    real y = GetUnitY(orb)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real xorb
    real yorb
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    player p
    integer hp
    integer damage
    real lifetime
    integer lvl
    unit dammi
    xorb = x + 27.2 * Cos(angle * bj_DEGTORAD)
    yorb = y + 27.2 * Sin(angle * bj_DEGTORAD)
    SetUnitPosition(orb, xorb, yorb)
    dist = SquareRoot((xt - xorb) * (xt - xorb) + (yt - yorb) * (yt - yorb))
    SetUnitFacing(orb, angle)
    if dist < 20. then
        SetUnitPosition(orb, xt, yt)
        p = GetOwningPlayer(caster)
        hp = LoadInteger(udg_hash, h, 2)
        damage = LoadInteger(udg_hash, h, 3)
        lifetime = LoadReal(udg_hash, h, 4)
        lvl = LoadInteger(udg_hash, h, 5)
        if GetUnitState(target, UNIT_STATE_LIFE) > .0 and IsUnitType(target, UNIT_TYPE_STRUCTURE) == false and IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(target) != 'h00U' then
            DestroyEffect(AddSpecialEffectTarget("Effects\\SoulshotC-gradeTarget.mdl", target, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Effects\\PlasmaMissileGreen.mdl", target, "chest"))
            dammi = CreateUnit(p, 'h00U', xt, yt, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0MR')
            SetUnitAbilityLevel(dammi, 'A0MR', lvl)
            IssueTargetOrderById(dammi, $D006B, target)
        endif
        dammi = CreateUnit(p, 'e006', xt - 60. * Cos(angle * bj_DEGTORAD), yt - 60. * Sin(angle * bj_DEGTORAD), angle)
        UnitApplyTimedLife(dammi, 'BTLF', lifetime)
        SetUnitColor(dammi, PLAYER_COLOR_GREEN)
        SetUnitScale(dammi, .75 + .05 * lvl, .75 + .05 * lvl, .75 + .05 * lvl)
        SetUnitMaxState(dammi, UNIT_STATE_MAX_LIFE, hp)
        SetAttackAbilityLevel(dammi, damage)
        KillUnit(orb)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Ent_Creation_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    integer lvl = GetUnitAbilityLevel(caster, 'A0MQ')
    integer hp = -75 + 75 * lvl + R2I(GetHeroInt(caster, true) * 2)
    integer damage = -8 + 8 * lvl + R2I(GetHeroInt(caster, true) * .3)
    real lifetime = 12. + 3. * lvl + GetUnitState(caster, UNIT_STATE_MAX_MANA) / 'd'
    unit orb = CreateUnit(p, 'h00E', x, y, angle)
    effect ef = AddSpecialEffectTarget("Abilities\\Weapons\\GreenDragonMissile\\GreenDragonMissile.mdl", orb, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitX(orb, x + 30. * Cos(angle * bj_DEGTORAD))
    SetUnitY(orb, y + 30. * Sin(angle * bj_DEGTORAD))
    SetUnitFlyHeight(orb, 60., .0)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, hp)
    SaveInteger(udg_hash, h, 3, damage)
    SaveReal(udg_hash, h, 4, lifetime)
    SaveInteger(udg_hash, h, 5, lvl)
    SaveUnitHandle(udg_hash, h, 6, orb)
    SaveEffectHandle(udg_hash, h, 7, ef)
    SaveUnitHandle(udg_hash, h, 8, target)
    TimerStart(t, .03, true, function Trig_Ent_Creation_Move_Actions)
endfunction

function Trig_Ent_Creation_Conditions returns boolean
    return GetSpellAbilityId() == 'A0MQ'
endfunction

function InitTrig_Ent_Creation
    integer index = 0
    gg_trg_Ent_Creation = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ent_Creation, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ent_Creation, Condition(function Trig_Ent_Creation_Conditions))
    TriggerAddAction(gg_trg_Ent_Creation, function Trig_Ent_Creation_Actions)
endfunction
