local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = 604800
L7_1 = 3
L8_1 = {}
L9_1 = "vip_tree"
L10_1 = "legend_packs"
L11_1 = "global_sale"
L12_1 = "event_sale"
L13_1 = "rewards_road"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L8_1[4] = L12_1
L8_1[5] = L13_1
L9_1 = {}
L10_1 = "treasure"
L11_1 = "fortune"
L12_1 = "guild_battle_pass"
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L10_1 = {}
L10_1.past = 2
L10_1.active = 3
L10_1.future = 1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = {}
  L2_2.active = L3_2
  L3_2 = {}
  L2_2.future = L3_2
  L3_2 = {}
  L2_2.past = L3_2
  L3_2 = {}
  L2_2.restore = L3_2
  L1_2.skin_rnd = L2_2
  L2_2 = {}
  L3_2 = {}
  L2_2.active = L3_2
  L3_2 = {}
  L2_2.future = L3_2
  L3_2 = {}
  L2_2.past = L3_2
  L3_2 = {}
  L2_2.restore = L3_2
  L1_2.skin = L2_2
  L2_2 = {}
  L3_2 = {}
  L3_2.id = A0_2
  L4_2 = L2_1.extra_reward_type
  L4_2 = L4_2.skin_rnd
  L3_2.type = L4_2
  L2_2[1] = L3_2
  L3_2 = L1_1.skins_random_lists
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A0_2]
  L4_2 = ipairs
  L5_2 = L3_2.skins
  L5_2 = L5_2.by_variant_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = {}
    L12_2 = L8_2.id
    L11_2.id = L12_2
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2.skin
    L11_2.type = L12_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = L5_1.add_exeption
  L5_2 = L1_2
  L6_2 = "active"
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  return L1_2
end

L5_1.get_fake_exeption = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2[L7_2]
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.get_id
      L10_2, L11_2 = L10_2(L11_2)
      if L10_2 == A1_2 then
        L13_2 = L9_2
        L12_2 = L9_2.clear_old
        L14_2 = A2_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_exeptions
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_skins_random_list
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 0
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = A3_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.linked
    if not L13_2 then
      L13_2 = L12_2.type
      if L13_2 == "legend" then
        L7_2 = L7_2 + 1
      else
        L6_2 = L6_2 + 1
      end
    end
  end
  L8_2 = L5_2.l
  L8_2 = #L8_2
  L9_2 = L5_2.c
  L9_2 = #L9_2
  L11_2 = A0_2
  L10_2 = A0_2.filtered_variants
  L12_2 = L5_2
  L13_2 = L4_2
  L14_2 = "c"
  L15_2 = L6_2
  L16_2 = L9_2
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L11_2 = A0_2
  L10_2 = A0_2.filtered_variants
  L12_2 = L5_2
  L13_2 = L4_2
  L14_2 = "l"
  L15_2 = L7_2
  L16_2 = L8_2
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L10_2 = 100500 * A2_2
  L11_2 = L4_1
  L12_2 = L10_2
  L11_2 = L11_2(L12_2)
  L12_2 = {}
  L13_2 = {}
  L14_2 = ipairs
  L15_2 = A3_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L18_2.linked
    if not L19_2 then
      L19_2 = nil
      L20_2 = L18_2.type
      if L20_2 == "legend" then
        L21_2 = L11_2
        L20_2 = L11_2.random
        L22_2 = 1
        L23_2 = L5_2.l
        L23_2 = #L23_2
        L20_2 = L20_2(L21_2, L22_2, L23_2)
        L21_2 = L5_2.l
        L19_2 = L21_2[L20_2]
        L21_2 = table
        L21_2 = L21_2.remove
        L22_2 = L5_2.l
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
        L7_2 = L7_2 - 1
        if 0 < L7_2 then
          L21_2 = L5_1.get_fake_exeption
          L22_2 = L19_2
          L21_2 = L21_2(L22_2)
          L23_2 = A0_2
          L22_2 = A0_2.filtered_variants
          L24_2 = L5_2
          L25_2 = L21_2
          L26_2 = "l"
          L27_2 = L7_2
          L22_2(L23_2, L24_2, L25_2, L26_2, L27_2)
        end
      else
        L21_2 = L11_2
        L20_2 = L11_2.random
        L22_2 = 1
        L23_2 = L5_2.c
        L23_2 = #L23_2
        L20_2 = L20_2(L21_2, L22_2, L23_2)
        L21_2 = L5_2.c
        L19_2 = L21_2[L20_2]
        L21_2 = table
        L21_2 = L21_2.remove
        L22_2 = L5_2.c
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
        L6_2 = L6_2 - 1
        if 0 < L6_2 then
          L21_2 = L5_1.get_fake_exeption
          L22_2 = L19_2
          L21_2 = L21_2(L22_2)
          L23_2 = A0_2
          L22_2 = A0_2.filtered_variants
          L24_2 = L5_2
          L25_2 = L21_2
          L26_2 = "c"
          L27_2 = L6_2
          L22_2(L23_2, L24_2, L25_2, L26_2, L27_2)
        end
      end
      L20_2 = L18_2.num
      L13_2[L20_2] = L19_2
      L20_2 = table
      L20_2 = L20_2.insert
      L21_2 = L12_2
      L22_2 = L18_2.num
      L23_2 = ":"
      L24_2 = L19_2
      L22_2 = L22_2 .. L23_2 .. L24_2
      L20_2(L21_2, L22_2)
    end
  end
  L14_2 = ipairs
  L15_2 = A3_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L18_2.linked
    if L19_2 then
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = L12_2
      L21_2 = L18_2.num
      L22_2 = ":"
      L23_2 = L18_2.linked
      L23_2 = L13_2[L23_2]
      L21_2 = L21_2 .. L22_2 .. L23_2
      L19_2(L20_2, L21_2)
    end
  end
  L14_2 = A1_2
  L15_2 = "_"
  L16_2 = A2_2
  L14_2 = L14_2 .. L15_2 .. L16_2
  L14_2 = A0_2[L14_2]
  L16_2 = L14_2
  L15_2 = L14_2.set_variants
  L17_2 = L12_2
  L15_2(L16_2, L17_2)
end

L5_1.generate = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = {}
  L2_2.l = L3_2
  L3_2 = {}
  L2_2.c = L3_2
  L3_2 = ipairs
  L4_2 = L1_1.skin_variants
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L0_1.is_element_in_table
    L9_2 = L7_2.tags
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = L1_1.skins_random_lists
      L8_2 = L8_2.by_id
      L9_2 = L7_2.skin_rnd_id
      L8_2 = L8_2[L9_2]
      if L8_2 then
        L9_2 = L8_2.skins
        L9_2 = L9_2.by_variant_sorted
        L9_2 = L9_2[1]
        L9_2 = L9_2.id
        L10_2 = L1_1.skins
        L10_2 = L10_2.by_id
        L10_2 = L10_2[L9_2]
        if L10_2 then
          L11_2 = L3_1.is_unic
          L12_2 = L10_2.hero_id
          L11_2 = L11_2(L12_2)
          if L11_2 then
          else
            L11_2 = L3_1.is_legend
            L12_2 = L10_2.hero_id
            L11_2 = L11_2(L12_2)
            if L11_2 then
              L11_2 = table
              L11_2 = L11_2.insert
              L12_2 = L2_2.l
              L13_2 = L7_2.skin_rnd_id
              L11_2(L12_2, L13_2)
            else
              L11_2 = table
              L11_2 = L11_2.insert
              L12_2 = L2_2.c
              L13_2 = L7_2.skin_rnd_id
              L11_2(L12_2, L13_2)
            end
          end
        end
      end
    end
  end
  return L2_2
end

L5_1.get_skins_random_list = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.l
    if not L1_3 then
      L1_3 = {}
      A0_3.l = L1_3
    end
    L1_3 = A0_3.c
    if not L1_3 then
      L1_3 = {}
      A0_3.c = L1_3
    end
  end
  
  L4_2 = ipairs
  L5_2 = A2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L2_1.extra_reward_type
    L10_2 = L10_2.skin_rnd
    if L9_2 == L10_2 then
      L9_2 = A0_2.skin_rnd
      L9_2 = L9_2[A1_2]
      L10_2 = L3_2
      L11_2 = L9_2
      L10_2(L11_2)
      L10_2 = A0_2.skin_rnd
      L10_2 = L10_2.restore
      L11_2 = L8_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = L1_1.skins_random_lists
      L11_2 = L11_2.by_id
      L12_2 = L8_2.id
      L11_2 = L11_2[L12_2]
      if L10_2 then
        L12_2 = L10_1[A1_2]
      end
      if L10_2 < L12_2 and L11_2 then
        L12_2 = L11_2.skins
        L12_2 = L12_2.by_variant_sorted
        L12_2 = L12_2[1]
        L12_2 = L12_2.id
        L13_2 = L1_1.skins
        L13_2 = L13_2.by_id
        L13_2 = L13_2[L12_2]
        if L13_2 then
          L14_2 = L3_1.is_legend
          L15_2 = L13_2.hero_id
          L14_2 = L14_2(L15_2)
          if L14_2 then
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = L9_2.l
            L16_2 = L8_2.id
            L14_2(L15_2, L16_2)
          else
            L14_2 = L3_1.is_unic
            L15_2 = L13_2.hero_id
            L14_2 = L14_2(L15_2)
            if not L14_2 then
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = L9_2.c
              L16_2 = L8_2.id
              L14_2(L15_2, L16_2)
            end
          end
        end
        L14_2 = A0_2.skin_rnd
        L14_2 = L14_2.restore
        L15_2 = L8_2.id
        L16_2 = L10_1[A1_2]
        if not L16_2 then
          L16_2 = 0
        end
        L14_2[L15_2] = L16_2
      end
    else
      L9_2 = L8_2.type
      L10_2 = L2_1.extra_reward_type
      L10_2 = L10_2.skin
      if L9_2 == L10_2 then
        L9_2 = A0_2.skin
        L9_2 = L9_2[A1_2]
        L10_2 = L3_2
        L11_2 = L9_2
        L10_2(L11_2)
        L10_2 = A0_2.skin
        L10_2 = L10_2.restore
        L11_2 = L8_2.id
        L10_2 = L10_2[L11_2]
        if L10_2 then
          L11_2 = L10_1[A1_2]
          if not (L10_2 < L11_2) then
            goto lbl_122
          end
        end
        L11_2 = L1_1.skins
        L11_2 = L11_2.by_id
        L12_2 = L8_2.id
        L11_2 = L11_2[L12_2]
        L12_2 = L3_1.is_legend
        L13_2 = L11_2.hero_id
        L12_2 = L12_2(L13_2)
        if L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L9_2.l
          L14_2 = L8_2.id
          L12_2(L13_2, L14_2)
        else
          L12_2 = L3_1.is_unic
          L13_2 = L11_2.hero_id
          L12_2 = L12_2(L13_2)
          if not L12_2 then
            L12_2 = table
            L12_2 = L12_2.insert
            L13_2 = L9_2.c
            L14_2 = L8_2.id
            L12_2(L13_2, L14_2)
          end
        end
        L12_2 = A0_2.skin
        L12_2 = L12_2.restore
        L13_2 = L8_2.id
        L14_2 = L10_1[A1_2]
        if not L14_2 then
          L14_2 = 0
        end
        L12_2[L13_2] = L14_2
      end
    end
    ::lbl_122::
  end
end

L5_1.add_exeption = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_command_exec_time
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L4_2.active = L5_2
  L5_2 = {}
  L4_2.future = L5_2
  L5_2 = {}
  L4_2.past = L5_2
  L5_2 = {}
  L4_2.restore = L5_2
  L3_2.skin_rnd = L4_2
  L4_2 = {}
  L5_2 = {}
  L4_2.active = L5_2
  L5_2 = {}
  L4_2.future = L5_2
  L5_2 = {}
  L4_2.past = L5_2
  L5_2 = {}
  L4_2.restore = L5_2
  L3_2.skin = L4_2
  L4_2 = ipairs
  L5_2 = L9_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.root
    L9_2 = L9_2[L8_2]
    if L8_2 == A1_2 then
      L10_2 = L9_2.get_past_skins_exeptions
      if L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.get_past_skins_exeptions
        L12_2 = L2_2
        L13_2 = L7_1
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L11_2 = L5_1.add_exeption
        L12_2 = L3_2
        L13_2 = "past"
        L14_2 = L10_2
        L11_2(L12_2, L13_2, L14_2)
      end
    else
      L10_2 = L9_2.get_skins_exeptions
      if L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.get_skins_exeptions
        L12_2 = L2_2
        L13_2 = 0
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L11_2 = L5_1.add_exeption
        L12_2 = L3_2
        L13_2 = "active"
        L14_2 = L10_2
        L11_2(L12_2, L13_2, L14_2)
        L12_2 = L9_2
        L11_2 = L9_2.get_skins_exeptions
        L13_2 = L2_2
        L14_2 = L6_1
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L10_2 = L11_2
        L11_2 = L5_1.add_exeption
        L12_2 = L3_2
        L13_2 = "future"
        L14_2 = L10_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
  L4_2 = ipairs
  L5_2 = L8_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.root
    L9_2 = L9_2.actions
    L9_2 = L9_2[L8_2]
    if L8_2 == A1_2 then
      L11_2 = L9_2
      L10_2 = L9_2.get_past_skins_exeptions
      L12_2 = L2_2
      L13_2 = L7_1
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L5_1.add_exeption
      L12_2 = L3_2
      L13_2 = "past"
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
    else
      L11_2 = L9_2
      L10_2 = L9_2.get_skins_exeptions
      L12_2 = L2_2
      L13_2 = 0
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L5_1.add_exeption
      L12_2 = L3_2
      L13_2 = "active"
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
      L12_2 = L9_2
      L11_2 = L9_2.get_skins_exeptions
      L13_2 = L2_2
      L14_2 = L6_1
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L10_2 = L11_2
      L11_2 = L5_1.add_exeption
      L12_2 = L3_2
      L13_2 = "future"
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  return L3_2
end

L5_1.get_exeptions = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2[L6_2]
    if L8_2 then
      L10_2 = L8_2
      L9_2 = L8_2.get_id
      L9_2, L10_2 = L9_2(L10_2)
      if L9_2 == A1_2 then
        L2_2[L10_2] = L8_2
      end
    end
  end
  return L2_2
end

L5_1.get_all_variants = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A1_2[A3_2]
  L6_2 = {}
  L7_2 = #L5_2
  L8_2 = 1
  L9_2 = -1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L5_2[L10_2]
    L12_2 = L5_1.check_exeption
    L13_2 = L11_2
    L14_2 = A2_2
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L5_2
      L16_2 = L10_2
      L14_2(L15_2, L16_2)
      L14_2 = L6_2[L13_2]
      if not L14_2 then
        L14_2 = {}
        L6_2[L13_2] = L14_2
      end
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L6_2[L13_2]
      L16_2 = L11_2
      L14_2(L15_2, L16_2)
    end
  end
  L7_2 = #L5_2
  if A4_2 > L7_2 then
    L7_2 = 1
    L8_2 = 3
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = ipairs
      L12_2 = L6_2[L10_2]
      if not L12_2 then
        L12_2 = {}
      end
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L5_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
        L16_2 = #L5_2
        if A4_2 <= L16_2 then
          return
        end
      end
    end
  end
end

L5_1.filtered_variants = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.skin_rnd
  L2_2 = L2_2.restore
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L2_2 = false
    L3_2 = A1_2.skin_rnd
    L3_2 = L3_2.restore
    L3_2 = L3_2[A0_2]
    return L2_2, L3_2
  end
  L2_2 = L1_1.skins_random_lists
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  L3_2 = ipairs
  L4_2 = L2_2.skins
  L4_2 = L4_2.by_variant_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2.skin
    L8_2 = L8_2.restore
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    if L8_2 then
      L8_2 = false
      L9_2 = A1_2.skin
      L9_2 = L9_2.restore
      L10_2 = L7_2.id
      L9_2 = L9_2[L10_2]
      return L8_2, L9_2
    end
  end
  L3_2 = true
  return L3_2
end

L5_1.check_exeption = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L4_2 = A0_2[L4_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_variant
  L7_2 = A3_2
  return L5_2(L6_2, L7_2)
end

L5_1.get_skin_rnd_id = L11_1
return L5_1
