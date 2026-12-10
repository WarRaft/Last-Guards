trigger gg_trg_TeleportStuckedCreeps = null

function Trig_Filter_TeleportStuckedCreeps_Actions returns boolean
    return (GetUnitState(GetFilterUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(GetFilterUnit()) != 'h00U' and GetUnitTypeId(GetFilterUnit()) != 'n01M' and GetUnitTypeId(GetFilterUnit()) != 'h00C' and GetOwningPlayer(GetFilterUnit()) == Player(9) or GetOwningPlayer(GetFilterUnit()) == Player($A) or GetOwningPlayer(GetFilterUnit()) == Player($B)) != null
endfunction

function Trig_TeleportStuckedCreeps_Actions
    group g = CreateGroup()
    unit Picked
    integer h
    real x
    real y
    real dist1 = .0
    real dist2 = .0
    real dist3 = .0
    real x1 = GetRectCenterX(gg_rct_Portal_3_up_Start)
    real y1 = GetRectCenterY(gg_rct_Portal_3_up_Start)
    real x2 = GetRectCenterX(gg_rct_Portal_2_down_right_Start)
    real y2 = GetRectCenterY(gg_rct_Portal_2_down_right_Start)
    real x3 = GetRectCenterX(gg_rct_Portal_1_down_left_Start)
    real y3 = GetRectCenterY(gg_rct_Portal_1_down_left_Start)
    real xt
    real yt
    real xload = .0
    real yload = .0
    integer i = 0
    GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, Filter(function Trig_Filter_TeleportStuckedCreeps_Actions))
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        h = GetHandleId(Picked)
        x = GetUnitX(Picked)
        y = GetUnitY(Picked)
        i = LoadInteger(udg_hash, h, 'k')
        i = i + 2
        SaveInteger(udg_hash, h, 'k', i)
        if i >= 20 and udg_IsGameEnd == false then
            dist1 = SquareRoot((x - x1) * (x - x1) + (y - y1) * (y - y1))
            dist2 = SquareRoot((x - x2) * (x - x2) + (y - y2) * (y - y2))
            dist3 = SquareRoot((x - x3) * (x - x3) + (y - y3) * (y - y3))
            if dist1 < dist2 and dist1 < dist3 then
                xt = x1
                yt = y1
            else
                if dist2 < dist3 then
                    xt = x2
                    yt = y2
                else
                    xt = x3
                    yt = y3
                endif
            endif
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", x, y))
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", xt, yt))
            SetUnitPosition(Picked, xt, yt)
            SaveInteger(udg_hash, h, 'k', 0)
        endif
        xload = LoadReal(udg_hash, h, 'l')
        yload = LoadReal(udg_hash, h, 'm')
        dist1 = SquareRoot((x - xload) * (x - xload)) + (y - yload) * (y - yload)
        if dist1 > 500. then
            SaveReal(udg_hash, h, 'l', x)
            SaveReal(udg_hash, h, 'm', y)
            SaveInteger(udg_hash, h, 'k', 0)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
endfunction

function InitTrig_TeleportStuckedCreeps
    gg_trg_TeleportStuckedCreeps = CreateTrigger()
    DisableTrigger(gg_trg_TeleportStuckedCreeps)
    TriggerRegisterTimerEvent(gg_trg_TeleportStuckedCreeps, 2., true)
    TriggerAddAction(gg_trg_TeleportStuckedCreeps, function Trig_TeleportStuckedCreeps_Actions)
endfunction
