trigger gg_trg_Astral_Staff = null

function Trig_Astral_Staff_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    real radius = 300.
    group g = CreateGroup()
    unit Picked
    unit dammi
    GroupEnumUnitsInRange(g, x, y, radius, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            dammi = CreateUnit(p, 'h00U', x, y, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A0IQ')
            IssueTargetOrderById(dammi, $D0206, Picked)
            dammi = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    RemoveLocation(loc)
    DestroyGroup(g)
    GroupClear(g)
endfunction

function Trig_Astral_Staff_Conditions returns boolean
    return GetSpellAbilityId() == 'A0IP'
endfunction

function InitTrig_Astral_Staff
    integer index = 0
    gg_trg_Astral_Staff = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Astral_Staff, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Astral_Staff, Condition(function Trig_Astral_Staff_Conditions))
    TriggerAddAction(gg_trg_Astral_Staff, function Trig_Astral_Staff_Actions)
endfunction
