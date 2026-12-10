trigger gg_trg_Sorcerers_Talisman_Dead_Unit = null

function Trig_Sorcerers_Talisman_Dead_Unit_Condition_Actions returns boolean
    return GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and GetUnitTypeId(GetFilterUnit()) != 'h00U' and IsUnitEnemy(udg_Temp_Unit, GetOwningPlayer(GetFilterUnit())) and CountItemOfTypeOnUnit(GetFilterUnit(), 'I055') >= 1 or CountItemOfTypeOnUnit(GetFilterUnit(), 'I056') >= 1 or CountItemOfTypeOnUnit(GetFilterUnit(), 'I057') >= 1 or CountItemOfTypeOnUnit(GetFilterUnit(), 'I058') >= 1
endfunction

function Trig_Sorcerers_Talisman_Dead_Unit_Actions
    unit enemy = GetDyingUnit()
    real x = GetUnitX(enemy)
    real y = GetUnitY(enemy)
    group g = CreateGroup()
    unit dammi = CreateUnit(GetOwningPlayer(enemy), 'h00U', x, y, .0)
    item talisman
    integer lop = 1
    UnitApplyTimedLife(dammi, 'BTLF', 2.)
    udg_Temp_Unit = enemy
    GroupEnumUnitsInRange(g, x, y, 1200., Filter(function Trig_Sorcerers_Talisman_Dead_Unit_Condition_Actions))
    FilterMostNearUnit(g, dammi)
    if udg_Unit_FilterMostNearUnit != null and SquareRoot((GetUnitX(udg_Unit_FilterMostNearUnit) - x) * (GetUnitX(udg_Unit_FilterMostNearUnit) - x) + (GetUnitY(udg_Unit_FilterMostNearUnit) - y) * (GetUnitY(udg_Unit_FilterMostNearUnit) - y)) <= 1200. then
        talisman = UnitItemInSlot(udg_Unit_FilterMostNearUnit, 0)
        loop
            exitwhen lop > 5
            if (GetItemTypeId(talisman) == 'I055' and GetItemCharges(talisman) < 24) or (GetItemTypeId(talisman) == 'I056' and GetItemCharges(talisman) < 32) or (GetItemTypeId(talisman) == 'I057' and GetItemCharges(talisman) < 40) or (GetItemTypeId(talisman) == 'I058' and GetItemCharges(talisman) < 48) then
                SetItemCharges(talisman, GetItemCharges(talisman) + 1)
                lop = 6
            else
                talisman = UnitItemInSlot(udg_Unit_FilterMostNearUnit, lop)
            endif
            lop = lop + 1
        endloop
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Sorcerers_Talisman_Dead_Unit_Condition returns boolean
    return GetUnitTypeId(GetDyingUnit()) != 'h00U'
endfunction

function InitTrig_Sorcerers_Talisman_Dead_Unit
    integer index = 0
    gg_trg_Sorcerers_Talisman_Dead_Unit = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Sorcerers_Talisman_Dead_Unit, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Sorcerers_Talisman_Dead_Unit, Condition(function Trig_Sorcerers_Talisman_Dead_Unit_Condition))
    TriggerAddAction(gg_trg_Sorcerers_Talisman_Dead_Unit, function Trig_Sorcerers_Talisman_Dead_Unit_Actions)
endfunction
