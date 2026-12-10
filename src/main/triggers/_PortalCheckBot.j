trigger gg_trg__PortalCheckBot = null

function Trig__PortalCheckBot_Conditions returns boolean
    return (IsUnitType(GetEnteringUnit(), UNIT_TYPE_HERO) and IsUnitIllusion(GetTriggerUnit()) == false) != null
endfunction

function Trig__PortalCheckBot_Actions
    unit u = GetEnteringUnit()
    real x = GetRectCenterX(gg_rct_Oblast_Teleporta_Arena_Top)
    real y = GetRectCenterY(gg_rct_Oblast_Teleporta_Arena_Top)
    if IsUnitInGroup(u, udg_OtriadPortalUnitsEitiArena) then
        GroupRemoveUnit(udg_OtriadPortalUnitsEitiArena, u)
    else
        GroupAddUnit(udg_OtriadPortalUnitsEitiArena, u)
        SetUnitPosition(u, x, y)
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", x, y))
        if GetLocalPlayer() == GetOwningPlayer(u) then
            CameraSetupApplyForceDuration(gg_cam_Camera_Eiti_Arena_Top_Portal, true, .0)
        endif
    endif
endfunction

function InitTrig__PortalCheckBot
    region rectRegion = CreateRegion()
    gg_trg__PortalCheckBot = CreateTrigger()
    RegionAddRect(rectRegion, gg_rct_Oblast_Teleporta_Arena_Bot)
    TriggerRegisterEnterRegion(gg_trg__PortalCheckBot, rectRegion, null)
    TriggerAddCondition(gg_trg__PortalCheckBot, Condition(function Trig__PortalCheckBot_Conditions))
    TriggerAddAction(gg_trg__PortalCheckBot, function Trig__PortalCheckBot_Actions)
endfunction
