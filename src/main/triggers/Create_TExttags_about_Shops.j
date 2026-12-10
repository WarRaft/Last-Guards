trigger gg_trg_Create_TExttags_about_Shops = null

function Trig_Create_TExttags_about_Shops_Actions
    CreateTexttag("|cFF00C850Барахолка|r", .03, $FF, 2050., -5100., .0, .0, .0, 9999999.)
    CreateTexttag("|cFF00C850Экипировка|r", .03, $FF, 2050., -5250., .0, .0, .0, 99999999.)
    CreateTexttag("|cFFFF8C00Броня и Доспехи|r", .03, $FF, 2050., -5400., .0, .0, .0, 99999999.)
    CreateTexttag("|cFF9600FFВооружение|r", .03, $FF, 2050., -5660., .0, .0, .0, 99999999.)
    CreateTexttag("|cFF6464FAТайник Странника|r", .03, $FF, 2050., -5900., .0, .0, .0, 9999999.)
    CreateTexttag("|cFF6464FAМагические Артефакты|r", .03, $FF, 2050., -6130., .0, .0, .0, 999999.)
endfunction

function InitTrig_Create_TExttags_about_Shops
    gg_trg_Create_TExttags_about_Shops = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Create_TExttags_about_Shops, 9.)
    TriggerAddAction(gg_trg_Create_TExttags_about_Shops, function Trig_Create_TExttags_about_Shops_Actions)
endfunction
