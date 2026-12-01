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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = {}
  L5_2 = A2_2
  L4_2 = A2_2.get_rooms_by_type
  L6_2 = "buff"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.depths_chaos_map
  L6_2 = L5_2.state
  L6_2 = L6_2.generate_seed
  L7_2 = A0_2.state
  L7_2 = L7_2.generate_counter
  L8_2 = {}
  L9_2 = {}
  L10_2 = ipairs
  L11_2 = L1_1.depths_chaos_battle_buffs
  L11_2 = L11_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L8_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L9_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  L10_2 = ipairs
  L11_2 = L4_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = {}
    L3_2[L14_2] = L15_2
    L15_2 = L7_2 * 111
    L15_2 = L6_2 + L15_2
    L16_2 = L2_1
    L17_2 = L15_2
    L16_2 = L16_2(L17_2)
    L17_2 = 1
    L18_2 = 3
    L19_2 = 1
    for L20_2 = L17_2, L18_2, L19_2 do
      L22_2 = L16_2
      L21_2 = L16_2.random
      L23_2 = 1
      L24_2 = #L8_2
      L21_2 = L21_2(L22_2, L23_2, L24_2)
      L22_2 = L8_2[L21_2]
      L23_2 = table
      L23_2 = L23_2.insert
      L24_2 = L3_2[L14_2]
      L25_2 = L22_2.id
      L23_2(L24_2, L25_2)
      L23_2 = table
      L23_2 = L23_2.remove
      L24_2 = L8_2
      L25_2 = L21_2
      L23_2(L24_2, L25_2)
    end
    L7_2 = L7_2 + 1
    L17_2 = L0_1.copy_list
    L18_2 = L9_2
    L17_2 = L17_2(L18_2)
    L8_2 = L17_2
  end
  L10_2 = A0_2.state
  L10_2.generate_counter = L7_2
  return L3_2
end

L3_1.generate_buff_variants = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2[A1_2]
  L5_2 = L3_2
  L4_2 = L3_2.set_data
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L3_1.choose_buff = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.exist
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L10_2 = L6_2
      L9_2 = L6_2.dump
      L9_2, L10_2 = L9_2(L10_2)
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L3_1.get_all = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.random
  L5_2 = 1
  L6_2 = L1_1.depths_chaos_battle_buffs
  L6_2 = L6_2.by_id_sorted
  L6_2 = #L6_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_1.depths_chaos_battle_buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  return L4_2
end

L3_1.get_random_buff = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L2_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L1_1.depths_chaos_battle_buffs
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = 1
  L7_2 = A2_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = L3_2
    L10_2 = L3_2.random
    L12_2 = 1
    L13_2 = #L4_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L4_2[L10_2]
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L5_2
    L14_2 = L11_2.id
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L4_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
  end
  return L5_2
end

L3_1.get_random_buffs_list = L4_1
return L3_1
