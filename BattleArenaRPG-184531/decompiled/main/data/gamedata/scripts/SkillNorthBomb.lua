local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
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
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.direction
  if L3_2 == 1 then
    L3_2 = {}
    L4_2 = L2_2.battle
    L4_2 = L4_2.stage_rect
    L4_2 = L4_2.maxX
    L5_2 = A0_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[3]
    L4_2 = L4_2 - L5_2
    L5_2 = L2_2.position
    L5_2 = L5_2[2]
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    if L3_2 then
      goto lbl_36
    end
  end
  L3_2 = {}
  L4_2 = L2_2.battle
  L4_2 = L4_2.stage_rect
  L4_2 = L4_2.minX
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[3]
  L4_2 = L4_2 + L5_2
  L5_2 = L2_2.position
  L5_2 = L5_2[2]
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  ::lbl_36::
  L4_2 = L2_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = {}
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.AccFang_explosion
    L4_2.def = L5_2
    L4_2.origin = L3_2
    L5_2 = L2_2.battle
    L5_2 = L5_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  L4_2.damage_type = L5_2
  L4_2.field = "hp"
  L4_2.source = L2_2
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.amount = L5_2
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = assert
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L7_2.time = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.search_all_targets
  L8_2 = L2_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = Engine
    L12_2 = L12_2.calc_distance_sq
    L13_2 = L11_2.position
    L14_2 = L3_2
    L12_2 = L12_2(L13_2, L14_2)
    L12_2 = L12_2 ^ 0.5
    L13_2 = A0_2.def
    L13_2 = L13_2.skill
    L13_2 = L13_2.script_args
    L13_2 = L13_2[3]
    if L12_2 < L13_2 then
      L14_2 = A0_2
      L13_2 = A0_2.do_damage
      L15_2 = L11_2
      L16_2 = L4_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      if L13_2 then
        L13_2 = Buff
        L13_2 = L13_2.create
        L14_2 = L5_2
        L15_2 = L11_2
        L16_2 = L2_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L15_2 = L11_2
        L14_2 = L11_2.add_buff
        L16_2 = L13_2
        L17_2 = L2_2
        L14_2(L15_2, L16_2, L17_2)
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
  L5_2 = L5_2.AccFang_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroPrincess_epic_4_sp3_ice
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
L6_1 = L6_1.on_unit_die
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_unit_die = L5_1
L4_1 = relic
L4_1.dead_units_count = 0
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
