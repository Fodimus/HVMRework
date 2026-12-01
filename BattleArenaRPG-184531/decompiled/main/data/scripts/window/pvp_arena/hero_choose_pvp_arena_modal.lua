local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_choose.hero_choose_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.name = "pvp_arena_hero_choose"

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = "pvp_arena"
  end
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L2_1.setup_window_type = L3_1

function L3_1(A0_2, ...)
  local L1_2
end

L2_1.fill_enemies = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L2_1.baseclass
  L3_2 = L3_2.set_next_btn_enabled
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "next"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.stateSelected = L2_2
end

L2_1.set_next_btn_enabled = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_notification_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["server_is_update.popup"]
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L2_1.show_lock_battle_popup = L3_1
return L2_1
