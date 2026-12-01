local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.mail_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_island_mine_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inbox
  L3_2 = A0_2.args
  L3_2 = L3_2.mail_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_text_params
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league_level
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2.chest_icon
  L7_2 = {}
  L7_2.type = L6_2
  L7_2.level = L5_2
  L8_2 = {}
  A0_2.rewards = L8_2
  A0_2.chest = L7_2
  L8_2 = L2_1.generate
  L9_2 = A1_2
  L10_2 = L0_1.merge
  L11_2 = L7_2
  L12_2 = {}
  L12_2.mechanics = "islands"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  A0_2.chest_drop = L8_2
  L8_2 = ipairs
  L9_2 = A0_2.chest_drop
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = A0_2
    L13_2 = A0_2.add_item
    L15_2 = A1_2
    L16_2 = L12_2
    L17_2 = {}
    L13_2(L14_2, L15_2, L16_2, L17_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.rewards
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.inbox
  L9_2 = L8_2
  L8_2 = L8_2.remove_mail
  L10_2 = A0_2.args
  L10_2 = L10_2.mail_id
  L8_2(L9_2, L10_2)
end

L3_1.execute_impl = L4_1
return L3_1
