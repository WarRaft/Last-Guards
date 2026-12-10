trigger gg_trg_Cold_Punishment = null

function Trig_Cold_Punishment_RefreshGroup_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit Picked = LoadUnitHandle(udg_hash, h, 1)
    group gdamage = LoadGroupHandle(udg_hash, h, 2)
    GroupRemoveUnit(gdamage, Picked)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Cold_Punishment_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    integer wait = LoadInteger(udg_hash, h, 3)
    real damage = LoadReal(udg_hash, h, 4)
    real x = LoadReal(udg_hash, h, 5)
    real y = LoadReal(udg_hash, h, 6)
    group gdamage = LoadGroupHandle(udg_hash, h, 7)
    real xt
    real yt
    real angle
    group g
    unit Picked
    player p
    integer lopa = 1
    unit dammi
    effect ef
    boolean destroy = false
    integer abilitylevel
    timer tPicked
    integer htPicked
    real time
    if GetUnitState(target, UNIT_STATE_LIFE) > .405 and wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 3, wait)
        g = CreateGroup()
        p = GetOwningPlayer(caster)
        xt = GetUnitX(target)
        yt = GetUnitY(target)
        angle = bj_RADTODEG * Atan2(yt - y, xt - x)
        x = x + 6. * Cos(angle * bj_DEGTORAD)
        y = y + 6. * Sin(angle * bj_DEGTORAD)
        SaveReal(udg_hash, h, 5, x)
        SaveReal(udg_hash, h, 6, y)
        loop
            exitwhen lopa > 5
            dammi = LoadUnitHandle(udg_hash, h, 9 + lopa)
            SetUnitPosition(dammi, x + 75. * Cos(lopa * 72 * bj_DEGTORAD), y + 75. * Sin(lopa * 72 * bj_DEGTORAD))
            dammi = null
            lopa = lopa + 1
        endloop
        GroupEnumUnitsInRange(g, x, y, 150., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' and IsUnitInGroup(Picked, gdamage) == false then
                abilitylevel = 2
                if Picked == target then
                    abilitylevel = 4
                    UnitDamageTarget(caster, Picked, GetUnitState(target, UNIT_STATE_MAX_LIFE) / 2.5 + damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    destroy = true
                endif
                if GetUnitAbilityLevel(Picked, 'B005') <= 0 or Picked == target then
                    UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 2.)
                    UnitAddAbility(dammi, 'A039')
                    SetUnitAbilityLevel(dammi, 'A039', abilitylevel)
                    IssueTargetOrderById(dammi, $D00CB, Picked)
                    dammi = null
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FrostNova\\FrostNovaTarget.mdl", Picked, "origin"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIob\\AIobSpecialArt.mdl", Picked, "origin"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratFrostMissile\\ZigguratFrostMissile.mdl", Picked, "chest"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FrostWyrmMissile\\FrostWyrmMissile.mdl", Picked, "chest"))
                    GroupAddUnit(gdamage, Picked)
                    tPicked = CreateTimer()
                    htPicked = GetHandleId(tPicked)
                    SaveUnitHandle(udg_hash, htPicked, 1, Picked)
                    SaveGroupHandle(udg_hash, htPicked, 2, gdamage)
                    time = 2.5
                    if IsUnitType(Picked, UNIT_TYPE_HERO) == false then
                        time = time * 2
                    endif
                    TimerStart(tPicked, time, false, function Trig_Cold_Punishment_RefreshGroup_Actions)
                    tPicked = null
                endif
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 7, gdamage)
    else
        destroy = true
    endif
    if destroy then
        lopa = 1
        loop
            exitwhen lopa > 5
            dammi = LoadUnitHandle(udg_hash, h, 9 + lopa)
            ef = LoadEffectHandle(udg_hash, h, $E + lopa)
            KillUnit(dammi)
            DestroyEffect(ef)
            dammi = null
            ef = null
            lopa = lopa + 1
        endloop
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Cold_Punishment_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - GetUnitY(caster), xt - GetUnitX(caster))
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = 500
    real damage = 300.
    integer lopa = 1
    unit dammi
    effect ef
    player p = GetOwningPlayer(caster)
    real xnew = x + 200. * Cos(angle * bj_DEGTORAD)
    real ynew = y + 200. * Sin(angle * bj_DEGTORAD)
    group gdamage = CreateGroup()
    loop
        exitwhen lopa > 5
        dammi = CreateUnit(p, 'h00U', xnew + 75. * Cos(lopa * 72 * bj_DEGTORAD), ynew + 75. * Sin(lopa * 72 * bj_DEGTORAD), angle)
        UnitAddAbility(dammi, 'Amrf')
        UnitRemoveAbility(dammi, 'Amrf')
        SetUnitFlyHeight(dammi, 100., .0)
        ef = AddSpecialEffectTarget("Abilities\\Weapons\\FrostWyrmMissile\\FrostWyrmMissile.mdl", dammi, "origin")
        SaveUnitHandle(udg_hash, h, 9 + lopa, dammi)
        SaveEffectHandle(udg_hash, h, $E + lopa, ef)
        dammi = null
        ef = null
        lopa = lopa + 1
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 2, target)
    SaveInteger(udg_hash, h, 3, wait)
    SaveReal(udg_hash, h, 4, damage)
    SaveReal(udg_hash, h, 5, xnew)
    SaveReal(udg_hash, h, 6, ynew)
    SaveGroupHandle(udg_hash, h, 7, gdamage)
    TimerStart(t, .03, true, function Trig_Cold_Punishment_Periodic_Actions)
endfunction

function Trig_Cold_Punishment_Conditions returns boolean
    return GetSpellAbilityId() == 'A04B'
endfunction

function InitTrig_Cold_Punishment
    integer index = 0
    gg_trg_Cold_Punishment = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Cold_Punishment, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Cold_Punishment, Condition(function Trig_Cold_Punishment_Conditions))
    TriggerAddAction(gg_trg_Cold_Punishment, function Trig_Cold_Punishment_Actions)
endfunction
