trigger gg_trg_Fiery_Blow = null

function Trig_Fiery_Blow_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    real radius = 250.
    real damage = 350.
    unit dammi
    unit Picked
    group g = CreateGroup()
    player p = GetOwningPlayer(caster)
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl", x, y))
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", x, y))
    GroupEnumUnitsInRange(g, x, y, radius, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Incinerate\\FireLordDeathExplode.mdl", Picked, "origin"))
            dammi = CreateUnit(p, 'h00U', x, y, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0GL')
            IssueTargetOrderById(dammi, $D007F, Picked)
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            dammi = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    RemoveLocation(loc)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Fiery_Blow_Conditions returns boolean
    return GetSpellAbilityId() == 'A0GK'
endfunction

function InitTrig_Fiery_Blow
    integer index = 0
    gg_trg_Fiery_Blow = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Fiery_Blow, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Fiery_Blow, Condition(function Trig_Fiery_Blow_Conditions))
    TriggerAddAction(gg_trg_Fiery_Blow, function Trig_Fiery_Blow_Actions)
endfunction
