local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 15

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroAnubis_Sp1_MagicSphere
  L4_2.def = L5_2
  L5_2 = {}
  L6_2 = L3_2.stage_rect
  L6_2 = L6_2.maxX
  L6_2 = L6_2 * 0.5
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.origin = L5_2
  L5_2 = L3_2.delegate
  if L5_2 then
    L5_2 = L3_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L2_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.search_camp_targets
  L8_2 = L2_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_boss = true
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.do_damage
    L14_2 = L11_2
    L15_2 = L5_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = L11_2.def
    L12_2 = L12_2.tags
    L12_2 = #L12_2
    if 0 < L12_2 then
      L12_2 = L11_2.def
      L12_2 = L12_2.tags
      if not L12_2 then
        L12_2 = {}
      end
      L13_2 = pairs
      L14_2 = L12_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        if L17_2 == "light" then
          L18_2 = common
          L18_2 = L18_2.wraptable
          L19_2 = assert
          L20_2 = A0_2.def
          L20_2 = L20_2.skill
          L20_2 = L20_2.buff
          L19_2 = L19_2(L20_2)
          L20_2 = {}
          L21_2 = L11_2.attribs
          L21_2 = L21_2.PHYSICAL_ARMOR
          L21_2 = -L21_2
          L20_2.PHYSICAL_ARMOR = L21_2
          L21_2 = L11_2.attribs
          L21_2 = L21_2.MAGIC_RESISTANCE
          L21_2 = -L21_2
          L20_2.MAGIC_RESISTANCE = L21_2
          L18_2 = L18_2(L19_2, L20_2)
          L19_2 = Buff
          L19_2 = L19_2.create
          L20_2 = L18_2
          L21_2 = L11_2
          L22_2 = L2_2
          L19_2 = L19_2(L20_2, L21_2, L22_2)
          L21_2 = A0_2
          L20_2 = A0_2.apply_buff
          L22_2 = L11_2
          L23_2 = L19_2
          L20_2(L21_2, L22_2, L23_2)
          break
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroAnubis_Sp1_MagicSphere
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
