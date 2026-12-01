local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = A4_2 or L7_2
  if not A4_2 then
    L7_2 = {}
  end
  L8_2 = ipairs
  L9_2 = L2_1.valid_stone_tags
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L7_2[L12_2]
    if not L13_2 and L12_2 ~= "fly" then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L6_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L3_1
  L9_2 = A2_2
  L8_2 = L8_2(L9_2)
  L9_2 = 1
  L10_2 = 3
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L8_2
    L13_2 = L8_2.random
    L15_2 = 1
    L16_2 = #L6_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L6_2[L13_2]
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L5_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L6_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
  end
  L9_2 = "hero_event_tags_drop_"
  L10_2 = A3_2.id
  L9_2 = L9_2 .. L10_2
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L10_2 = L10_2.drop_lists
  L11_2 = L10_2
  L10_2 = L10_2.get
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L10_2 = 0
  end
  L10_2 = L10_2 + 1
  L11_2 = A3_2.drop_list
  L11_2 = #L11_2
  if L10_2 > L11_2 then
    L10_2 = 1
  end
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L11_2 = L11_2.drop_lists
  L12_2 = L11_2
  L11_2 = L11_2.set
  L13_2 = L9_2
  L14_2 = L10_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = A0_2.state
  L12_2 = table
  L12_2 = L12_2.concat
  L13_2 = L5_2
  L14_2 = ";"
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.battle_tags = L12_2
  L11_2 = A0_2.state
  L12_2 = A3_2.id
  L11_2.tags_drop = L12_2
end

L4_1.generate_buff_variants = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.battle_tags = 0
  L1_2 = A0_2.state
  L1_2.tags_drop = 0
  L1_2 = A0_2.state
  L1_2.rerolls = 0
end

L4_1.on_buff_choose = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A0_2
  L2_2 = A0_2.get_tags_for_choose
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = A0_2.state
  L4_2 = L4_2.tags_drop
  L5_2 = L1_1.hero_event_tags_drop
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  if not L5_2 then
    return
  end
  L6_2 = "hero_event_tags_drop_"
  L7_2 = L4_2
  L6_2 = L6_2 .. L7_2
  L7_2 = A1_2.user
  L7_2 = L7_2.drop_lists
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = 1
  end
  L8_2 = L5_2.drop_list
  L8_2 = #L8_2
  if L7_2 > L8_2 then
    L7_2 = 1
  end
  L8_2 = L5_2.drop_list
  L8_2 = L8_2[L7_2]
  L9_2 = L5_2.drop
  L9_2 = L9_2.by_id
  L10_2 = L8_2.value
  L9_2 = L9_2[L10_2]
  L10_2 = L1_1.hero_event_battle_tags
  L10_2 = L10_2.by_quality
  L11_2 = L9_2.quality
  L10_2 = L10_2[L11_2]
  L11_2 = L10_2[1]
  if not L11_2 then
    L11_2 = L1_1.hero_event_battle_tags
    L11_2 = L11_2.by_id
    L11_2 = L11_2[1]
  end
  L12_2 = L11_2.id
  L13_2 = ipairs
  L14_2 = L2_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = A0_2[L12_2]
    L19_2 = {}
    L19_2.buff_id = L12_2
    L20_2 = L9_2.quality
    L19_2.quality = L20_2
    L19_2.tag = L17_2
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L3_2
    L22_2 = L19_2
    L20_2(L21_2, L22_2)
  end
  return L3_2
end

L4_1.create_tags_for_choose = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2.state
  L2_2 = L2_2.tags_drop
  L3_2 = L1_1.hero_event_tags_drop
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.state
  L4_2 = L4_2.battle_tags
  if L4_2 == 0 or not L3_2 then
    return L1_2
  else
    L4_2 = string
    L4_2 = L4_2.gmatch
    L5_2 = A0_2.state
    L5_2 = L5_2.battle_tags
    L6_2 = "([^;]+)"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L1_2
end

L4_1.get_tags_for_choose = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_tags_for_choose
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[1]
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "[hero_event] choose random battle tag"
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.create_tags_for_choose
    L5_2 = A1_2.ds
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2[1]
    if L4_2 then
      L5_2 = L4_2.buff_id
      L5_2 = A0_2[L5_2]
      L7_2 = L5_2
      L6_2 = L5_2.set_data
      L8_2 = L4_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = A0_2
    L5_2 = A0_2.on_buff_choose
    L5_2(L6_2)
  end
end

L4_1.on_battle_start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_tags_for_choose
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L2_2[L8_2] = true
  end
  L4_2 = A0_2.state
  L4_2 = L4_2.tags_drop
  L5_2 = A0_2.state
  L5_2 = L5_2.rerolls
  L5_2 = L5_2 + 1
  L6_2 = L1_1.hero_event_tags_drop
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  L7_2 = A1_2.ds
  L7_2 = L7_2.hero_event_enemy_map
  L8_2 = L7_2.state
  L8_2 = L8_2.level
  L9_2 = L7_2.state
  L9_2 = L9_2.generate_seed
  L8_2 = L8_2 * L9_2
  L9_2 = 100500 * L5_2
  L8_2 = L8_2 + L9_2
  L10_2 = A0_2
  L9_2 = A0_2.generate_buff_variants
  L11_2 = A1_2
  L12_2 = L8_2
  L13_2 = L6_2
  L14_2 = L2_2
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = A0_2.state
  L9_2.rerolls = L5_2
end

L4_1.reroll_buff_variants = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.dump
    L8_2 = L8_2(L9_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L1_2
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = L8_2.buff_id
    L2_2[L9_2] = true
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.buff_id
    L3_3 = A1_3.buff_id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_all = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L1_2 = A0_2.get_all
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L9_2 = ipairs
    L10_2 = L7_2.tags
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L2_2[L13_2]
      if not L14_2 then
        L14_2 = {}
        L2_2[L13_2] = L14_2
      end
      L14_2 = L2_2[L13_2]
      L15_2 = L14_2.add_hp
      if not L15_2 then
        L15_2 = 0
      end
      L16_2 = L8_2.add_hp
      L15_2 = L15_2 + L16_2
      L14_2.add_hp = L15_2
      L15_2 = L14_2.add_dmg
      if not L15_2 then
        L15_2 = 0
      end
      L16_2 = L8_2.add_dmg
      L15_2 = L15_2 + L16_2
      L14_2.add_dmg = L15_2
    end
  end
  return L2_2
end

L4_1.dump = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L2_1.valid_stone_tags
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 ~= "fly" then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L3_2 = L3_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.random_element
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.random_element
  L7_2 = L1_1.hero_event_battle_tags
  L7_2 = L7_2.by_id_sorted
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L5_2.id
  L6_2.buff_id = L7_2
  L6_2.tag = L4_2
  L7_2 = L5_2.quality
  L6_2.quality = L7_2
  return L6_2
end

L4_1.generate_random_tag = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_all
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.random_element
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L3_2
    L5_2 = L3_2.random_element
    L7_2 = L4_2.tags
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = {}
    L7_2 = L4_2.buff_id
    L6_2.buff_id = L7_2
    L6_2.tag = L5_2
    L7_2 = L4_2.quality
    L6_2.quality = L7_2
    return L6_2
  end
  L5_2 = nil
  return L5_2
end

L4_1.get_tag_for_subtract = L5_1
return L4_1
