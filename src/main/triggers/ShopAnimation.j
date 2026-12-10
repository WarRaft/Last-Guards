unit array udg_ShopSelectedForPlayer
trigger gg_trg_ShopAnimation = null

function Trig_ShopAnimation_Actions
    unit shop = GetTriggerUnit()
    integer id = GetUnitTypeId(shop)
    player p = GetTriggerPlayer()
    string s
    if id == 'h00D' or id == 'h000' or id == 'h002' and GetLocalPlayer() == p then
        SetUnitAnimation(shop, "Stand Work")
    endif
    if id == 'h001' and GetLocalPlayer() == p then
        SetUnitAnimation(shop, "Stand Victory")
    endif
    if id == 'h00S' and GetLocalPlayer() == p then
        SetUnitAnimation(shop, "Stand Work")
    endif
    s = ""
    if id == 'h003' then
        if GetLocalPlayer() == p then
            s = "Abilities\\Spells\\Human\\MagicSentry\\MagicSentryCaster.mdl"
        endif
        udg_ShopEffectSelectedForPlayer[GetPlayerId(p)] = AddSpecialEffectTarget(s, shop, "overhead")
    endif
    s = ""
    if id == 'h00Y' then
        if GetLocalPlayer() == p then
            s = "Abilities\\Spells\\Orc\\SpiritLink\\SpiritLinkZapTarget.mdl"
        endif
        udg_ShopEffectSelectedForPlayer[GetPlayerId(p)] = AddSpecialEffectTarget(s, shop, "head")
    endif
    udg_ShopSelectedForPlayer[GetPlayerId(p)] = shop
endfunction

function Trig_ShopAnimation_Conditions returns boolean
    return (IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and udg_ShopSelectedForPlayer[GetPlayerId(GetTriggerPlayer())] != GetTriggerUnit()) != null
endfunction

function InitTrig_ShopAnimation
    integer index = 0
    gg_trg_ShopAnimation = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_ShopAnimation, Player(index), EVENT_PLAYER_UNIT_SELECTED, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_ShopAnimation, Condition(function Trig_ShopAnimation_Conditions))
    TriggerAddAction(gg_trg_ShopAnimation, function Trig_ShopAnimation_Actions)
endfunction
