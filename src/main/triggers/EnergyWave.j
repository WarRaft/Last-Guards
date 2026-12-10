trigger gg_trg_EnergyWave = null

function RemoveUnitAttack_End
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    effect ef = LoadEffectHandle(udg_hash, h, 2)
    UnitRemoveAbility(target, 'A0PL')
    DestroyEffect(ef)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function RemoveUnitAttack takes unit target, real time
    timer t
    integer h
    effect ef
    real newtime
    if LoadTimerHandle(udg_hash, GetHandleId(target), $A4) == null then
        t = CreateTimer()
        h = GetHandleId(t)
        ef = AddSpecialEffectTarget("Effects\\NoAttack.mdx", target, "overhead")
        UnitAddAbility(target, 'A0PL')
        SaveUnitHandle(udg_hash, h, 1, target)
        SaveEffectHandle(udg_hash, h, 2, ef)
        SaveTimerHandle(udg_hash, GetHandleId(target), $A4, t)
        newtime = time
    else
        t = LoadTimerHandle(udg_hash, GetHandleId(target), $A4)
        if time > TimerGetRemaining(t) then
            newtime = time
        else
            newtime = TimerGetRemaining(t)
        endif
    endif
    TimerStart(t, newtime, false, function RemoveUnitAttack_End)
endfunction

function Trig_EnergyWave_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 20)
    integer count = LoadInteger(udg_hash, h, 21)
    real mana = LoadReal(udg_hash, h, 22)
    integer check = LoadInteger(udg_hash, h, 23)
    integer lvl = LoadInteger(udg_hash, h, 26)
    group gdamage = LoadGroupHandle(udg_hash, h, 25)
    real manamax = LoadReal(udg_hash, h, 27)
    real time = LoadReal(udg_hash, h, 28)
    player p = GetOwningPlayer(caster)
    unit arrow
    real ax
    real ay
    real face
    integer lop = 0
    effect ef
    real angle
    unit dammi
    group g = CreateGroup()
    unit Picked
    if check < 47 then
        check = check + 1
        SaveInteger(udg_hash, h, 23, check)
        loop
            exitwhen lop >= count
            arrow = LoadUnitHandle(udg_hash, h, lop)
            face = GetUnitFacing(arrow)
            ax = GetUnitX(arrow) + 17. * Cos(face * bj_DEGTORAD)
            ay = GetUnitY(arrow) + 17. * Sin(face * bj_DEGTORAD)
            if IsTerrainPathable(ax, ay, PATHING_TYPE_FLYABILITY) == false then
                SetUnitPosition(arrow, ax, ay)
                GroupEnumUnitsInRange(g, ax, ay, 100., null)
                loop
                    Picked = FirstOfGroup(g)
                    exitwhen Picked == null
                    if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h000' then
                        GroupAddUnit(gdamage, Picked)
                        dammi = CreateUnit(p, 'h00U', ax, ay, .0)
                        UnitApplyTimedLife(dammi, 'BTLF', .34)
                        UnitAddAbility(dammi, 'A0PK')
                        SetUnitAbilityLevel(dammi, 'A0PK', lvl)
                        IssueTargetOrderById(dammi, $D02BC, Picked)
                        RemoveUnitAttack(Picked, time)
                        angle = bj_RADTODEG * Atan2(GetUnitY(Picked) - GetUnitY(arrow), GetUnitX(Picked) - GetUnitX(arrow))
                        MoveUnit(Picked, 1.5, 200., 100., angle, .0, true)
                    endif
                    if IsUnitAlly(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h000' then
                        GroupAddUnit(gdamage, Picked)
                        SetUnitState(Picked, UNIT_STATE_MANA, GetUnitState(Picked, UNIT_STATE_MANA) + mana + GetUnitState(Picked, UNIT_STATE_MAX_MANA) * manamax)
                        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl", Picked, "origin"))
                    endif
                    GroupRemoveUnit(g, Picked)
                endloop
                Picked = null
            endif
            arrow = null
            lop = lop + 1
        endloop
    else
        loop
            exitwhen lop >= count
            arrow = LoadUnitHandle(udg_hash, h, lop)
            ef = LoadEffectHandle(udg_hash, h, $A + lop)
            KillUnit(arrow)
            DestroyEffect(ef)
            arrow = null
            ef = null
            lop = lop + 1
        endloop
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_EnergyWave_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real tx
    real ty
    location loc
    real angle
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0PJ')
    integer count = lvl + 2
    integer lop = 0
    real mana = 50 * lvl
    real manamax = .05 * lvl
    real time = 1. + .75 * lvl
    unit arrow
    integer check = 0
    effect ef
    group gdamage = CreateGroup()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    boolean perekluchatelangle = false
    integer counterangle = 0
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    if target == caster then
        angle = GetUnitFacing(caster)
    endif
    if count - count / 2 * 2 == 0 then
        angle = angle + 6.
    endif
    loop
        exitwhen lop >= count
        if perekluchatelangle then
            perekluchatelangle = false
            angle = angle - counterangle * 12.
        else
            perekluchatelangle = true
            angle = angle + counterangle * 12.
        endif
        arrow = CreateUnit(p, 'h00U', x, y, angle)
        SetUnitScale(arrow, 1.2, 1.2, 1.2)
        UnitAddAbility(arrow, 'Amrf')
        UnitRemoveAbility(arrow, 'Amrf')
        SetUnitFlyHeight(arrow, 10., .0)
        ef = AddSpecialEffectTarget("Abilities\\Weapons\\WingedSerpentMissile\\WingedSerpentMissile.mdl", arrow, "chest")
        SaveUnitHandle(udg_hash, h, lop, arrow)
        SaveEffectHandle(udg_hash, h, $A + lop, ef)
        arrow = null
        ef = null
        lop = lop + 1
        counterangle = counterangle + 1
    endloop
    SaveUnitHandle(udg_hash, h, 20, caster)
    SaveInteger(udg_hash, h, 21, count)
    SaveReal(udg_hash, h, 22, mana)
    SaveInteger(udg_hash, h, 23, check)
    SaveGroupHandle(udg_hash, h, 25, gdamage)
    SaveInteger(udg_hash, h, 26, lvl)
    SaveReal(udg_hash, h, 27, manamax)
    SaveReal(udg_hash, h, 28, time)
    TimerStart(t, .04, true, function Trig_EnergyWave_periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_EnergyWave_Conditions returns boolean
    return GetSpellAbilityId() == 'A0PJ'
endfunction

function InitTrig_EnergyWave
    integer index = 0
    gg_trg_EnergyWave = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_EnergyWave, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_EnergyWave, Condition(function Trig_EnergyWave_Conditions))
    TriggerAddAction(gg_trg_EnergyWave, function Trig_EnergyWave_Actions)
endfunction
