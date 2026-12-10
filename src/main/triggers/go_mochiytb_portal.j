trigger gg_trg_go_mochiytb_portal = null

function Trig_go_mochiytb_portal_Filter returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(9) or GetOwningPlayer(GetFilterUnit()) == Player($A) or GetOwningPlayer(GetFilterUnit()) == Player($B)
endfunction

function Trig_go_mochiytb_portal_Actions
    group g = CreateGroup()
    group g2
    unit Picked
    rect rct = gg_rct_Portal_baza
    real x = GetRectCenterX(rct)
    real y = GetRectCenterY(rct)
    integer order
    integer orderId
    orderId = $D0004
    if orderId == 0 then
        orderId = UnitId("stop")
    endif
    g2 = CreateGroup()
    GroupEnumUnitsInRect(g2, rct, null)
    GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, Condition(function Trig_go_mochiytb_portal_Filter))
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        order = GetUnitCurrentOrder(Picked)
        if IsUnitInGroup(Picked, g2) == false then
            if order == orderId or order == 0 then
                IssuePointOrderById(Picked, $D000F, x, y)
            endif
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g2)
    DestroyGroup(g2)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function InitTrig_go_mochiytb_portal
    gg_trg_go_mochiytb_portal = CreateTrigger()
    DisableTrigger(gg_trg_go_mochiytb_portal)
    TriggerRegisterTimerEvent(gg_trg_go_mochiytb_portal, 2., true)
    TriggerAddAction(gg_trg_go_mochiytb_portal, function Trig_go_mochiytb_portal_Actions)
endfunction
