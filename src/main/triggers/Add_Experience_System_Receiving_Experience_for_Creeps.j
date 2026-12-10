trigger gg_trg_Add_Experience_System_Receiving_Experience_for_Creeps = null

function Trig_Add_Experience_System_Receiving_Experience_for_Creeps_Condition_Actions returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitIllusion(GetFilterUnit()) == false and IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and IsUnitEnemy(GetFilterUnit(), udg_Temp_Player[1])) != null
endfunction

function Trig_Add_Experience_System_Receiving_Experience_for_Creeps_Actions
    unit creep = GetDyingUnit()
    integer xp = LoadInteger(udg_hash, GetUnitTypeId(creep), 82)
    group g = CreateGroup()
    integer count
    unit Picked
    boolean normalmob = LoadBoolean(udg_hash, GetHandleId(creep), 83)
    if xp > 0 then
        udg_Temp_Player[1] = GetOwningPlayer(creep)
        GroupEnumUnitsInRange(g, GetUnitX(creep), GetUnitY(creep), 1200., Filter(function Trig_Add_Experience_System_Receiving_Experience_for_Creeps_Condition_Actions))
        count = CountUnitsInGroup(g)
        if normalmob == false then
            xp = R2I(xp / 2 + .5)
        endif
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            AddHeroXP(Picked, R2I(xp / count + .5), true)
            GroupRemoveUnit(g, Picked)
        endloop
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Add_Experience_System_Receiving_Experience_for_Creeps_Conditions returns boolean
    return IsUnitIllusion(GetDyingUnit()) == false and GetUnitAbilityLevel(GetDyingUnit(), 'Aloc') <= 0 and GetUnitTypeId(GetDyingUnit()) != 'h00U' and GetOwningPlayer(GetDyingUnit()) == Player(9) or GetOwningPlayer(GetDyingUnit()) == Player($A) or GetOwningPlayer(GetDyingUnit()) == Player($B)
endfunction

function InitTrig_Add_Experience_System_Receiving_Experience_for_Creeps
    integer index = 0
    gg_trg_Add_Experience_System_Receiving_Experience_for_Creeps = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Add_Experience_System_Receiving_Experience_for_Creeps, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Add_Experience_System_Receiving_Experience_for_Creeps, Condition(function Trig_Add_Experience_System_Receiving_Experience_for_Creeps_Conditions))
    TriggerAddAction(gg_trg_Add_Experience_System_Receiving_Experience_for_Creeps, function Trig_Add_Experience_System_Receiving_Experience_for_Creeps_Actions)
endfunction
