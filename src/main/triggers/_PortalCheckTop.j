trigger gg_trg__PortalCheckTop = null

function Trig__PortalCheckTop_Conditions returns boolean
    return (IsUnitType(GetEnteringUnit(), UNIT_TYPE_HERO) and IsUnitIllusion(GetTriggerUnit()) == false) != null
endfunction

function Trig__PortalCheckTop_Actions
    unit u = GetEnteringUnit()
    real x = GetRectCenterX(gg_rct_Oblast_Teleporta_Arena_Bot)
    real y = GetRectCenterY(gg_rct_Oblast_Teleporta_Arena_Bot)
    if IsUnitInGroup(u, udg_OtriadPortalUnitsEitiArena) then
        GroupRemoveUnit(udg_OtriadPortalUnitsEitiArena, u)
    else
        GroupAddUnit(udg_OtriadPortalUnitsEitiArena, u)
        SetUnitPosition(u, x, y)
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTarget.mdl", x, y))
        if GetLocalPlayer() == GetOwningPlayer(u) then
            CameraSetupApplyForceDuration(gg_cam_Camera_Eiti_Arena_Bot_Portal, true, .0)
        endif
    endif
endfunction

function InitTrig__PortalCheckTop
    region rectRegion = CreateRegion()
    gg_trg__PortalCheckTop = CreateTrigger()
    RegionAddRect(rectRegion, gg_rct_Oblast_Teleporta_Arena_Top)
    TriggerRegisterEnterRegion(gg_trg__PortalCheckTop, rectRegion, null)
    TriggerAddCondition(gg_trg__PortalCheckTop, Condition(function Trig__PortalCheckTop_Conditions))
    TriggerAddAction(gg_trg__PortalCheckTop, function Trig__PortalCheckTop_Actions)
endfunction
