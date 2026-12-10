trigger gg_trg_Boulder_Throw = null

function Trig_Boulder_Throw_Move_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Boulder_Throw_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real damage
    real damage2
    integer wait = LoadInteger(udg_hash, h, 4)
    real angle
    unit stone
    effect ef
    integer anim = LoadInteger(udg_hash, h, 8)
    integer wait2 = LoadInteger(udg_hash, h, 9)
    real xt
    real yt
    integer lvl
    real bangle
    real speed
    player p
    group g
    unit Picked
    unit dammi
    unit array boulder
    integer i
    real dist
    unit dammief
    rect r
    if wait > 0 and wait2 == 33 then
        stone = LoadUnitHandle(udg_hash, h, 6)
        wait = wait - 1
        SaveInteger(udg_hash, h, 4, wait)
        anim = anim + $A
        if anim >= $AA then
            anim = 0
        endif
        SaveInteger(udg_hash, h, 8, anim)
        SetUnitFacing(stone, GetUnitFacing(stone) + 30.)
        SetUnitAnimationByIndex(stone, anim)
        if wait == 0 and wait2 == 33 then
            damage = LoadReal(udg_hash, h, 3)
            xt = LoadReal(udg_hash, h, $B)
            yt = LoadReal(udg_hash, h, $C)
            p = GetOwningPlayer(caster)
            lvl = GetUnitAbilityLevel(caster, 'A0MI')
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xt, yt, 250., null)
            dammief = CreateUnit(p, 'h00U', xt, yt, .0)
            SetUnitFlyHeight(dammief, 40., .0)
            SetUnitScale(dammief, 2., 2., 2.)
            UnitApplyTimedLife(dammief, 'BTLF', 2.)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", dammief, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\CannonTowerMissile\\CannonTowerMissile.mdl", dammief, "chest"))
            r = Rect(xt - 250., yt - 250., xt + 250., yt + 250.)
            EnumDestructablesInRect(r, null, function Trig_Boulder_Throw_Move_Dest_Actions)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, p) and Picked != null and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", Picked, "chest"))
                    dammi = CreateUnit(p, 'h00U', xt, yt, .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 1.)
                    UnitAddAbility(dammi, 'A0MJ')
                    SetUnitAbilityLevel(dammi, 'A0MJ', lvl)
                    IssueTargetOrderById(dammi, $D006B, Picked)
                    UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    dammi = null
                    angle = bj_RADTODEG * Atan2(GetUnitY(Picked) - yt, GetUnitX(Picked) - xt)
                    dist = SquareRoot((GetUnitX(Picked) - xt) * (GetUnitX(Picked) - xt) + (GetUnitY(Picked) - yt) * (GetUnitY(Picked) - yt))
                    MoveUnit(Picked, .4, 500. - dist, 625., angle, .0, false)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            RemoveUnit(stone)
            ef = LoadEffectHandle(udg_hash, h, 7)
            DestroyEffect(ef)
            ef = null
            p = null
            GroupClear(g)
            DestroyGroup(g)
            g = null
            RemoveRect(r)
            r = null
        endif
    endif
    if wait2 > 0 and wait <= 0 then
        wait2 = wait2 - 1
        SaveInteger(udg_hash, h, 9, wait2)
        anim = anim + $A
        if anim >= $AA then
            anim = 0
        endif
        SaveInteger(udg_hash, h, 8, anim)
        if wait2 == 32 then
            xt = LoadReal(udg_hash, h, $B)
            yt = LoadReal(udg_hash, h, $C)
            p = GetOwningPlayer(caster)
            i = 1
            loop
                exitwhen i >= $B
                if i >= 1 and i <= 7 then
                    bangle = 360. / 7 * i
                    speed = 225.
                endif
                if i >= 8 and i <= $A then
                    bangle = 360. / 3 * (i - 7)
                    speed = 100.
                endif
                boulder[i] = CreateUnit(p, 'h00E', xt, yt, bangle)
                ef = AddSpecialEffectTarget("Effects\\StoneSmall.mdl", boulder[i], "chest")
                SetUnitScale(boulder[i], 1.5, 1.5, 1.5)
                UnitAddAbility(boulder[i], 'Amrf')
                UnitRemoveAbility(boulder[i], 'Amrf')
                MoveUnit(boulder[i], 1., speed, .0, bangle, 500., true)
                SaveUnitHandle(udg_hash, h, $F + i, boulder[i])
                SaveEffectHandle(udg_hash, h, 30 + i, ef)
                ef = null
                boulder[i] = null
                i = i + 1
            endloop
        endif
        i = 1
        loop
            exitwhen i >= $B
            boulder[i] = LoadUnitHandle(udg_hash, h, $F + i)
            SetUnitFacing(boulder[i], GetUnitFacing(boulder[i]) + 30.)
            boulder[i] = null
            i = i + 1
        endloop
        if wait2 <= 0 then
            i = 1
            loop
                exitwhen i >= $B
                boulder[i] = LoadUnitHandle(udg_hash, h, $F + i)
                ef = LoadEffectHandle(udg_hash, h, 30 + i)
                DestroyEffect(ef)
                DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", GetUnitX(boulder[i]), GetUnitY(boulder[i])))
                RemoveUnit(boulder[i])
                ef = null
                boulder[i] = null
                i = i + 1
            endloop
            damage2 = LoadReal(udg_hash, h, $A)
            xt = LoadReal(udg_hash, h, $B)
            yt = LoadReal(udg_hash, h, $C)
            p = GetOwningPlayer(caster)
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xt, yt, 250., null)
            r = Rect(xt - 250., yt - 250., xt + 250., yt + 250.)
            EnumDestructablesInRect(r, null, function Trig_Boulder_Throw_Move_Dest_Actions)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", Picked, "chest"))
                    UnitDamageTarget(caster, Picked, damage2, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    StunUnitTimed(Picked, .5)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            RemoveRect(r)
            FlushChildHashtable(udg_hash, h)
            DestroyTimer(t)
        endif
    endif
endfunction

function Trig_Boulder_Throw_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    integer lvl = GetUnitAbilityLevel(caster, 'A0MI')
    real damage = 35. * lvl + GetHeroStr(caster, true) * (.3 + .2 * lvl)
    real damage2 = 20. * lvl
    real time = dist / 800.
    integer time2 = 33
    real height = dist / 2
    unit stone = CreateUnit(GetOwningPlayer(caster), 'h00E', x, y, angle)
    effect ef = AddSpecialEffectTarget("Effects\\RockV4.mdl", stone, "chest")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    if dist < 50. then
        time = 1.
        angle = GetUnitFacing(caster)
        dist = 100.
        height = dist / 2
        time = dist / 800.
    endif
    SetUnitX(stone, x + 50. * Cos((angle - 30.) * bj_DEGTORAD))
    SetUnitY(stone, y + 50. * Sin((angle - 30.) * bj_DEGTORAD))
    SetUnitScale(stone, 1.7, 1.7, 1.7)
    SetUnitFlyHeight(stone, 40., .0)
    MoveUnit(stone, time, 800., .0, angle, height, true)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 3, damage)
    SaveInteger(udg_hash, h, 4, R2I(time / .03))
    SaveReal(udg_hash, h, 5, angle)
    SaveUnitHandle(udg_hash, h, 6, stone)
    SaveEffectHandle(udg_hash, h, 7, ef)
    SaveInteger(udg_hash, h, 8, 1)
    SaveInteger(udg_hash, h, 9, time2)
    SaveReal(udg_hash, h, $A, damage2)
    SaveReal(udg_hash, h, $B, xt)
    SaveReal(udg_hash, h, $C, yt)
    TimerStart(t, .03, true, function Trig_Boulder_Throw_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Boulder_Throw_Conditions returns boolean
    return GetSpellAbilityId() == 'A0MI'
endfunction

function InitTrig_Boulder_Throw
    integer index = 0
    gg_trg_Boulder_Throw = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Boulder_Throw, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Boulder_Throw, Condition(function Trig_Boulder_Throw_Conditions))
    TriggerAddAction(gg_trg_Boulder_Throw, function Trig_Boulder_Throw_Actions)
endfunction
