local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "fortune_take_progress_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "fortune_action"
  L5_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "fortune_action not active"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.fortune
  L5_2 = L3_2
  L4_2 = L3_2.get_progress
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_need_progress
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 < L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "fortune not ready by progress"
    L6_2(L7_2)
  end
  L6_2 = {}
  A0_2.rewards = L6_2
  L6_2 = L2_1.fortune_settings
  L6_2 = L6_2.progress_chest_type
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L8_2 = L7_2
  L7_2 = L7_2.get_current_league
  L9_2 = A1_2.exec_time
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  L9_2 = L2_1.pvp_arena_leagues
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L7_2]
  if L9_2 then
    L10_2 = L9_2.chest_level
    L8_2 = L10_2 or L8_2
    if not L10_2 then
    end
  end
  L10_2 = {}
  L10_2.type = L6_2
  L10_2.level = L8_2
  A0_2.chest = L10_2
  L10_2 = L3_1.generate
  L11_2 = A1_2
  L12_2 = {}
  L12_2.type = L6_2
  L12_2.level = L8_2
  L12_2.mechanics = "fortune"
  L13_2 = A0_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = ipairs
  L12_2 = L10_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = A0_2
    L16_2 = A0_2.add_item
    L18_2 = A1_2
    L19_2 = L15_2
    L20_2 = {}
    L16_2(L17_2, L18_2, L19_2, L20_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A0_2.rewards
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
  end
  L11_2 = L3_2.info
  L12_2 = L4_2 - L5_2
  L11_2.legend_progress = L12_2
  L12_2 = L3_2
  L11_2 = L3_2.get_legend_taken
  L13_2 = A1_2.exec_time
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L3_2.info
  L13_2 = L11_2 + 1
  L12_2.legend_taken = L13_2
end

L4_1.execute_impl = L5_1
return L4_1
