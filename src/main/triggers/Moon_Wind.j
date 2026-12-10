trigger gg_trg_Moon_Wind = null

function Trig_Moon_Wind_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gheal = LoadGroupHandle(udg_hash, h, 2)
    integer adddamage
    integer addas = LoadInteger(udg_hash, h, 4)
    integer addint = LoadInteger(udg_hash, h, 5)
    integer addagi = LoadInteger(udg_hash, h, 6)
    integer addregen = LoadInteger(udg_hash, h, 7)
    integer wait = LoadInteger(udg_hash, h, 9)
    real x = LoadReal(udg_hash, h, $C)
    real y = LoadReal(udg_hash, h, $D)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    group g2 = CreateGroup()
    group g3 = CreateGroup()
    unit Picked
    unit dammi
    unit dammief
    effect dammieffect
    integer lopa = 0
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 9, wait)
        GroupEnumUnitsInRange(g, x, y, 450., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitAlly(Picked, p) or GetOwningPlayer(Picked) == Player($D) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(g2, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        Picked = null
        GroupClear(g)
        DestroyGroup(g)
        g = null
        GroupAddGroup(gheal, g3)
        loop
            Picked = FirstOfGroup(g3)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, g2) == false then
                GroupRemoveUnit(gheal, Picked)
                SetUnitLifeAndManaRegeneration(Picked, "life", -addregen)
                SetAttackSpeedAbilityLevel(Picked, -addas)
                if IsUnitType(Picked, UNIT_TYPE_HERO) then
                    SetHeroAgi(Picked, GetHeroAgi(Picked, false) - addagi, true)
                    SetHeroInt(Picked, GetHeroInt(Picked, false) - addint, true)
                endif
                if Picked == caster and LoadBoolean(udg_hash, h, $E) then
                    SetUnitLifeAndManaRegeneration(Picked, "life", -R2I(addregen) / 2)
                    SetAttackSpeedAbilityLevel(Picked, -R2I(addas) / 2)
                    SetHeroAgi(Picked, GetHeroAgi(Picked, false) - R2I(addagi) / 2, true)
                    SetHeroInt(Picked, GetHeroInt(Picked, false) - R2I(addint) / 2, true)
                endif
                if Picked == caster and LoadBoolean(udg_hash, h, $F) then
                    adddamage = LoadInteger(udg_hash, h, 3)
                    SetAttackAbilityLevel(Picked, -adddamage)
                endif
            else
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0NU')
                IssueTargetOrderById(dammi, $D0085, Picked)
                dammi = null
            endif
            GroupRemoveUnit(g3, Picked)
        endloop
        Picked = null
        GroupClear(g3)
        DestroyGroup(g3)
        g3 = null
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, gheal) == false then
                GroupAddUnit(gheal, Picked)
                SetUnitLifeAndManaRegeneration(Picked, "life", addregen)
                SetAttackSpeedAbilityLevel(Picked, addas)
                if IsUnitType(Picked, UNIT_TYPE_HERO) then
                    SetHeroAgi(Picked, GetHeroAgi(Picked, false) + addagi, true)
                    SetHeroInt(Picked, GetHeroInt(Picked, false) + addint, true)
                endif
                if Picked == caster and LoadBoolean(udg_hash, h, $E) then
                    SetUnitLifeAndManaRegeneration(Picked, "life", R2I(addregen / 2))
                    SetAttackSpeedAbilityLevel(Picked, R2I(addas / 2))
                    SetHeroAgi(Picked, GetHeroAgi(Picked, false) + R2I(addagi / 2), true)
                    SetHeroInt(Picked, GetHeroInt(Picked, false) + R2I(addint) / 2, true)
                endif
                if Picked == caster and LoadBoolean(udg_hash, h, $F) then
                    adddamage = LoadInteger(udg_hash, h, 3)
                    SetAttackAbilityLevel(Picked, adddamage)
                endif
            endif
            if GetUnitAbilityLevel(Picked, 'B04M') <= 0 then
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0NU')
                IssueTargetOrderById(dammi, $D0085, Picked)
                dammi = null
            endif
            GroupRemoveUnit(g2, Picked)
        endloop
        GroupClear(g2)
        DestroyGroup(g2)
        g2 = null
        SaveGroupHandle(udg_hash, h, 2, gheal)
    else
        loop
            Picked = FirstOfGroup(gheal)
            exitwhen Picked == null
            SetUnitLifeAndManaRegeneration(Picked, "life", -addregen)
            SetAttackSpeedAbilityLevel(Picked, -addas)
            if IsUnitType(Picked, UNIT_TYPE_HERO) then
                SetHeroAgi(Picked, GetHeroAgi(Picked, false) - addagi, true)
                SetHeroInt(Picked, GetHeroInt(Picked, false) - addint, true)
            endif
            if Picked == caster and LoadBoolean(udg_hash, h, $E) then
                SetUnitLifeAndManaRegeneration(Picked, "life", -R2I(addregen) / 2)
                SetAttackSpeedAbilityLevel(Picked, -R2I(addas) / 2)
                SetHeroAgi(Picked, GetHeroAgi(Picked, false) - R2I(addagi) / 2, true)
                SetHeroInt(Picked, GetHeroInt(Picked, false) - R2I(addint) / 2, true)
            endif
            if Picked == caster and LoadBoolean(udg_hash, h, $F) then
                adddamage = LoadInteger(udg_hash, h, 3)
                SetAttackAbilityLevel(Picked, -adddamage)
            endif
            GroupRemoveUnit(gheal, Picked)
        endloop
        GroupClear(gheal)
        DestroyGroup(gheal)
        lopa = 1
        loop
            exitwhen lopa >= 7
            dammief = LoadUnitHandle(udg_hash, h, 50 + lopa)
            dammieffect = LoadEffectHandle(udg_hash, h, 60 + lopa)
            KillUnit(dammief)
            DestroyEffect(dammieffect)
            dammief = null
            dammieffect = null
            lopa = lopa + 1
        endloop
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(g2)
    DestroyGroup(g2)
    GroupClear(g3)
    DestroyGroup(g3)
endfunction

function Trig_Moon_Wind_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0NT')
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    group gheal = CreateGroup()
    integer addagi = 6 + 4 * lvl
    integer addint = 6 + 4 * lvl
    integer addas = 8 + 6 * lvl
    integer adddamage = R2I(GetHeroAgi(caster, true) * .4)
    integer addregen = $A + 6 * lvl
    integer wait = 20
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammief
    effect dammieffect
    integer lopa = 1
    real smechenie = 400. + 133.
    real angledummi = angle - 90.
    real x2 = x - 400. * Cos(angle * bj_DEGTORAD)
    real y2 = y - 400. * Sin(angle * bj_DEGTORAD)
    boolean halfbonus = false
    boolean isultimate = LoadBoolean(udg_hash, GetHandleId(caster), $7F)
    if GetFloatGameState(GAME_STATE_TIME_OF_DAY) * 1 < 6. or GetFloatGameState(GAME_STATE_TIME_OF_DAY) * 1 > 18. then
        halfbonus = true
    endif
    if isultimate then
        wait = 30
    endif
    loop
        exitwhen lopa >= 7
        smechenie = smechenie - 133.
        dammief = CreateUnit(p, 'h00E', x2 + smechenie * Cos(angledummi * bj_DEGTORAD), y2 + smechenie * Sin(angledummi * bj_DEGTORAD), angle)
        SetUnitAnimationByIndex(dammief, 45)
        SetUnitScale(dammief, 2., 2., 2.)
        SetUnitFlyHeight(dammief, 200., .0)
        dammieffect = AddSpecialEffectTarget("Effects\\HolyBlessing.mdl", dammief, "chest")
        SaveUnitHandle(udg_hash, h, lopa + 50, dammief)
        SaveEffectHandle(udg_hash, h, lopa + 60, dammieffect)
        dammief = null
        dammieffect = null
        lopa = lopa + 1
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gheal)
    SaveInteger(udg_hash, h, 3, adddamage)
    SaveInteger(udg_hash, h, 4, addas)
    SaveInteger(udg_hash, h, 5, addint)
    SaveInteger(udg_hash, h, 6, addagi)
    SaveInteger(udg_hash, h, 7, addregen)
    SaveInteger(udg_hash, h, 9, wait)
    SaveReal(udg_hash, h, $C, x)
    SaveReal(udg_hash, h, $D, y)
    SaveBoolean(udg_hash, h, $E, halfbonus)
    SaveBoolean(udg_hash, h, $F, isultimate)
    TimerStart(t, .5, true, function Trig_Moon_Wind_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Moon_Wind_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NT'
endfunction

function InitTrig_Moon_Wind
    integer index = 0
    gg_trg_Moon_Wind = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Moon_Wind, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Moon_Wind, Condition(function Trig_Moon_Wind_Conditions))
    TriggerAddAction(gg_trg_Moon_Wind, function Trig_Moon_Wind_Actions)
endfunction
