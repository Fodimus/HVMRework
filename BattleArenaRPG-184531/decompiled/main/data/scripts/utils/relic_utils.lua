local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.random"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2
  L3_2 = "_"
  L4_2 = tostring
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 .. L3_2 .. L4_2
  return L2_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = L0_1.relics_random_lists
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = pairs
  L7_2 = A0_2.model
  L7_2 = L7_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.is_unlocked
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = L10_2.def
      if L11_2 then
        L12_2 = L0_1
        L13_2 = L12_2
        L12_2 = L12_2.is_hero_disabled
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        if not L12_2 then
          L13_2 = L10_2
          L12_2 = L10_2.get_relics_chain
          L12_2, L13_2 = L12_2(L13_2)
          L14_2 = ipairs
          L15_2 = L12_2
          L14_2, L15_2, L16_2 = L14_2(L15_2)
          for L17_2, L18_2 in L14_2, L15_2, L16_2 do
            L19_2 = L0_1.relics
            L19_2 = L19_2.by_id
            L20_2 = L18_2.id
            L19_2 = L19_2[L20_2]
            if L19_2 then
              L20_2 = L3_1
              L21_2 = L18_2.id
              L22_2 = L18_2.tag
              L20_2 = L20_2(L21_2, L22_2)
              L21_2 = L5_2[L20_2]
              if not L21_2 then
                L21_2 = 0
              end
              L21_2 = L21_2 + 1
              L5_2[L20_2] = L21_2
            end
          end
        end
      end
    end
  end
  L6_2 = A0_2.ds
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_rnd_relic_seed
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = ipairs
  L9_2 = L2_2.relics
  L9_2 = L9_2.by_variant_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.tag
    if not L13_2 or L13_2 == "" then
      L14_2 = require
      L15_2 = "model.relic_cube"
      L14_2 = L14_2(L15_2)
      L15_2 = L14_2.generate_tag
      L16_2 = L7_2
      L17_2 = L0_1.relics
      L17_2 = L17_2.by_id
      L18_2 = L12_2.id
      L17_2 = L17_2[L18_2]
      L15_2 = L15_2(L16_2, L17_2)
      L13_2 = L15_2
    end
    L14_2 = {}
    L15_2 = L12_2.id
    L14_2.id = L15_2
    L14_2.tag = L13_2
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L3_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = L3_1
    L16_2 = L12_2.id
    L17_2 = L13_2
    L15_2 = L15_2(L16_2, L17_2)
    L15_2 = L5_2[L15_2]
    if not L15_2 then
      L15_2 = 0
    end
    L16_2 = A0_2.ds
    L16_2 = L16_2.inventory
    L17_2 = L16_2
    L16_2 = L16_2.get_relic_count
    L18_2 = L12_2.id
    L19_2 = L13_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    if L16_2 == 0 and L15_2 == 0 then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L4_2
      L19_2 = L14_2
      L17_2(L18_2, L19_2)
    end
  end
  L8_2 = A0_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.update_rnd_relic_seed
  L10_2 = A0_2
  L8_2(L9_2, L10_2)
  L8_2 = next
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = L7_2
    L8_2 = L7_2.random
    L10_2 = 1
    L11_2 = #L4_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L4_2[L8_2]
    return L9_2
  else
    L9_2 = L7_2
    L8_2 = L7_2.random
    L10_2 = 1
    L11_2 = #L3_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L3_2[L8_2]
    return L9_2
  end
end

L2_1.get_rnd_relic = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.drop_relic_rnd
  if not L2_2 then
    L2_2 = {}
    A0_2.drop_relic_rnd = L2_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.drop_relic_rnd
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.register_rnd_relic = L4_1
return L2_1
