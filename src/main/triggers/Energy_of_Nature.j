trigger gg_trg_Energy_of_Nature = null

function Trig_Energy_of_Nature_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real damage
    real heal
    integer wait = LoadInteger(udg_hash, h, 4)
    unit orb = LoadUnitHandle(udg_hash, h, 6)
    effect ef
    real xt
    real yt
    player p
    group g
    unit Picked
    unit dammi
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 4, wait)
    else
        damage = LoadReal(udg_hash, h, 2)
        heal = LoadReal(udg_hash, h, 3)
        xt = LoadReal(udg_hash, h, $B)
        yt = LoadReal(udg_hash, h, $C)
        p = GetOwningPlayer(caster)
        g = CreateGroup()
        GroupEnumUnitsInRange(g, xt, yt, 270., null)
        DestroyEffect(AddSpecialEffect("Effects\\AncientExplode.mdx", xt, yt))
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                DestroyEffect(AddSpecialEffectTarget("Effects\\SoulshotC-gradeTarget.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\naturebeam.mdl", Picked, "chest"))
                dammi = CreateUnit(p, 'h00U', xt, yt, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0MO')
                IssueTargetOrderById(dammi, $D00CB, Picked)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = null
            endif
            if IsUnitAlly(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                DestroyEffect(AddSpecialEffectTarget("Effects\\Healing Touch.mdl", Picked, "origin"))
                SetUnitState(Picked, UNIT_STATE_LIFE, GetUnitState(Picked, UNIT_STATE_LIFE) + heal)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SetUnitScale(orb, .1, .1, .1)
        KillUnit(orb)
        ShowUnit(orb, false)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        GroupClear(g)
        DestroyGroup(g)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function Trig_Energy_of_Nature_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    integer lvl = GetUnitAbilityLevel(caster, 'A0MN')
    real damage = $A + 25 * lvl + GetHeroInt(caster, true) * (.2 + .3 * lvl)
    real heal = 75. + 50 * lvl
    real time = dist / 600.
    real height = dist / 4 + 75.
    unit orb = CreateUnit(GetOwningPlayer(caster), 'h00E', x, y, angle)
    effect ef = AddSpecialEffectTarget("Effects\\Power_Orb.mdl", orb, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    if dist < 50. then
        dist = 50.
        time = .07
        angle = GetUnitFacing(caster)
        height = dist / 4 + 100.
    endif
    SetUnitX(orb, x + 50. * Cos(angle * bj_DEGTORAD))
    SetUnitY(orb, y + 50. * Sin(angle * bj_DEGTORAD))
    SetUnitTimeScale(orb, 1.5)
    SetUnitFlyHeight(orb, 100., .0)
    MoveUnit(orb, time, 600., .0, angle, height, true)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, damage)
    SaveReal(udg_hash, h, 3, heal)
    SaveInteger(udg_hash, h, 4, R2I(time / .03))
    SaveUnitHandle(udg_hash, h, 6, orb)
    SaveEffectHandle(udg_hash, h, 7, ef)
    SaveReal(udg_hash, h, $B, xt)
    SaveReal(udg_hash, h, $C, yt)
    TimerStart(t, .03, true, function Trig_Energy_of_Nature_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Energy_of_Nature_Conditions returns boolean
    return GetSpellAbilityId() == 'A0MN'
endfunction

function InitTrig_Energy_of_Nature
    integer index = 0
    gg_trg_Energy_of_Nature = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Energy_of_Nature, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Energy_of_Nature, Condition(function Trig_Energy_of_Nature_Conditions))
    TriggerAddAction(gg_trg_Energy_of_Nature, function Trig_Energy_of_Nature_Actions)
endfunction
