trigger gg_trg_Mark_of_Fire = null

function Trig_Mark_of_Fire_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit dammi = LoadUnitHandle(udg_hash, h, 2)
    effect ef
    integer wait = LoadInteger(udg_hash, h, 4)
    group g
    unit Picked
    player p
    real scale
    real x
    real y
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 4, wait)
        scale = 1. + ('d' - wait) * .015
        SetUnitScale(dammi, scale, scale, 1.)
    else
        g = CreateGroup()
        p = GetOwningPlayer(caster)
        x = GetUnitX(dammi)
        y = GetUnitY(dammi)
        GroupEnumUnitsInRange(g, x, y, 250., null)
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", x + 100. * Cos(120. * bj_DEGTORAD), y + 100. * Sin(120. * bj_DEGTORAD)))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", x + 100. * Cos(240. * bj_DEGTORAD), y + 100. * Sin(240. * bj_DEGTORAD)))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", x + 100. * Cos(360. * bj_DEGTORAD), y + 100. * Sin(360. * bj_DEGTORAD)))
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, GetUnitState(Picked, UNIT_STATE_MAX_LIFE) / 2, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\MarkOfChaos\\MarkOfChaosDone.mdl ", Picked, "chest"))
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        GroupClear(g)
        DestroyGroup(g)
        ef = LoadEffectHandle(udg_hash, h, 3)
        DestroyEffect(ef)
        ef = LoadEffectHandle(udg_hash, h, 5)
        DestroyEffect(ef)
        ef = LoadEffectHandle(udg_hash, h, 6)
        DestroyEffect(ef)
        RemoveUnit(dammi)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Mark_of_Fire_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    unit dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', xt, yt, 270.)
    effect ef
    integer wait = $85
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 2, dammi)
    SaveInteger(udg_hash, h, 4, wait)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Doom\\DoomTarget.mdl", dammi, "origin")
    SaveEffectHandle(udg_hash, h, 3, ef)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Doom\\DoomTarget.mdl", dammi, "origin")
    SaveEffectHandle(udg_hash, h, 5, ef)
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Doom\\DoomTarget.mdl", dammi, "origin")
    SaveEffectHandle(udg_hash, h, 6, ef)
    TimerStart(t, .03, true, function Trig_Mark_of_Fire_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Mark_of_Fire_Conditions returns boolean
    return GetSpellAbilityId() == 'A0HT'
endfunction

function InitTrig_Mark_of_Fire
    integer index = 0
    gg_trg_Mark_of_Fire = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Mark_of_Fire, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Mark_of_Fire, Condition(function Trig_Mark_of_Fire_Conditions))
    TriggerAddAction(gg_trg_Mark_of_Fire, function Trig_Mark_of_Fire_Actions)
endfunction
