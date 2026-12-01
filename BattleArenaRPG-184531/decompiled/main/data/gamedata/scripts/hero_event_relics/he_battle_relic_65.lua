local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.relic_def
  L1_2 = L1_2.skill
  L1_2 = L1_2.script_args
  L1_2 = L1_2[1]
  L2_2 = A0_2.dead_units_count
  L2_2 = L2_2 + 1
  A0_2.dead_units_count = L2_2
  L2_2 = A0_2.dead_units_count
  if L1_2 <= L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.activate
    L2_2(L3_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = L0_1
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L2_1(A0_2, A1_2)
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
  L6_2 = L5_2.direction
  if L6_2 == 1 then
    L6_2 = {}
    L7_2 = L5_2.battle
    L7_2 = L7_2.stage_rect
    L7_2 = L7_2.maxX
    L8_2 = A1_2.relic_def
    L8_2 = L8_2.skill
    L8_2 = L8_2.script_args
    L8_2 = L8_2[3]
    L7_2 = L7_2 - L8_2
    L8_2 = L5_2.position
    L8_2 = L8_2[2]
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    if L6_2 then
      goto lbl_46
    end
  end
  L6_2 = {}
  L7_2 = L5_2.battle
  L7_2 = L7_2.stage_rect
  L7_2 = L7_2.minX
  L8_2 = A1_2.relic_def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[3]
  L7_2 = L7_2 + L8_2
  L8_2 = L5_2.position
  L8_2 = L8_2[2]
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  ::lbl_46::
  L7_2 = L5_2.battle
  L7_2 = L7_2.delegate
  if L7_2 then
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.AccFang_explosion
    L7_2.def = L8_2
    L7_2.origin = L6_2
    L8_2 = L5_2.battle
    L8_2 = L8_2.delegate
    L9_2 = L8_2
    L8_2 = L8_2.add_effect
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = L5_2
  L9_2 = A1_2
  L8_2 = A1_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.amount = L8_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = assert
  L10_2 = A1_2.relic_def
  L10_2 = L10_2.skill
  L10_2 = L10_2.buff
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L11_2 = A1_2.relic_def
  L11_2 = L11_2.skill
  L11_2 = L11_2.script_args
  L11_2 = L11_2[2]
  L10_2.time = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.get_affected_camp
  L11_2 = L5_2.opp_camp
  L12_2 = {}
  L12_2.enchanted = true
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = Engine
    L15_2 = L15_2.calc_distance_sq
    L16_2 = L14_2.position
    L17_2 = L6_2
    L15_2 = L15_2(L16_2, L17_2)
    L15_2 = L15_2 ^ 0.5
    L16_2 = A1_2.relic_def
    L16_2 = L16_2.skill
    L16_2 = L16_2.script_args
    L16_2 = L16_2[3]
    if L15_2 < L16_2 then
      L17_2 = A1_2
      L16_2 = A1_2.do_damage
      L18_2 = L14_2
      L19_2 = L7_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      if L16_2 then
        L16_2 = Buff
        L16_2 = L16_2.create
        L17_2 = L8_2
        L18_2 = L14_2
        L19_2 = L5_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        L18_2 = L14_2
        L17_2 = L14_2.add_buff
        L19_2 = L16_2
        L20_2 = L5_2
        L17_2(L18_2, L19_2, L20_2)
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
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.AccFang_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroPrincess_epic_4_sp3_ice
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.dead_units_count = 0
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
L7_1 = L7_1.on_unit_die
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.put_in_battle
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.put_in_battle = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.apply
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply = L6_1
