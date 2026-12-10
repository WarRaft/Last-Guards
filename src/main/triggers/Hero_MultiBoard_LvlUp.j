trigger gg_trg_Hero_MultiBoard_LvlUp = null

function Trig_Hero_MultiBoard_LvlUp_Conditions returns boolean
    return (IsUnitType(GetLevelingUnit(), UNIT_TYPE_HERO) and IsUnitIllusion(GetLevelingUnit()) == false and 1 + GetPlayerId(GetOwningPlayer(GetLevelingUnit())) <= 9) != null
endfunction

function Trig_Hero_MultiBoard_LvlUp_Actions
    MultiboardSetItemValueBJ(udg_MultiBoard, 6, udg_PlayerNumberInMB[1 + GetPlayerId(GetOwningPlayer(GetLevelingUnit()))], udg_ColorString[22] + (I2S(GetUnitLevel(GetLevelingUnit())) + "|r"))
endfunction

function InitTrig_Hero_MultiBoard_LvlUp
    gg_trg_Hero_MultiBoard_LvlUp = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Hero_MultiBoard_LvlUp, EVENT_PLAYER_HERO_LEVEL)
    TriggerAddCondition(gg_trg_Hero_MultiBoard_LvlUp, Condition(function Trig_Hero_MultiBoard_LvlUp_Conditions))
    TriggerAddAction(gg_trg_Hero_MultiBoard_LvlUp, function Trig_Hero_MultiBoard_LvlUp_Actions)
endfunction
