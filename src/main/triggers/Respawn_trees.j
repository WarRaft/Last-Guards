trigger gg_trg_Respawn_trees = null

function Trig_Respawn_trees_With_Wait_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    destructable tree = LoadDestructableHandle(udg_hash, h, 1)
    DestructableRestoreLife(tree, GetDestructableMaxLife(tree), true)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Respawn_trees_Actions
    destructable tree = GetTriggerDestructable()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveDestructableHandle(udg_hash, h, 1, tree)
    TimerStart(t, 120., false, function Trig_Respawn_trees_With_Wait_Actions)
endfunction

function InitTrig_Respawn_trees
    gg_trg_Respawn_trees = CreateTrigger()
    TriggerAddAction(gg_trg_Respawn_trees, function Trig_Respawn_trees_Actions)
endfunction
