trigger gg_trg_ShopStopAnimation = null

function Trig_ShopStopAnimation_Actions
    unit shop = GetTriggerUnit()
    integer id = GetUnitTypeId(shop)
    player p = GetTriggerPlayer()
    if id == 'h00D' or id == 'h000' or id == 'h002' or id == 'h00S' or id == 'h001' and GetLocalPlayer() == p then
        SetUnitAnimation(shop, "Stand")
    endif
    if id == 'h003' or id == 'h00Y' then
        DestroyEffect(udg_ShopEffectSelectedForPlayer[GetPlayerId(p)])
    endif
endfunction

function Trig_ShopStopAnimation_Conditions returns boolean
    return IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) != null
endfunction

function InitTrig_ShopStopAnimation
    integer index = 0
    gg_trg_ShopStopAnimation = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_ShopStopAnimation, Player(index), EVENT_PLAYER_UNIT_DESELECTED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_ShopStopAnimation, Condition(function Trig_ShopStopAnimation_Conditions))
    TriggerAddAction(gg_trg_ShopStopAnimation, function Trig_ShopStopAnimation_Actions)
endfunction
