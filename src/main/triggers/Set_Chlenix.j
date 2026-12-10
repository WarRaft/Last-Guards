trigger gg_trg_Set_Chlenix = null

function Trig_Set_Chlenix_Actions
    udg_Integer_Creep_On_Line_Spawn[1] = S2I(SubStringBJ(GetEventPlayerChatString(), $A, $A))
    udg_Integer_Creep_On_Line_Spawn[2] = S2I(SubStringBJ(GetEventPlayerChatString(), $B, $B))
    udg_Integer_Creep_On_Line_Spawn[3] = S2I(SubStringBJ(GetEventPlayerChatString(), $C, $C))
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "|cFFFF0000CHLENIX|r АКТИВИРОВАН")
endfunction

function InitTrig_Set_Chlenix
    gg_trg_Set_Chlenix = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Set_Chlenix, Player(0), "-chlenix", false)
    TriggerAddAction(gg_trg_Set_Chlenix, function Trig_Set_Chlenix_Actions)
endfunction
