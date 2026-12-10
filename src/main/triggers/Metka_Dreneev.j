trigger gg_trg_Metka_Dreneev = null

function Trig_Metka_Dreneev_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    unit Picked
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), 1000., null)
    GroupRemoveUnit(g, caster)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitAlly(Picked, p) and GetUnitTypeId(Picked) != 'h00U' then
            IssueTargetOrderById(Picked, $D000F, target)
            if GetUnitAbilityLevel(Picked, 'A0FC') > 0 then
                IssueTargetOrderById(Picked, $D02B2, target)
            endif
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    DestroyGroup(g)
endfunction

function Trig_Metka_Dreneev_Conditions returns boolean
    return GetSpellAbilityId() == 'A0FA'
endfunction

function InitTrig_Metka_Dreneev
    integer index = 0
    gg_trg_Metka_Dreneev = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Metka_Dreneev, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Metka_Dreneev, Condition(function Trig_Metka_Dreneev_Conditions))
    TriggerAddAction(gg_trg_Metka_Dreneev, function Trig_Metka_Dreneev_Actions)
endfunction
