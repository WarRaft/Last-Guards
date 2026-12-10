trigger gg_trg_Good_Healing = null

function Trig_Good_Healing_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    integer lvl = GetUnitAbilityLevel(caster, 'A006')
    real damage = 5 * lvl * lvl + 20 + 20. * lvl + GetHeroInt(caster, true) * .2 * lvl
    real heal = $A * lvl * lvl + 40 + 40. * lvl + GetHeroInt(caster, true) * .4 * lvl
    group g = CreateGroup()
    unit Picked
    unit dammi
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl", x, y))
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl", x, y))
    dammi = CreateUnit(p, 'h00U', x, y, .0)
    SetUnitX(dammi, x)
    SetUnitY(dammi, y)
    UnitApplyTimedLife(dammi, 'BTLF', 2.)
    UnitAddAbility(dammi, 'A0EQ')
    SetUnitAbilityLevel(dammi, 'A0EQ', lvl)
    IssueImmediateOrderById(dammi, $D00C4)
    GroupEnumUnitsInRange(g, x, y, 300. + 10., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl", Picked, "origin"))
        endif
        if IsUnitAlly(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            SetUnitState(Picked, UNIT_STATE_LIFE, GetUnitState(Picked, UNIT_STATE_LIFE) + heal)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl", Picked, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl", Picked, "origin"))
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    RemoveLocation(loc)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Good_Healing_Conditions returns boolean
    return GetSpellAbilityId() == 'A006'
endfunction

function InitTrig_Good_Healing
    integer index = 0
    gg_trg_Good_Healing = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Good_Healing, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Good_Healing, Condition(function Trig_Good_Healing_Conditions))
    TriggerAddAction(gg_trg_Good_Healing, function Trig_Good_Healing_Actions)
endfunction
