local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.relic_def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.triggered_counter
    L4_2 = A1_2._limit
    if L3_2 < L4_2 then
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L7_2 = L5_2
  L6_2 = L5_2.get_affected_camp
  L8_2 = L5_2.self_camp
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A1_2
    L12_2 = A1_2.do_heal
    L14_2 = L11_2
    L15_2 = L11_2.attribs
    L15_2 = L15_2.HP
    L17_2 = A1_2
    L16_2 = A1_2.get_arg0
    L16_2 = L16_2(L17_2)
    L15_2 = L15_2 * L16_2
    L15_2 = L15_2 * 0.01
    L16_2 = "hp"
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = L11_2
    L12_2 = L11_2.add_effect
    L14_2 = {}
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L15_2 = L15_2.heal_plus
    L14_2.def = L15_2
    L14_2.external = true
    L12_2(L13_2, L14_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.get_affected_camp
  L9_2 = L5_2.opp_camp
  L10_2 = {}
  L10_2.summoned_check = true
  L10_2.enchanted = true
  L10_2.is_boss = true
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2.relic_def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L9_2 = 1
  L10_2 = L8_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = A1_2
    L13_2 = A1_2.get_random_target
    L15_2 = L7_2
    L13_2, L14_2 = L13_2(L14_2, L15_2)
    if L13_2 then
      L16_2 = L13_2
      L15_2 = L13_2.is_alive
      L15_2 = L15_2(L16_2)
      if L15_2 then
        L15_2 = common
        L15_2 = L15_2.wraptable
        L16_2 = assert
        L17_2 = Defs
        L17_2 = L17_2.buffs
        L17_2 = L17_2.by_id
        L18_2 = A1_2.relic_def
        L18_2 = L18_2.skill
        L18_2 = L18_2.script_args
        L18_2 = L18_2[3]
        L17_2 = L17_2[L18_2]
        L16_2 = L16_2(L17_2)
        L17_2 = {}
        L18_2 = A1_2.relic_def
        L18_2 = L18_2.skill
        L18_2 = L18_2.script_args
        L18_2 = L18_2[4]
        L17_2.time = L18_2
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = Buff
        L16_2 = L16_2.create
        L17_2 = L15_2
        L18_2 = L13_2
        L19_2 = L5_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        L18_2 = L13_2
        L17_2 = L13_2.add_buff
        L19_2 = L16_2
        L20_2 = L13_2
        L17_2(L18_2, L19_2, L20_2)
      end
    end
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L7_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroAlien_sp1_aura
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
end

L3_1 = he_relic
L4_1 = override_method
L5_1 = he_relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = he_relic
L4_1 = override_method
L5_1 = he_relic
L5_1 = L5_1.update
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.update = L4_1
L3_1 = he_relic
L4_1 = override_method
L5_1 = he_relic
L5_1 = L5_1.apply
L6_1 = L1_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.apply = L4_1
