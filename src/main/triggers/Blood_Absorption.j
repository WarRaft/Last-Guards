trigger gg_trg_Blood_Absorption = null

function Trig_Blood_Absorption_Destroy_Effects_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    effect ef
    ef = LoadEffectHandle(udg_hash, h, 1)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 2)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 3)
    DestroyEffect(ef)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Blood_Absorption_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real radius = 200.
    real damage = 200.
    real heal = 300.
    unit Picked
    group g = CreateGroup()
    player p = GetOwningPlayer(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef
    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HeroBloodElfBlood.mdl", caster, "chest"))
    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", caster, "chest"))
    ef = AddSpecialEffect("Abilities\\Spells\\Items\\VampiricPotion\\VampPotionCaster.mdl", x + radius * Cos(120. * bj_DEGTORAD), y + radius * Sin(120. * bj_DEGTORAD))
    SaveEffectHandle(udg_hash, h, 1, ef)
    ef = AddSpecialEffect("Abilities\\Spells\\Items\\VampiricPotion\\VampPotionCaster.mdl", x + radius * Cos(240. * bj_DEGTORAD), y + radius * Sin(240. * bj_DEGTORAD))
    SaveEffectHandle(udg_hash, h, 2, ef)
    ef = AddSpecialEffect("Abilities\\Spells\\Items\\VampiricPotion\\VampPotionCaster.mdl", x + radius * Cos(360. * bj_DEGTORAD), y + radius * Sin(360. * bj_DEGTORAD))
    SaveEffectHandle(udg_hash, h, 3, ef)
    TimerStart(t, 1.2, false, function Trig_Blood_Absorption_Destroy_Effects_Actions)
    SetUnitState(caster, UNIT_STATE_LIFE, GetUnitState(caster, UNIT_STATE_LIFE) + heal)
    GroupEnumUnitsInRange(g, x, y, radius, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl", Picked, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodSorceress.mdl", Picked, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\VampiricPotion\\VampPotionCaster.mdl", Picked, "origin"))
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            SetUnitState(caster, UNIT_STATE_LIFE, GetUnitState(caster, UNIT_STATE_LIFE) + damage / 2)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Blood_Absorption_Conditions returns boolean
    return GetSpellAbilityId() == 'A0GQ'
endfunction

function InitTrig_Blood_Absorption
    integer index = 0
    gg_trg_Blood_Absorption = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Blood_Absorption, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Blood_Absorption, Condition(function Trig_Blood_Absorption_Conditions))
    TriggerAddAction(gg_trg_Blood_Absorption, function Trig_Blood_Absorption_Actions)
endfunction
