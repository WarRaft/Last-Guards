trigger gg_trg_Earth_Clap = null

function Trig_Earth_Clap_WAIT_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit dammi
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    player p = GetOwningPlayer(caster)
    real damage = 100.
    group g = CreateGroup()
    unit Picked
    GroupEnumUnitsInRange(g, xc, yc, 200., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitInGroup(Picked, udg_PortalCastersMagi) == false and IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0FE')
            IssueTargetOrderById(dammi, $D006B, Picked)
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            dammi = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl", xc, yc))
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Earth_Clap_Actions
    unit caster = GetSpellAbilityUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 1, caster)
    TimerStart(t, .5, false, function Trig_Earth_Clap_WAIT_Actions)
endfunction

function Trig_Earth_Clap_Conditions returns boolean
    return GetSpellAbilityId() == 'A08F'
endfunction

function InitTrig_Earth_Clap
    integer index = 0
    gg_trg_Earth_Clap = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Earth_Clap, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Earth_Clap, Condition(function Trig_Earth_Clap_Conditions))
    TriggerAddAction(gg_trg_Earth_Clap, function Trig_Earth_Clap_Actions)
endfunction
