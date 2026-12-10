trigger gg_trg_InitHashtable = null

function Trig_InitHashtable_Actions
    udg_hash = InitHashtable()
endfunction

function InitTrig_InitHashtable
    gg_trg_InitHashtable = CreateTrigger()
    TriggerAddAction(gg_trg_InitHashtable, function Trig_InitHashtable_Actions)
endfunction
