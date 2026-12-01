local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 3

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = L3_2
    L5_2 = L3_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 * 0.01
  L6_2 = math
  L6_2 = L6_2.abs
  L7_2 = L3_2.orig_attribs
  L7_2 = L7_2.PHYSICAL_ARMOR
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 * L5_2
  L7_2 = math
  L7_2 = L7_2.abs
  L8_2 = L3_2.orig_attribs
  L8_2 = L8_2.MAGIC_RESISTANCE
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 * L5_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = assert
  L10_2 = A0_2.def
  L10_2 = L10_2.skill
  L10_2 = L10_2.buff
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L11_2 = -L6_2
  L10_2.PHYSICAL_ARMOR = L11_2
  L11_2 = -L7_2
  L10_2.MAGIC_RESISTANCE = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = Buff
  L9_2 = L9_2.create
  L10_2 = L8_2
  L11_2 = L3_2
  L12_2 = L1_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L3_2
  L10_2 = L3_2.add_buff
  L12_2 = L9_2
  L13_2 = L1_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L3_2
  L10_2 = L3_2.add_effect
  L12_2 = {}
  L13_2 = Defs
  L13_2 = L13_2.effects
  L13_2 = L13_2.by_name
  L13_2 = L13_2.HeroYaga_atk_goal
  L12_2.def = L13_2
  L12_2.external = true
  L10_2(L11_2, L12_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  if L4_2 ~= L5_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        L4_2 = A1_2.triggered_counter
        L5_2 = L0_1
        if L4_2 < L5_2 then
          L4_2 = A1_2.triggered_counter
          L4_2 = L4_2 + 1
          A1_2.triggered_counter = L4_2
          L4_2 = L1_1
          L5_2 = A1_2
          L4_2(L5_2)
        end
      end
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
        L4_2 = A1_2.active_in_battle
        if L4_2 then
          A1_2.triggered_counter = 1
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroYaga_atk_goal
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.on_unit_die
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = relic
L5_1.update_all_time = true
L5_1 = relic
L5_1.dead_units_count = 0
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
