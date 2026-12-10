trigger gg_trg_Dissection = null

function IsPointInRect takes real px, real py, real cx, real cy, real ax, real ay, real bx, real by returns boolean
    real dot1 = (px - cx) * (ax - cx) + (py - cy) * (ay - cy)
    real dot2 = (ax - cx) * (ax - cx) + (ay - cy) * (ay - cy)
    real dot3 = (px - cx) * (bx - cx) + (py - cy) * (by - cy)
    real dot4 = (bx - cx) * (bx - cx) + (by - cy) * (by - cy)
    return dot1 >= 0 and dot1 <= dot2 and dot3 >= 0 and dot3 <= dot4
endfunction

function Trig_Dissection_Periodic_Damage_Target_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit Picked = LoadUnitHandle(udg_hash, h, 1)
    unit caster = LoadUnitHandle(udg_hash, h, 2)
    real periodicdamage = LoadReal(udg_hash, h, 3)
    integer wait = LoadInteger(udg_hash, h, 4)
    if wait > 0 and GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and GetUnitAbilityLevel(Picked, 'B02W') > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 4, wait)
        UnitDamageTarget(caster, Picked, periodicdamage / 40, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        if wait == 30 or wait == 20 or wait == $A then
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodMortarTeam.mdl", Picked, "origin"))
        endif
    else
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function Trig_Dissection_Periodic_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    real xt = LoadReal(udg_hash, h, 2)
    real yt = LoadReal(udg_hash, h, 3)
    real angle = LoadReal(udg_hash, h, 4)
    real xnext = xc + 400. * Cos(angle * bj_DEGTORAD)
    real ynext = yc + 400. * Sin(angle * bj_DEGTORAD)
    real damage = LoadReal(udg_hash, h, 5)
    group gdamage = LoadGroupHandle(udg_hash, h, 6)
    boolean pravo = LoadBoolean(udg_hash, h, 9)
    boolean first = LoadBoolean(udg_hash, h, $A)
    integer jumps = LoadInteger(udg_hash, h, $B)
    real periodicdamage = LoadReal(udg_hash, h, $C)
    real xcenter = (xnext + xc) / 2
    real ycenter = (ynext + yc) / 2
    real radius
    group g = CreateGroup()
    unit Picked
    unit dammi
    timer tPicked
    integer hPicked
    boolean lastslash
    real cx
    real cy
    real ax
    real ay
    real bx
    real by
    player p = GetOwningPlayer(caster)
    jumps = jumps - 1
    SaveInteger(udg_hash, h, $B, jumps)
    if first then
        xnext = xc + 200. * Cos(angle * bj_DEGTORAD)
        ynext = yc + 200. * Sin(angle * bj_DEGTORAD)
        xcenter = (xnext + xc) / 2
        ycenter = (ynext + yc) / 2
        first = false
        SaveBoolean(udg_hash, h, $A, first)
    endif
    if jumps <= 0 then
        lastslash = true
    endif
    if jumps > 0 then
        lastslash = false
        if not (xnext > -5. and xnext < 5. and ynext > -5. and ynext < 5.) then
            SetUnitPosition(caster, xnext, ynext)
        endif
        if GetRandomInt(1, 2) == 1 then
            SetUnitAnimationByIndex(caster, 8)
        else
            SetUnitAnimationByIndex(caster, 2)
        endif
        radius = SquareRoot((xnext - xc) * (xnext - xc) + (ynext - yc) * (ynext - yc)) / 2 + 200.
        cx = xc + 200. * Cos((angle + 90.) * bj_DEGTORAD)
        cy = yc + 200. * Sin((angle + 90.) * bj_DEGTORAD)
        ax = xc + 200. * Cos((angle - 90.) * bj_DEGTORAD)
        ay = yc + 200. * Sin((angle - 90.) * bj_DEGTORAD)
        bx = xnext + 200. * Cos((angle + 90.) * bj_DEGTORAD)
        by = ynext + 200. * Sin((angle + 90.) * bj_DEGTORAD)
        if pravo then
            angle = angle + 120.
            SaveBoolean(udg_hash, h, 9, false)
        else
            angle = angle - 120.
            SaveBoolean(udg_hash, h, 9, true)
        endif
        SaveReal(udg_hash, h, 4, angle)
        SaveGroupHandle(udg_hash, h, 6, gdamage)
    endif
    if lastslash then
        cx = -11000.
        cy = -11000.
        ax = -10000.
        ay = 5000.
        bx = 6000.
        by = -11000.
        GroupEnumUnitsInRange(g, xt, yt, 175., null)
    else
        GroupEnumUnitsInRange(g, xcenter, ycenter, radius, null)
    endif
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' and IsPointInRect(GetUnitX(Picked), GetUnitY(Picked), cx, cy, ax, ay, bx, by) then
            GroupAddUnit(gdamage, Picked)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Stampede\\StampedeMissileDeath.mdl", Picked, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", Picked, "chest"))
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0G1')
            SetUnitAbilityLevel(dammi, 'A0G1', R2I(5 - (4 * GetUnitState(Picked, UNIT_STATE_LIFE) - .1) / GetUnitState(Picked, UNIT_STATE_MAX_LIFE)))
            IssueTargetOrderById(dammi, $D006B, Picked)
            dammi = null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 then
                tPicked = CreateTimer()
                hPicked = GetHandleId(tPicked)
                SaveUnitHandle(udg_hash, hPicked, 1, Picked)
                SaveUnitHandle(udg_hash, hPicked, 2, caster)
                SaveReal(udg_hash, hPicked, 3, periodicdamage * (.6 + .4 * GetUnitAbilityLevel(dammi, 'A0G1')))
                SaveInteger(udg_hash, hPicked, 4, 40)
                TimerStart(tPicked, .1, true, function Trig_Dissection_Periodic_Damage_Target_Actions)
                tPicked = null
            endif
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    if jumps <= 0 then
        PauseUnit(caster, false)
        SetUnitInvulnerable(caster, false)
        SetUnitPathing(caster, true)
        SetUnitAnimation(caster, "stand")
        SetUnitTimeScale(caster, 1.)
        SetUnitTurnSpeed(caster, .6)
        SetUnitPosition(caster, xt, yt)
        DestroyEffect(LoadEffectHandle(udg_hash, h, 7))
        DestroyEffect(LoadEffectHandle(udg_hash, h, 8))
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Dissection_Actions
    unit caster = GetSpellAbilityUnit()
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    real xt
    real yt
    real dist
    real angle
    integer lvl = GetUnitAbilityLevel(caster, 'A0FG')
    real damage = -5. + 40. * lvl
    real periodicdamage = 4. + 16. * lvl
    group gdamage = CreateGroup()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit target = GetSpellTargetUnit()
    location loc
    effect ef
    integer jumps
    if target != null then
        xt = GetUnitX(target)
        yt = GetUnitY(target)
    else
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
    endif
    angle = bj_RADTODEG * Atan2(yt - yc, xt - xc) - 60.
    dist = SquareRoot((xt - xc) * (xt - xc) + (yt - yc) * (yt - yc))
    jumps = R2I(dist / 200.)
    SetUnitInvulnerable(caster, true)
    SetUnitPathing(caster, false)
    SetUnitAnimationByIndex(caster, 2)
    SetUnitTimeScale(caster, 13.33)
    SetUnitTurnSpeed(caster, 3.)
    if GetRandomInt(1, 2) == 1 then
        SetUnitAnimationByIndex(caster, 8)
    else
        SetUnitAnimationByIndex(caster, 2)
    endif
    ef = AddSpecialEffectTarget("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile_mini.mdl", caster, "weapon")
    SaveEffectHandle(udg_hash, h, 7, ef)
    ef = AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratMissile\\ZigguratMissile.mdl", caster, "weapon")
    SaveEffectHandle(udg_hash, h, 8, ef)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, xt)
    SaveReal(udg_hash, h, 3, yt)
    SaveReal(udg_hash, h, 4, angle)
    SaveReal(udg_hash, h, 5, damage)
    SaveGroupHandle(udg_hash, h, 6, gdamage)
    SaveBoolean(udg_hash, h, 9, true)
    SaveBoolean(udg_hash, h, $A, true)
    SaveInteger(udg_hash, h, $B, jumps + 1)
    SaveReal(udg_hash, h, $C, periodicdamage)
    UnitPeriodicPostionMove(caster, .02, jumps * .075)
    TimerStart(t, .075, true, function Trig_Dissection_Periodic_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Dissection_Conditions returns boolean
    return GetSpellAbilityId() == 'A0FG'
endfunction

function InitTrig_Dissection
    integer index = 0
    gg_trg_Dissection = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Dissection, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Dissection, Condition(function Trig_Dissection_Conditions))
    TriggerAddAction(gg_trg_Dissection, function Trig_Dissection_Actions)
endfunction
