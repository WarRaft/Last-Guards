trigger gg_trg_vhodit_v_zony = null

function Trig_vhodit_v_zony_Actions
    IssueImmediateOrderById(GetEnteringUnit(), $D0004)
endfunction

function Trig_vhodit_v_zony_Conditions returns boolean
    return GetOwningPlayer(GetEnteringUnit()) == Player($B)
endfunction

function InitTrig_vhodit_v_zony
    region rectRegion = CreateRegion()
    gg_trg_vhodit_v_zony = CreateTrigger()
    RegionAddRect(rectRegion, gg_rct_cast_magi)
    TriggerRegisterEnterRegion(gg_trg_vhodit_v_zony, rectRegion, null)
    TriggerAddCondition(gg_trg_vhodit_v_zony, Condition(function Trig_vhodit_v_zony_Conditions))
    TriggerAddAction(gg_trg_vhodit_v_zony, function Trig_vhodit_v_zony_Actions)
endfunction
