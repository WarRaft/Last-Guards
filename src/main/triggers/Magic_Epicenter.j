trigger gg_trg_Magic_Epicenter = null

function Trig_Magic_Epicenter_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    real damage = LoadReal(udg_hash, h, 3)
    real stuntime = LoadReal(udg_hash, h, 4)
    real aoe = LoadReal(udg_hash, h, 5)
    unit caster = LoadUnitHandle(udg_hash, h, 7)
    real x = LoadReal(udg_hash, h, 9)
    real y = LoadReal(udg_hash, h, $A)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    unit dammi = CreateUnit(p, 'h00U', x, y, 270.)
    SetUnitScale(dammi, 1.8, 1.8, 1.8)
    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl", dammi, "origin"))
    DestroyEffect(AddSpecialEffect("Effects\\MagicStomp.mdl", x, y))
    KillUnit(dammi)
    GroupEnumUnitsInRange(g, x, y, aoe, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            DestroyEffect(AddSpecialEffectTarget("Effects\\EMPBomb.mdx", Picked, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\ManaFlare\\ManaFlareBoltImpact.mdl", Picked, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\DragonHawkMissile\\DragonHawkMissile.mdl", Picked, "chest"))
            StunUnitTimed(Picked, stuntime)
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_Magic_Epicenter_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    integer lvl = GetUnitAbilityLevel(caster, 'A0PO')
    integer lvlup = GetUnitAbilityLevel(caster, 'A0PW')
    real damage
    real stuntime
    real aoe = 300. + 50 * lvl
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    if lvlup <= 0 then
        damage = -25. + 200. * lvl + GetHeroInt(caster, true) * (.5 + 1. * lvl)
        stuntime = 2. + .5 * lvl
    endif
    if lvlup > 0 then
        damage = -25. + 200. * lvlup + GetHeroInt(caster, true) * (.5 + 1.5 * lvlup)
        stuntime = 3. + .5 * lvlup
    endif
    DestroyEffectWithWait(AddSpecialEffect("Effects\\IonCannon.mdl", xt, yt), 10.)
    SaveReal(udg_hash, h, 3, damage)
    SaveReal(udg_hash, h, 4, stuntime)
    SaveReal(udg_hash, h, 5, aoe)
    SaveUnitHandle(udg_hash, h, 7, caster)
    SaveReal(udg_hash, h, 9, xt)
    SaveReal(udg_hash, h, $A, yt)
    TimerStart(t, 6.5, false, function Trig_Magic_Epicenter_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Magic_Epicenter_Conditions returns boolean
    return GetSpellAbilityId() == 'A0PO' or GetSpellAbilityId() == 'A0PW'
endfunction

function InitTrig_Magic_Epicenter
    integer index = 0
    gg_trg_Magic_Epicenter = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Magic_Epicenter, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Magic_Epicenter, Condition(function Trig_Magic_Epicenter_Conditions))
    TriggerAddAction(gg_trg_Magic_Epicenter, function Trig_Magic_Epicenter_Actions)
endfunction
