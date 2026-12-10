trigger gg_trg_Earth_Split = null

function Trig_Earth_Split_Actions
    unit caster = GetSpellAbilityUnit()
    unit dammi
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0OQ')
    integer damage = $A + 35 * lvl
    group g = LoadGroupHandle(udg_hash, GetHandleId(caster), $88)
    group g2 = CreateGroup()
    group g3 = CreateGroup()
    group g4 = CreateGroup()
    unit Picked
    unit Picked2
    GroupAddUnit(g2, caster)
    GroupAddGroup(g, g2)
    loop
        Picked2 = FirstOfGroup(g2)
        exitwhen Picked2 == null
        GroupEnumUnitsInRange(g3, GetUnitX(Picked2), GetUnitY(Picked2), 225., null)
        loop
            Picked = FirstOfGroup(g3)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0OU')
                IssueTargetOrderById(dammi, $D006B, Picked)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = null
            endif
            GroupRemoveUnit(g3, Picked)
        endloop
        DestroyEffect(AddSpecialEffect("Effects\\RedAftershock.mdl", GetUnitX(Picked2), GetUnitY(Picked2)))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl", GetUnitX(Picked2), GetUnitY(Picked2)))
        GroupRemoveUnit(g2, Picked2)
    endloop
    DestroyGroup(g2)
    DestroyGroup(g3)
    DestroyGroup(g4)
endfunction

function Trig_Earth_Split_Conditions returns boolean
    return GetSpellAbilityId() == 'A0OQ'
endfunction

function InitTrig_Earth_Split
    integer index = 0
    gg_trg_Earth_Split = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Earth_Split, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Earth_Split, Condition(function Trig_Earth_Split_Conditions))
    TriggerAddAction(gg_trg_Earth_Split, function Trig_Earth_Split_Actions)
endfunction
