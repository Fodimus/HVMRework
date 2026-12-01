local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.is_win
  if L3_2 then
    L3_2 = A2_2.buff_def
    L3_2 = L3_2.storage_id
    A0_2.win = L3_2
  end
  L3_2 = L1_1.hero_event_fortune_slots
  L3_2 = L3_2.by_id
  L4_2 = A2_2.slot_id
  L3_2 = L3_2[L4_2]
  L4_2 = "generate_"
  L5_2 = L3_2.type
  L6_2 = "_slot"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L4_2 = A0_2[L4_2]
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2.buff_def
  L4_2(L5_2, L6_2, L7_2)
end

L2_1.generate_slot = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 1
  L4_2 = A2_2.type
  if L4_2 == "relic" then
    L4_2 = A0_2.root
    L4_2 = L4_2.hero_event_battle_buffs
    L6_2 = L4_2
    L5_2 = L4_2.generate_relic_by_quality
    L7_2 = A1_2
    L8_2 = A2_2.arg
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.merge_data_to_str
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L6_2
  else
    L4_2 = A2_2.type
    if L4_2 == "tag" then
      L4_2 = A0_2.root
      L4_2 = L4_2.hero_event_battle_tags
      L6_2 = L4_2
      L5_2 = L4_2.generate_random_tag
      L7_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = A0_2
      L6_2 = A0_2.merge_data_to_str
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L3_2 = L6_2
    else
      L4_2 = A2_2.type
      if L4_2 == "hire" then
        L4_2 = A0_2.root
        L4_2 = L4_2.hero_event_mercenary
        L6_2 = L4_2
        L5_2 = L4_2.get_random_mercenary
        L7_2 = A1_2
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = A0_2.root
        L7_2 = L6_2
        L6_2 = L6_2.get_context
        L6_2 = L6_2(L7_2)
        L7_2 = L6_2.ds
        L7_2 = L7_2.user
        L8_2 = L7_2
        L7_2 = L7_2.get_team_level
        L7_2 = L7_2(L8_2)
        L9_2 = A0_2
        L8_2 = A0_2.merge_data_to_str
        L10_2 = {}
        L10_2.buff_id = L5_2
        L10_2.quality = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        L3_2 = L8_2
      end
    end
  end
  L4_2 = A2_2.storage_id
  L5_2 = "slot_"
  L6_2 = L4_2
  L5_2 = L5_2 .. L6_2
  A0_2[L5_2] = L3_2
end

L2_1.generate_positive_slot = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 1
  L4_2 = A2_2.type
  if L4_2 == "relic" then
    L4_2 = A0_2.root
    L4_2 = L4_2.hero_event_battle_buffs
    L6_2 = L4_2
    L5_2 = L4_2.get_relic_for_subtract
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.merge_data_to_str
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L6_2
  else
    L4_2 = A2_2.type
    if L4_2 == "tag" then
      L4_2 = A0_2.root
      L4_2 = L4_2.hero_event_battle_tags
      L6_2 = L4_2
      L5_2 = L4_2.get_tag_for_subtract
      L7_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = A0_2
      L6_2 = A0_2.merge_data_to_str
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L3_2 = L6_2
    end
  end
  L4_2 = A2_2.storage_id
  L5_2 = "slot_"
  L6_2 = L4_2
  L5_2 = L5_2 .. L6_2
  A0_2[L5_2] = L3_2
end

L2_1.generate_negative_slot = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.buff_id
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_2.quality
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L2_2.stars
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L2_2.tag
  if not L6_2 then
    L6_2 = "none"
  end
  L7_2 = L3_2
  L8_2 = ":"
  L9_2 = L4_2
  L10_2 = ":"
  L11_2 = L5_2
  L12_2 = ":"
  L13_2 = L6_2
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
  return L7_2
end

L2_1.merge_data_to_str = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = {}
  L2_2 = nil
  L3_2 = tonumber
  L4_2 = A0_2.win
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L1_1.hero_event_fortune_slots
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ipairs
    L10_2 = L8_2.buff
    L10_2 = L10_2.by_id_sorted
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.storage_id
      L15_2 = "slot_"
      L16_2 = L14_2
      L15_2 = L15_2 .. L16_2
      L15_2 = A0_2[L15_2]
      if L15_2 ~= 0 then
        L16_2 = string
        L16_2 = L16_2.match
        L17_2 = L15_2
        L18_2 = "^([%d_]+):([%d_]+):([%d_]+):([%w_]+)"
        L16_2, L17_2, L18_2, L19_2 = L16_2(L17_2, L18_2)
        L20_2 = {}
        L21_2 = L13_2.type
        L20_2.type = L21_2
        L20_2.buff_def = L13_2
        L21_2 = L8_2.type
        L20_2.slot_type = L21_2
        L21_2 = tonumber
        L22_2 = L16_2
        L21_2 = L21_2(L22_2)
        L20_2.buff_id = L21_2
        L21_2 = tonumber
        L22_2 = L17_2
        L21_2 = L21_2(L22_2)
        L20_2.quality = L21_2
        L21_2 = tonumber
        L22_2 = L18_2
        L21_2 = L21_2(L22_2)
        L20_2.stars = L21_2
        L20_2.tag = L19_2
        L21_2 = L20_2.buff_id
        if L21_2 == 0 then
          L20_2.buff_id = nil
          L20_2.quality = nil
          L20_2.stars = nil
          L20_2.stars = nil
        end
        L21_2 = L13_2.type
        if L21_2 == "hire" then
          L21_2 = tonumber
          L22_2 = L16_2
          L21_2 = L21_2(L22_2)
          L20_2.mercenary = L21_2
          L21_2 = tonumber
          L22_2 = L17_2
          L21_2 = L21_2(L22_2)
          L20_2.hero_level = L21_2
        else
          L21_2 = L13_2.type
          if L21_2 == "relic" then
            L21_2 = L20_2.buff_id
            if L21_2 then
              L21_2 = L1_1.hero_event_battle_buffs
              L21_2 = L21_2.by_id
              L22_2 = L20_2.buff_id
              L21_2 = L21_2[L22_2]
              L22_2 = L1_1
              L23_2 = L22_2
              L22_2 = L22_2.get_relic_def
              L24_2 = L21_2.skill_id
              L25_2 = L20_2.quality
              L26_2 = L20_2.stars
              L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
              L20_2.relic_def = L22_2
            end
          end
        end
        if L14_2 == L3_2 then
          L20_2.is_win = true
          L2_2 = true
        end
        L21_2 = table
        L21_2 = L21_2.insert
        L22_2 = L1_2
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
      end
    end
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L2_1.get_rewards = L3_1
return L2_1
