local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.pvp_arena.pvp_arena_chest_opening_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.name = "minigame_tower_chest_opening"

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.get_chest_anim_data
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2.animation_name = "/images/scenes/dungeon/map/chest.nxa"
  return L1_2
end

L2_1.get_chest_anim_data = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.money_widgets = L1_2
end

L2_1.prepare_money_widgets = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = {}
  L3_2 = "add_gold_label_button"
  L4_2 = "add_crystals_label_button"
  L5_2 = "currency_label_root"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
  end
end

L2_1.on_show = L3_1
return L2_1
