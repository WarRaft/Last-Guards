trigger gg_trg_Respawn_trees_Init = null

function Trig_Respawn_trees_Init_AddTree
    if GetDestructableTypeId(GetEnumDestructable()) == 'ATtr' or GetDestructableTypeId(GetEnumDestructable()) == 'ATtc' or GetDestructableTypeId(GetEnumDestructable()) == 'ZTtw' or GetDestructableTypeId(GetEnumDestructable()) == 'NTtw' or GetDestructableTypeId(GetEnumDestructable()) == 'WTst' or GetDestructableTypeId(GetEnumDestructable()) == 'CTtr' then
        TriggerRegisterDeathEvent(gg_trg_Respawn_trees, GetEnumDestructable())
    endif
endfunction

function Trig_Respawn_trees_Init_Actions
    EnumDestructablesInRect(GetWorldBounds(), null, function Trig_Respawn_trees_Init_AddTree)
endfunction

function InitTrig_Respawn_trees_Init
    gg_trg_Respawn_trees_Init = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Respawn_trees_Init, 5., false)
    TriggerAddAction(gg_trg_Respawn_trees_Init, function Trig_Respawn_trees_Init_Actions)
endfunction
