trigger gg_trg_Falling_Star = null

function Trig_Falling_Star_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 7)
    integer count = LoadInteger(udg_hash, h, 8)
    player p = GetOwningPlayer(caster)
    real damage
    unit orb
    real stuntime
    effect ef
    real xt
    real yt
    group g
    unit Picked
    real angle2
    real dist
    integer lopa = 1
    integer horb
    real knock
    group gdamage = CreateGroup()
    loop
        exitwhen lopa > count
        orb = LoadUnitHandle(udg_hash, h, lopa)
        ef = LoadEffectHandle(udg_hash, h, lopa + 3)
        horb = GetHandleId(orb)
        damage = LoadReal(udg_hash, horb, 1)
        stuntime = LoadReal(udg_hash, horb, 2)
        knock = LoadReal(udg_hash, horb, 3)
        xt = LoadReal(udg_hash, horb, 4)
        yt = LoadReal(udg_hash, horb, 5)
        g = CreateGroup()
        GroupEnumUnitsInRange(g, xt, yt, 220., null)
        DestroyEffect(AddSpecialEffect("Effects\\Nebula.mdl", xt, yt))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl", xt, yt))
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayDamage.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayTarget.mdl", Picked, "origin"))
                StunUnitTimed(Picked, stuntime)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                angle2 = bj_RADTODEG * Atan2(GetUnitY(Picked) - yt, GetUnitX(Picked) - xt)
                dist = SquareRoot((GetUnitX(Picked) - xt) * (GetUnitX(Picked) - xt) + (GetUnitY(Picked) - yt) * (GetUnitY(Picked) - yt))
                MoveUnit(Picked, .5, ($E6 - dist) * 2.5 * knock, ($DC - dist) * 2. * knock, angle2, .0, true)
                GroupAddUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        Picked = null
        KillUnit(orb)
        DestroyEffect(ef)
        ef = null
        GroupClear(g)
        DestroyGroup(g)
        g = null
        lopa = lopa + 1
    endloop
    GroupClear(gdamage)
    DestroyGroup(gdamage)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Falling_Star_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    integer lvl = GetUnitAbilityLevel(caster, 'A0NR')
    real damage = 40. * lvl + GetHeroAgi(caster, true) * (.25 + .25 * lvl)
    real stuntime = .6 + .15 * lvl
    player p = GetOwningPlayer(caster)
    unit orb
    effect ef
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer lopa = 1
    real angle2 = GetRandomReal(.0, 360.)
    boolean isultimate = LoadBoolean(udg_hash, GetHandleId(caster), $7F)
    integer count = 1
    if isultimate then
        count = 3
    endif
    if dist < 50. then
        dist = 50.
        angle = GetUnitFacing(caster)
    endif
    if GetFloatGameState(GAME_STATE_TIME_OF_DAY) * 1 < 6. or GetFloatGameState(GAME_STATE_TIME_OF_DAY) * 1 > 18. then
        damage = damage * 1.5
    endif
    loop
        exitwhen lopa > count
        if lopa == 1 then
            orb = CreateUnit(p, 'h00E', x, y, angle)
            SetUnitScale(orb, 2.75, 2.75, 2.75)
            SaveReal(udg_hash, GetHandleId(orb), 1, damage)
            SaveReal(udg_hash, GetHandleId(orb), 2, stuntime)
            SaveReal(udg_hash, GetHandleId(orb), 3, 1.)
            SaveReal(udg_hash, GetHandleId(orb), 4, xt)
            SaveReal(udg_hash, GetHandleId(orb), 5, yt)
        else
            orb = CreateUnit(p, 'h00E', x + 200. * Cos(angle2 * bj_DEGTORAD), y + 200. * Sin(angle2 * bj_DEGTORAD), angle)
            SetUnitScale(orb, 2., 2., 2.)
            SaveReal(udg_hash, GetHandleId(orb), 1, damage / 2)
            SaveReal(udg_hash, GetHandleId(orb), 2, stuntime / 2)
            SaveReal(udg_hash, GetHandleId(orb), 3, .5)
            SaveReal(udg_hash, GetHandleId(orb), 4, GetUnitX(orb) + dist * Cos(angle * bj_DEGTORAD))
            SaveReal(udg_hash, GetHandleId(orb), 5, GetUnitY(orb) + dist * Sin(angle * bj_DEGTORAD))
            angle2 = angle2 + GetRandomReal(45., 315.)
        endif
        ef = AddSpecialEffectTarget("Effects\\StarfallTarget2.mdl", orb, "origin")
        SetUnitAnimationByIndex(orb, 45)
        SetUnitTimeScale(orb, 2.5)
        UnitAddAbility(orb, 'Amrf')
        UnitRemoveAbility(orb, 'Amrf')
        SetUnitFlyHeight(orb, 800., .0)
        SetUnitFlyHeight(orb, .0, 1600.)
        MoveUnit(orb, .5, dist * 2, .0, angle, .0, true)
        SaveUnitHandle(udg_hash, h, lopa, orb)
        SaveEffectHandle(udg_hash, h, lopa + 3, ef)
        ef = null
        orb = null
        lopa = lopa + 1
    endloop
    DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\Starfall\\StarfallCaster.mdl", caster, "origin"), 3.)
    SaveUnitHandle(udg_hash, h, 7, caster)
    SaveInteger(udg_hash, h, 8, count)
    TimerStart(t, .5, false, function Trig_Falling_Star_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Falling_Star_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NR'
endfunction

function InitTrig_Falling_Star
    integer index = 0
    gg_trg_Falling_Star = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Falling_Star, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Falling_Star, Condition(function Trig_Falling_Star_Conditions))
    TriggerAddAction(gg_trg_Falling_Star, function Trig_Falling_Star_Actions)
endfunction
