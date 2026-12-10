trigger gg_trg_Init_Potion_System = null

function Trig_Init_Potion_System_Actions
    udg_Potion_Effect[1] = "war3mapImported\\Item_Potion_TinyGreen.mdl"
    udg_Potion_Type[1] = "life"
    udg_Potion_Heal_Amount[1] = 80
    udg_Potion_Size[1] = 1.2
    udg_Potion_Effect[2] = "war3mapImported\\Item_Potion_TinyBlue.mdl"
    udg_Potion_Type[2] = "mana"
    udg_Potion_Heal_Amount[2] = 55
    udg_Potion_Size[2] = 1.2
    udg_Potion_Effect[3] = "war3mapImported\\Item_Potion_SmallGreen.mdl"
    udg_Potion_Type[3] = "life"
    udg_Potion_Heal_Amount[3] = $A0
    udg_Potion_Size[3] = 1.35
    udg_Potion_Effect[4] = "war3mapImported\\Item_Potion_SmallBlue.mdl"
    udg_Potion_Type[4] = "mana"
    udg_Potion_Heal_Amount[4] = 'x'
    udg_Potion_Size[4] = 1.35
    udg_Potion_Effect[5] = "war3mapImported\\Item_Potion_BigGreen.mdl"
    udg_Potion_Type[5] = "life"
    udg_Potion_Heal_Amount[5] = 305
    udg_Potion_Size[5] = 1.4
    udg_Potion_Effect[6] = "war3mapImported\\Item_Potion_BigBlue.mdl"
    udg_Potion_Type[6] = "mana"
    udg_Potion_Heal_Amount[6] = $DC
    udg_Potion_Size[6] = 1.4
    udg_Potion_Effect[7] = "war3mapImported\\Item_Potion_LargeGreen.mdl"
    udg_Potion_Type[7] = "life"
    udg_Potion_Heal_Amount[7] = 555
    udg_Potion_Size[7] = 1.55
    udg_Potion_Effect[8] = "war3mapImported\\Item_Potion_LargeBlue.mdl"
    udg_Potion_Type[8] = "mana"
    udg_Potion_Heal_Amount[8] = 405
    udg_Potion_Size[8] = 1.55
endfunction

function InitTrig_Init_Potion_System
    gg_trg_Init_Potion_System = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Init_Potion_System, 1., false)
    TriggerAddAction(gg_trg_Init_Potion_System, function Trig_Init_Potion_System_Actions)
endfunction
