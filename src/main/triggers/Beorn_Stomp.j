trigger gg_trg_Beorn_Stomp = null

function Trig_Beorn_Stomp_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real radius = 300.
    real damage = 75. + 25. * CountPlayersInForceBJ(udg_IGRAET)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    real dist
    real angle
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl", x, y))
    GroupEnumUnitsInRange(g, x, y, radius, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            StunUnitTimed(Picked, 1.5)
            dist = SquareRoot((GetUnitX(Picked) - x) * (GetUnitX(Picked) - x) + (GetUnitY(Picked) - y) * (GetUnitY(Picked) - y))
            angle = bj_RADTODEG * Atan2(GetUnitY(Picked) - y, GetUnitX(Picked) - x)
            MoveUnit(Picked, (300. - dist) / 300. + .25, 600. - dist, .0, angle, .0, true)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", Picked, "origin"))
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Beorn_Stomp_Conditions returns boolean
    return GetSpellAbilityId() == 'A0OH'
endfunction

function InitTrig_Beorn_Stomp
    integer index = 0
    gg_trg_Beorn_Stomp = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Beorn_Stomp, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Beorn_Stomp, Condition(function Trig_Beorn_Stomp_Conditions))
    TriggerAddAction(gg_trg_Beorn_Stomp, function Trig_Beorn_Stomp_Actions)
endfunction
