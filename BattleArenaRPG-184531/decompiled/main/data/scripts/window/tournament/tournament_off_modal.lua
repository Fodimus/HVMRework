local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.tournament.tournament_tab"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "window.tournament.tournament_modal"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L2_1.name = "tournament_off_modal"
L3_1 = "[tournament_off_window]"

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/tournament/tournament_off_window.layout"
  L1_2 = {}
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L1_2.tournament = L2_2
  A0_2.tabs = L1_2
end

L2_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "goto_tournament"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L2_1.on_show = L4_1

function L4_1(A0_2)
  local L1_2
end

L2_1.check_season_complete = L4_1

function L4_1(A0_2)
  local L1_2
end

L2_1.align_tabs = L4_1
return L2_1
