trigger gg_trg_SpiritBreaker_Load = null

function InitTrig_SpiritBreaker_Load
    gg_trg_SpiritBreaker_Load = CreateTrigger()
    TriggerAddAction(gg_trg_SpiritBreaker_Load, function Trig_SpiritBreaker_Load_Actions)
endfunction
