trigger gg_trg_Black_Hole = null

function Trig_Black_Hole_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real damage = LoadReal(udg_hash, h, 2)
    unit dammi = LoadUnitHandle(udg_hash, h, 3)
    integer wait = LoadInteger(udg_hash, h, 5)
    group gdamage = LoadGroupHandle(udg_hash, h, 6)
    real angledammi = LoadReal(udg_hash, h, 7)
    real xstart = LoadReal(udg_hash, h, 8)
    real ystart = LoadReal(udg_hash, h, 9)
    real periodicdamage = LoadReal(udg_hash, h, 35)
    effect ef
    group g = CreateGroup()
    real x = GetUnitX(dammi)
    real y = GetUnitY(dammi)
    real xt
    real yt
    real xt2
    real yt2
    real xdammi
    real ydammi
    real dist
    real angle
    player p = GetOwningPlayer(dammi)
    unit Picked
    integer lopa = 0
    unit dammief
    if wait >= 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        angledammi = angledammi + 5.5
        SaveReal(udg_hash, h, 7, angledammi)
        loop
            exitwhen lopa > $A
            dammief = LoadUnitHandle(udg_hash, h, lopa + $A)
            if IsTerrainPathable(xstart + 500. * Cos((angledammi + 36. * lopa) * bj_DEGTORAD), ystart + 500. * Sin((angledammi + 36. * lopa) * bj_DEGTORAD), PATHING_TYPE_FLYABILITY) == false then
                SetUnitPosition(dammief, xstart + 500. * Cos((angledammi + 36. * lopa) * bj_DEGTORAD), ystart + 500. * Sin((angledammi + 36. * lopa) * bj_DEGTORAD))
            endif
            SetUnitFacing(dammief, angledammi + 90.)
            dammief = null
            lopa = lopa + 1
        endloop
        xdammi = xstart + 50. * Cos(angledammi * bj_DEGTORAD)
        ydammi = ystart + 50. * Sin(angledammi * bj_DEGTORAD)
        if IsTerrainPathable(xdammi, ydammi, PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(dammi, xdammi, ydammi)
        endif
        GroupEnumUnitsInRange(g, x, y, 500., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, udg_PortalCastersMagi) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, udg_PortalCastersMagi) == false and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                xt = GetUnitX(Picked)
                yt = GetUnitY(Picked)
                dist = SquareRoot((xt - xstart) * (xt - xstart) + (yt - ystart) * (yt - ystart))
                angle = bj_RADTODEG * Atan2(ystart - yt, xstart - xt)
                xt2 = xt + (1.5 + (500 - dist) / $96) * Cos(angle * bj_DEGTORAD)
                yt2 = yt + (1.5 + (500 - dist) / $96) * Sin(angle * bj_DEGTORAD)
                if IsTerrainPathable(xt2, yt2, PATHING_TYPE_FLYABILITY) == false and dist > 50 then
                    SetUnitX(Picked, xt2)
                    SetUnitY(Picked, yt2)
                endif
                if dist < 'd' and IsUnitInGroup(Picked, gdamage) == false then
                    UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    StunUnitTimed(Picked, 3.25)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl", Picked, "chest"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\CarrionSwarm\\CarrionSwarmDamage.mdl", Picked, "chest"))
                    GroupAddUnit(gdamage, Picked)
                endif
                if dist < 'd' then
                    UnitDamageTarget(caster, Picked, periodicdamage * .03, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                endif
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 6, gdamage)
    else
        if wait == -1 then
            ef = LoadEffectHandle(udg_hash, h, 4)
            DestroyEffect(ef)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl", dammi, "origin"))
            lopa = 0
            loop
                exitwhen lopa > $A
                dammief = LoadUnitHandle(udg_hash, h, lopa + $A)
                ef = LoadEffectHandle(udg_hash, h, lopa + 20)
                DestroyEffect(ef)
                RemoveUnit(dammief)
                dammief = null
                ef = null
                lopa = lopa + 1
            endloop
        endif
        if wait >= -66 then
            wait = wait - 1
            SaveInteger(udg_hash, h, 5, wait)
        else
            FlushChildHashtable(udg_hash, h)
            DestroyTimer(t)
            GroupClear(gdamage)
            DestroyGroup(gdamage)
            RemoveUnit(dammi)
        endif
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Black_Hole_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real damage = 500.
    real periodicdamage = 150.
    integer wait = R2I($A / .03)
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', x + 50., y + 50., 270.)
    real angledammi = 270.
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DarkSummoning\\DarkSummonMissile.mdl", dammi, "chest")
    group gdamage = CreateGroup()
    unit dammief
    effect dammieffect
    integer lopa = 0
    loop
        exitwhen lopa > $A
        dammief = CreateUnit(GetOwningPlayer(caster), 'h00U', x + 500. * Cos(36. * lopa * bj_DEGTORAD), y + 500. * Sin(36. * lopa * bj_DEGTORAD), 36. * lopa + 90.)
        dammieffect = AddSpecialEffectTarget("Effects\\DarkVortex2.mdl", dammief, "chest")
        SetUnitScale(dammief, 1.5, 1.5, 1.5)
        SaveUnitHandle(udg_hash, h, $A + lopa, dammief)
        SaveEffectHandle(udg_hash, h, 20 + lopa, dammieffect)
        dammief = null
        dammieffect = null
        lopa = lopa + 1
    endloop
    UnitAddAbility(dammi, 'Amrf')
    UnitRemoveAbility(dammi, 'Amrf')
    SetUnitFlyHeight(dammi, 200., .0)
    SetUnitScale(dammi, 2., 2., 2.)
    SetUnitTimeScale(dammi, 2.)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, damage)
    SaveUnitHandle(udg_hash, h, 3, dammi)
    SaveEffectHandle(udg_hash, h, 4, ef)
    SaveInteger(udg_hash, h, 5, wait)
    SaveGroupHandle(udg_hash, h, 6, gdamage)
    SaveReal(udg_hash, h, 7, angledammi)
    SaveReal(udg_hash, h, 8, x)
    SaveReal(udg_hash, h, 9, y)
    SaveReal(udg_hash, h, 35, periodicdamage)
    TimerStart(t, .03, true, function Trig_Black_Hole_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Black_Hole_Conditions returns boolean
    return GetSpellAbilityId() == 'A0HA'
endfunction

function InitTrig_Black_Hole
    integer index = 0
    gg_trg_Black_Hole = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Black_Hole, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Black_Hole, Condition(function Trig_Black_Hole_Conditions))
    TriggerAddAction(gg_trg_Black_Hole, function Trig_Black_Hole_Actions)
endfunction
