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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = 1
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = 25
  L6_2 = L1_1.hero_event_battle_buffs
  L6_2 = L6_2.by_id_sorted
  L6_2 = #L6_2
  L6_2 = L6_2 - 10
  L4_2 = L4_2(L5_2, L6_2)
  while true do
    L5_2 = #L2_2
    if not (L4_2 > L5_2) then
      break
    end
    L5_2 = L2_1
    L6_2 = A1_2 + L3_2
    L5_2 = L5_2(L6_2)
    L7_2 = L5_2
    L6_2 = L5_2.random
    L8_2 = 1
    L9_2 = L1_1.hero_event_battle_buffs
    L9_2 = L9_2.by_id_sorted
    L9_2 = #L9_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L3_2 = L3_2 + 1
    L7_2 = L1_1.hero_event_battle_buffs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L7_2 = L7_2.general
    if not L7_2 then
      L7_2 = #L2_2
      if L7_2 == 0 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L2_2
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      else
        L7_2 = 0
        L8_2 = ipairs
        L9_2 = L2_2
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          if L12_2 ~= L6_2 then
            L7_2 = L7_2 + 1
          end
        end
        L8_2 = #L2_2
        if L7_2 == L8_2 then
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = L2_2
          L10_2 = L6_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  return L2_2
end

L3_1.set_season_list_ids_relics = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = A4_2 or nil
  if not A4_2 then
    L5_2 = {}
  end
  L6_2 = {}
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  L10_2 = ipairs
  L11_2 = L1_1.hero_event_battle_buffs
  L11_2 = L11_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.id
    L15_2 = L5_2[L15_2]
    if not L15_2 then
      L15_2 = L14_2.general
      if L15_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L9_2
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
        L15_2 = L14_2.id
        L15_2 = A0_2[L15_2]
        L17_2 = L15_2
        L16_2 = L15_2.can_upgrade
        L18_2 = A3_2
        L16_2 = L16_2(L17_2, L18_2)
        if L16_2 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L8_2
          L18_2 = L14_2
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  L11_2 = A0_2
  L10_2 = A0_2.set_season_list_ids_relics
  L12_2 = A1_2.ds
  L12_2 = L12_2.hero_event_mercenary
  L12_2 = L12_2.state
  L12_2 = L12_2.season_seed
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = ipairs
  L12_2 = L10_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L1_1.hero_event_battle_buffs
    L16_2 = L16_2.by_id
    L16_2 = L16_2[L15_2]
    L17_2 = L16_2.id
    L17_2 = L5_2[L17_2]
    if not L17_2 then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L9_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
      L17_2 = L16_2.id
      L17_2 = A0_2[L17_2]
      L19_2 = L17_2
      L18_2 = L17_2.can_upgrade
      L20_2 = A3_2
      L18_2 = L18_2(L19_2, L20_2)
      if L18_2 then
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L8_2
        L20_2 = L16_2
        L18_2(L19_2, L20_2)
      end
    end
  end
  L11_2 = #L8_2
  if L11_2 < 3 then
    L8_2 = L9_2
  end
  L11_2 = "hero_event_drop_"
  L12_2 = A3_2.id
  L11_2 = L11_2 .. L12_2
  L12_2 = A1_2.ds
  L12_2 = L12_2.user
  L12_2 = L12_2.drop_lists
  L13_2 = L12_2
  L12_2 = L12_2.get
  L14_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2)
  if not L12_2 then
    L12_2 = 0
  end
  L12_2 = L12_2 + 1
  L13_2 = A1_2.ds
  L13_2 = L13_2.user
  L13_2 = L13_2.drop_lists
  L14_2 = L13_2
  L13_2 = L13_2.set
  L15_2 = L11_2
  L16_2 = L12_2
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L2_1
  L14_2 = 2025 * L12_2
  L14_2 = A2_2 + L14_2
  L13_2 = L13_2(L14_2)
  L14_2 = 1
  L15_2 = 3
  L16_2 = 1
  for L17_2 = L14_2, L15_2, L16_2 do
    L19_2 = L13_2
    L18_2 = L13_2.random
    L20_2 = 1
    L21_2 = #L8_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = L8_2[L18_2]
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L6_2
    L22_2 = L19_2.id
    L20_2(L21_2, L22_2)
    L20_2 = table
    L20_2 = L20_2.remove
    L21_2 = L8_2
    L22_2 = L18_2
    L20_2(L21_2, L22_2)
  end
  L14_2 = A0_2.state
  L15_2 = table
  L15_2 = L15_2.concat
  L16_2 = L6_2
  L17_2 = ";"
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.battle_buffs = L15_2
  L14_2 = A0_2.state
  L15_2 = A3_2.id
  L14_2.buff_drop = L15_2
end

L3_1.generate_buff_variants = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.battle_buffs = 0
  L1_2 = A0_2.state
  L1_2.buff_drop = 0
  L1_2 = A0_2.state
  L1_2.rerolls = 0
end

L3_1.on_buff_choose = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_buffs_for_choose
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2.state
  L3_2 = L3_2.buff_drop
  L4_2 = L1_1.hero_event_buffs_drop
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    return
  end
  L5_2 = ipairs
  L6_2 = L1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2[L9_2]
    L12_2 = L10_2
    L11_2 = L10_2.create_update_buff
    L13_2 = L4_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L2_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  return L2_2
end

L3_1.create_buffs_for_choose = L4_1

function L4_1(A0_2)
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

L3_1.get_all = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = A0_2.state
  L2_2 = L2_2.buff_drop
  L3_2 = L1_1.hero_event_buffs_drop
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.state
  L4_2 = L4_2.battle_buffs
  if L4_2 == 0 or not L3_2 then
    return L1_2
  else
    L4_2 = string
    L4_2 = L4_2.gmatch
    L5_2 = A0_2.state
    L5_2 = L5_2.battle_buffs
    L6_2 = "([^;]+)"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = tonumber
      L11_2 = L7_2
      L10_2, L11_2 = L10_2(L11_2)
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  return L1_2
end

L3_1.get_buffs_for_choose = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_buffs_for_choose
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[1]
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "[hero_event] choose random battle buff"
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.create_buffs_for_choose
    L3_2 = L3_2(L4_2)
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

L3_1.on_battle_start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_buffs_for_choose
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L2_2[L8_2] = true
  end
  L4_2 = A0_2.state
  L4_2 = L4_2.buff_drop
  L5_2 = A0_2.state
  L5_2 = L5_2.rerolls
  L5_2 = L5_2 + 1
  L6_2 = L1_1.hero_event_buffs_drop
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

L3_1.reroll_buff_variants = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = L1_1.hero_event_buffs_drop
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = "hero_event_drop_"
    L8_2 = L6_2.id
    L7_2 = L7_2 .. L8_2
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L8_2 = L8_2.drop_lists
    L9_2 = L8_2
    L8_2 = L8_2.set
    L10_2 = L7_2
    L11_2 = 0
    L8_2(L9_2, L10_2, L11_2)
  end
end

L3_1.reset_seed_counter = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = {}
  L4_2 = {}
  L4_2.max_quality = 6
  L4_2.min_quality = A2_2
  L4_2.min_star = 1
  L4_2.max_star = 2
  L4_2.upgrade_value = 1
  L6_2 = A0_2
  L5_2 = A0_2.set_season_list_ids_relics
  L7_2 = A0_2.root
  L7_2 = L7_2.hero_event_mercenary
  L7_2 = L7_2.state
  L7_2 = L7_2.season_seed
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L1_1.hero_event_battle_buffs
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.general
    if L11_2 then
      L11_2 = L10_2.id
      L11_2 = A0_2[L11_2]
      L13_2 = L11_2
      L12_2 = L11_2.can_upgrade
      L14_2 = L4_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L3_2
        L14_2 = L10_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L1_1.hero_event_battle_buffs
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L12_2 = L11_2.id
    L12_2 = A0_2[L12_2]
    L14_2 = L12_2
    L13_2 = L12_2.can_upgrade
    L15_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2)
    if L13_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L3_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
  end
  L6_2 = L2_1
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.random_element
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.id
  L8_2.buff_id = L9_2
  L9_2 = L4_2.min_star
  L8_2.stars = L9_2
  L10_2 = L6_2
  L9_2 = L6_2.random
  L11_2 = L4_2.min_quality
  L12_2 = L4_2.max_quality
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2.quality = L9_2
  L9_2 = L7_2.id
  L9_2 = A0_2[L9_2]
  L11_2 = L9_2
  L10_2 = L9_2.exist
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L11_2 = L9_2
    L10_2 = L9_2.dump
    L10_2 = L10_2(L11_2)
    L11_2 = L10_2.quality
    L12_2 = L4_2.max_quality
    if L11_2 == L12_2 then
      L11_2 = L4_2.max_star
      L8_2.stars = L11_2
      L11_2 = L4_2.max_quality
      L8_2.quality = L11_2
    else
      L12_2 = L6_2
      L11_2 = L6_2.random
      L13_2 = L10_2.quality
      L13_2 = L13_2 + 1
      L14_2 = L4_2.max_quality
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L8_2.quality = L11_2
    end
  end
  L10_2 = L1_1
  L11_2 = L10_2
  L10_2 = L10_2.get_relic_def
  L12_2 = L9_2.def
  L12_2 = L12_2.skill_id
  L13_2 = L8_2.quality
  L14_2 = L8_2.stars
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L8_2.relic_def = L10_2
  return L8_2
end

L3_1.generate_relic_by_quality = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_all
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.random_element
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2 or L5_2
  if not L4_2 then
    L5_2 = {}
  end
  return L5_2
end

L3_1.get_relic_for_subtract = L4_1
return L3_1
