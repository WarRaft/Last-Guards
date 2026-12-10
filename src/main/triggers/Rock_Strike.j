trigger gg_trg_Rock_Strike = null

function Trig_Rock_Strike_Move_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Rock_Strike_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage = LoadGroupHandle(udg_hash, h, 2)
    integer wait = LoadInteger(udg_hash, h, 3)
    integer wait2 = LoadInteger(udg_hash, h, 4)
    integer anim = LoadInteger(udg_hash, h, 6)
    real damage
    real damage2
    real angle
    real angle2
    real angle3
    unit stone
    effect ef
    real x
    real y
    real xt
    real yt
    player p
    group g
    unit Picked
    real dist
    unit dammief
    rect r
    real stuntime
    if wait > 0 and wait2 == 44 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 3, wait)
        if wait == 0 and wait2 == 44 then
            damage = LoadReal(udg_hash, h, 9)
            xt = LoadReal(udg_hash, h, $B)
            yt = LoadReal(udg_hash, h, $C)
            stuntime = LoadReal(udg_hash, h, $F)
            angle = LoadReal(udg_hash, h, 5)
            p = GetOwningPlayer(caster)
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xt, yt, 175., null)
            SetUnitTimeScale(caster, 1.)
            dammief = CreateUnit(p, 'h00U', xt, yt, .0)
            SetUnitScale(dammief, 1.3, 1.3, 1.3)
            UnitApplyTimedLife(dammief, 'BTLF', 4.)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl", xt, yt))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", dammief, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\CannonTowerMissile\\CannonTowerMissile.mdl", dammief, "chest"))
            DestroyEffectWithWait(AddSpecialEffect("Abilities\\Spells\\Orc\\EarthQuake\\EarthQuakeTarget.mdl", xt, yt), 2.)
            r = Rect(xt - 175., yt - 175., xt + 175., yt + 175.)
            EnumDestructablesInRect(r, null, function Trig_Rock_Strike_Move_Dest_Actions)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", Picked, "chest"))
                    UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    StunUnitTimed(Picked, stuntime)
                    angle2 = bj_RADTODEG * Atan2(GetUnitY(Picked) - yt, GetUnitX(Picked) - xt)
                    dist = SquareRoot((GetUnitX(Picked) - xt) * (GetUnitX(Picked) - xt) + (GetUnitY(Picked) - yt) * (GetUnitY(Picked) - yt))
                    MoveUnit(Picked, .5, (600. - dist * 1.5) / 2, 100., angle, .0, true)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            stone = CreateUnit(p, 'h00E', xt, yt, angle)
            ef = AddSpecialEffectTarget("Effects\\RockV4.mdl", stone, "chest")
            SaveUnitHandle(udg_hash, h, $D, stone)
            SaveEffectHandle(udg_hash, h, $E, ef)
            SetUnitScale(stone, 2.2, 2.2, 2.2)
            SetUnitFlyHeight(stone, 50., .0)
            MoveUnit(stone, 1.32, 800., .0, angle, .0, true)
            p = null
            GroupClear(g)
            DestroyGroup(g)
            g = null
            RemoveRect(r)
            r = null
            stone = null
            ef = null
        endif
    endif
    if wait2 > 0 and wait <= 0 then
        wait2 = wait2 - 1
        SaveInteger(udg_hash, h, 4, wait2)
        anim = LoadInteger(udg_hash, h, 6)
        anim = anim + $F
        if anim >= $AA then
            anim = 0
        endif
        stone = LoadUnitHandle(udg_hash, h, $D)
        SetUnitAnimationByIndex(stone, anim)
        SaveInteger(udg_hash, h, 6, anim)
        damage2 = LoadReal(udg_hash, h, $A)
        angle = LoadReal(udg_hash, h, 5)
        stuntime = LoadReal(udg_hash, h, $F)
        p = GetOwningPlayer(caster)
        g = CreateGroup()
        x = GetUnitX(stone)
        y = GetUnitY(stone)
        GroupEnumUnitsInRange(g, x, y, 175., null)
        DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", x, y))
        r = Rect(x - 175., y - 175., x + 175., y + 175.)
        EnumDestructablesInRect(r, null, function Trig_Rock_Strike_Move_Dest_Actions)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", Picked, "chest"))
                UnitDamageTarget(caster, Picked, damage2, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                StunUnitTimed(Picked, stuntime)
                angle2 = bj_RADTODEG * Atan2(GetUnitY(Picked) - y, GetUnitX(Picked) - x)
                dist = SquareRoot((GetUnitX(Picked) - x) * (GetUnitX(Picked) - x) + (GetUnitY(Picked) - y) * (GetUnitY(Picked) - y))
                angle3 = Atan2(y - GetUnitY(Picked), x - GetUnitX(Picked)) * bj_RADTODEG + 360.
                if angle3 <= angle + 210. and angle3 >= angle + 180. then
                    angle2 = angle2 + 45.
                endif
                if angle3 <= angle + 180. and angle3 >= angle + 150. then
                    angle2 = angle2 - 45.
                endif
                MoveUnit(Picked, .5, 700. - dist, 100., angle2, .0, true)
                GroupAddUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        GroupClear(g)
        DestroyGroup(g)
        g = null
        RemoveRect(r)
        r = null
        stone = null
        SaveGroupHandle(udg_hash, h, 2, gdamage)
        if wait2 <= 0 then
            stone = LoadUnitHandle(udg_hash, h, $D)
            ef = LoadEffectHandle(udg_hash, h, $E)
            DestroyEffect(ef)
            DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", x, y))
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Volcano\\VolcanoDeath.mdl", x, y))
            RemoveUnit(stone)
            FlushChildHashtable(udg_hash, h)
            DestroyTimer(t)
        endif
        GroupClear(g)
        DestroyGroup(g)
        RemoveRect(r)
    endif
endfunction

function Trig_Rock_Strike_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    location loc
    real xt
    real yt
    unit target = GetSpellTargetUnit()
    real angle
    integer lvl = GetUnitAbilityLevel(caster, 'A0MM')
    real damage = 5. + 135. * lvl
    real damage2 = 15. + 115. * lvl
    real stuntime = .75 + .25 * lvl
    integer wait = 6
    integer wait2 = 44
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    group gdamage = CreateGroup()
    if target != null then
        xt = GetUnitX(target)
        yt = GetUnitY(target)
    else
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
        RemoveLocation(loc)
    endif
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    xt = x + 100. * Cos(angle * bj_DEGTORAD)
    yt = y + 100. * Sin(angle * bj_DEGTORAD)
    SetUnitTimeScale(caster, 2.)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveInteger(udg_hash, h, 3, wait)
    SaveInteger(udg_hash, h, 4, wait2)
    SaveReal(udg_hash, h, 5, angle)
    SaveInteger(udg_hash, h, 6, 0)
    SaveInteger(udg_hash, h, 8, 1)
    SaveReal(udg_hash, h, 9, damage)
    SaveReal(udg_hash, h, $A, damage2)
    SaveReal(udg_hash, h, $B, xt)
    SaveReal(udg_hash, h, $C, yt)
    SaveReal(udg_hash, h, $F, stuntime)
    TimerStart(t, .03, true, function Trig_Rock_Strike_Move_Actions)
endfunction

function Trig_Rock_Strike_Conditions returns boolean
    return GetSpellAbilityId() == 'A0MM'
endfunction

function InitTrig_Rock_Strike
    integer index = 0
    gg_trg_Rock_Strike = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Rock_Strike, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Rock_Strike, Condition(function Trig_Rock_Strike_Conditions))
    TriggerAddAction(gg_trg_Rock_Strike, function Trig_Rock_Strike_Actions)
endfunction
