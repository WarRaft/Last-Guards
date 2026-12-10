trigger gg_trg_Players_Start_Script = null

function Trig_Players_Start_Script_Func034A
    SetPlayerFlagBJ(PLAYER_STATE_GIVES_BOUNTY, true, GetEnumPlayer())
    SetPlayerColorBJ(GetEnumPlayer(), PLAYER_COLOR_BROWN, true)
endfunction

function Trig_Players_Start_Script_Actions
    AbilityPreload('A0J2', 30)
    AbilityPreload('A0J4', 25)
    udg_CountGuardsExorcist = 8
    udg_ColorString[1] = "|cffff0000"
    udg_ColorString[2] = "|cff0000ff"
    udg_ColorString[3] = "|cff00f5ff"
    udg_ColorString[4] = "|cff551A8B"
    udg_ColorString[5] = "|cffffff00"
    udg_ColorString[6] = "|cffEE9A00"
    udg_ColorString[7] = "|cff00CD00"
    udg_ColorString[8] = "|cffFF69B4"
    udg_ColorString[9] = "|cffC0C0C0"
    udg_ColorString[$A] = "|cffB0E2FF"
    udg_ColorString[$B] = "|cff006400"
    udg_ColorString[$C] = "|cff8B4513"
    udg_ColorString[20] = "|cffff0000"
    udg_ColorString[21] = "|cff0000ff"
    udg_ColorString[22] = "|c00959697"
    udg_ColorString[23] = "|cFFFFDC00"
    udg_ColorString[24] = "|cFFDCDCDC"
    SetPlayerName(Player(9), "TRIGSTR_858")
    SetPlayerName(Player($A), "Армия Тьмы")
    SetPlayerName(Player($B), "Армия Тьмы")
    SetPlayerColorBJ(Player($F), PLAYER_COLOR_LIGHT_BLUE, false)
    ForceAddPlayer(udg_Players_Enemy_Group, Player(9))
    ForceAddPlayer(udg_Players_Enemy_Group, Player($A))
    ForceAddPlayer(udg_Players_Enemy_Group, Player($B))
    SetForceAllianceStateBJ(udg_Players_Enemy_Group, udg_Players_Enemy_Group, 3)
    SetForceAllianceStateBJ(udg_Players_Enemy_Group, bj_FORCE_PLAYER[$C], 3)
    SetForceAllianceStateBJ(bj_FORCE_PLAYER[$C], udg_Players_Enemy_Group, 3)
    SetForceAllianceStateBJ(udg_Players_Enemy_Group, bj_FORCE_PLAYER[$F], 0)
    SetForceAllianceStateBJ(bj_FORCE_PLAYER[$F], udg_Players_Enemy_Group, 0)
    ForForce(udg_Players_Enemy_Group, function Trig_Players_Start_Script_Func034A)
endfunction

function InitTrig_Players_Start_Script
    gg_trg_Players_Start_Script = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Players_Start_Script, 2.)
    TriggerAddAction(gg_trg_Players_Start_Script, function Trig_Players_Start_Script_Actions)
endfunction
