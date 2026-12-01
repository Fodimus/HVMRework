local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L6_2 = A0_2
  L5_2 = A0_2.get_affected_camp
  L7_2 = L4_2.self_camp
  L7_2 = -L7_2
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_boss = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_affected_camp
  L8_2 = L4_2.self_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_summoned = true
  L9_2.is_boss = true
  L10_2 = Constants
  L10_2 = L10_2.unit_type
  L10_2 = L10_2.hero
  L9_2.unit_type = L10_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2.relic_def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = A0_2
    L12_2 = A0_2.get_random_target
    L14_2 = L5_2
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
    else
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L5_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
      L14_2 = Buff
      L14_2 = L14_2.create
      L15_2 = A0_2.relic_def
      L15_2 = L15_2.skill
      L15_2 = L15_2.buff
      L16_2 = L12_2
      L17_2 = L4_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L16_2 = L12_2
      L15_2 = L12_2.add_buff
      L17_2 = L14_2
      L18_2 = L4_2
      L15_2(L16_2, L17_2, L18_2)
      L16_2 = L12_2
      L15_2 = L12_2.add_effect
      L17_2 = {}
      L18_2 = Defs
      L18_2 = L18_2.effects
      L18_2 = L18_2.by_name
      L18_2 = L18_2.HeroMadam_epic_7_sp3_shield
      L17_2.def = L18_2
      L17_2.external = true
      L17_2.loop_off = true
      L15_2(L16_2, L17_2)
    end
    L15_2 = A0_2
    L14_2 = A0_2.get_random_target
    L16_2 = L6_2
    L14_2, L15_2 = L14_2(L15_2, L16_2)
    if not L14_2 then
    else
      L16_2 = table
      L16_2 = L16_2.remove
      L17_2 = L6_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
      L17_2 = A0_2
      L16_2 = A0_2.do_heal
      L18_2 = L14_2
      L19_2 = L4_2.attribs
      L19_2 = L19_2.MP
      L21_2 = A0_2
      L20_2 = A0_2.get_arg0
      L20_2 = L20_2(L21_2)
      L19_2 = L19_2 * L20_2
      L19_2 = L19_2 / 100
      L20_2 = "mp"
      L16_2(L17_2, L18_2, L19_2, L20_2)
      L17_2 = L14_2
      L16_2 = L14_2.add_effect
      L18_2 = {}
      L19_2 = Defs
      L19_2 = L19_2.effects
      L19_2 = L19_2.by_name
      L19_2 = L19_2.HeroMadam_epic_7_sp3_shield
      L18_2.def = L19_2
      L18_2.external = true
      L18_2.loop_off = true
      L16_2(L17_2, L18_2)
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.self_camp
  L6_2 = {}
  L6_2.summoned_check = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2.tick_time
  if L6_2 then
    L6_2 = A1_2.tick_time
    L7_2 = A1_2.relic_def
    L7_2 = L7_2.skill
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    if L6_2 >= L7_2 then
      if L4_2 then
        L7_2 = L4_2
        L6_2 = L4_2.is_alive
        L6_2 = L6_2(L7_2)
        if L6_2 then
          goto lbl_32
        end
      end
      A1_2.update_all_time = false
      do return end
      goto lbl_35
      ::lbl_32::
      L6_2 = L0_1
      L7_2 = A1_2
      L6_2(L7_2)
      ::lbl_35::
      L6_2 = A1_2.tick_time
      L7_2 = A1_2.relic_def
      L7_2 = L7_2.skill
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L6_2 = L6_2 - L7_2
      A1_2.tick_time = L6_2
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.tick_time = 0
  L2_2 = L0_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMadam_epic_7_sp3_shield
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.limit = nil
end

L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.preload_resources
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.update
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = he_relic
L5_1.update_all_time = true
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.apply
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.put_in_battle
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.put_in_battle = L6_1
