local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L7_1.is_enum = "currency"
L6_1.type = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_pet_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.pets
  L3_2 = A0_2.args
  L3_2 = L3_2.type
  L4_2 = L4_1.assignments_summon_type
  L4_2 = L4_2._tostring
  L4_2 = L4_2[L3_2]
  L5_2 = L2_1.assignments_summon
  L5_2 = L5_2.by_type
  L5_2 = L5_2[L4_2]
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_2.need_arena
  if L6_2 < L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "low arena league"
    L7_2(L8_2)
  end
  L7_2 = L5_2.price
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.resources
  L8_2 = L8_2.pet_coins
  if L7_2 > L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "need more pet_coins"
    L9_2(L10_2)
  end
  L10_2 = L2_2
  L9_2 = L2_2.spend_coins
  L11_2 = L7_2
  L12_2 = A1_2.exec_time
  L13_2 = A0_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = {}
  A0_2.rewards = L9_2
  A0_2.chest_price = L7_2
  A0_2.summon_type = L3_2
  L9_2 = 1
  L10_2 = L2_1.pvp_arena_leagues
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L6_2]
  if L10_2 then
    L11_2 = L10_2.chest_level
    L9_2 = L11_2 or L9_2
    if not L11_2 then
    end
  end
  L11_2 = L5_2.pet_arena
  if L9_2 > L11_2 then
    L9_2 = L5_2.pet_arena
  end
  L11_2 = L5_2.chest_def
  L12_2 = L11_2.type
  L13_2 = {}
  L13_2.type = L12_2
  L13_2.level = L9_2
  L13_2.mechanics = "pets"
  A0_2.chest = L13_2
  L14_2 = L3_1.generate
  L15_2 = A1_2
  L16_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = ipairs
  L16_2 = L14_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = A0_2.rewards
    L22_2 = L19_2
    L20_2(L21_2, L22_2)
  end
  L15_2 = ipairs
  L16_2 = A0_2.rewards
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L21_2 = A0_2
    L20_2 = A0_2.add_item
    L22_2 = A1_2
    L23_2 = L19_2
    L24_2 = {}
    L20_2(L21_2, L22_2, L23_2, L24_2)
  end
end

L5_1.execute_impl = L6_1
return L5_1
