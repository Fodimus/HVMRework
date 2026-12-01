local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = {}
  L4_2 = A0_2.root
  L4_2 = L4_2.depths_chaos_map
  L5_2 = L4_2.state
  L5_2 = L5_2.generate_seed
  L6_2 = A0_2.state
  L6_2 = L6_2.generate_counter
  L7_2 = {}
  L8_2 = {}
  L9_2 = ipairs
  L10_2 = L1_1.depths_chaos_battle_debuffs
  L10_2 = L10_2.by_id_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L7_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = L4_2.state
  L9_2 = L9_2.stage
  L10_2 = L1_1.depths_chaos_battle_settings
  L10_2 = L10_2.debuffs_amount_by_line
  L11_2 = L10_2[L9_2]
  if not L11_2 then
    L11_2 = 1
  end
  L12_2 = L6_2 * 111
  L12_2 = L5_2 + L12_2
  L13_2 = L2_1
  L14_2 = L12_2
  L13_2 = L13_2(L14_2)
  L14_2 = 1
  L15_2 = L11_2
  L16_2 = 1
  for L17_2 = L14_2, L15_2, L16_2 do
    L19_2 = L13_2
    L18_2 = L13_2.random
    L20_2 = 1
    L21_2 = #L7_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = L7_2[L18_2]
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L3_2
    L22_2 = L19_2.id
    L20_2(L21_2, L22_2)
    L20_2 = table
    L20_2 = L20_2.remove
    L21_2 = L7_2
    L22_2 = L18_2
    L20_2(L21_2, L22_2)
  end
  L6_2 = L6_2 + 1
  L14_2 = A0_2.state
  L14_2.generate_counter = L6_2
  return L3_2
end

L3_1.generate_debuff_variants = L4_1
return L3_1
