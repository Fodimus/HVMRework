local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.cast_after_death = true
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L3_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      return
    else
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
    L11_2 = common
    L11_2 = L11_2.wraptable
    L12_2 = assert
    L13_2 = A0_2.def
    L13_2 = L13_2.skill
    L13_2 = L13_2.buff
    L12_2 = L12_2(L13_2)
    L13_2 = {}
    L15_2 = A0_2
    L14_2 = A0_2.get_arg0
    L14_2 = L14_2(L15_2)
    L14_2 = -L14_2
    L13_2.HEALTH_SUPPLY = L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = Buff
    L12_2 = L12_2.create
    L13_2 = L11_2
    L14_2 = L9_2
    L15_2 = L2_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = A0_2
    L13_2 = A0_2.apply_buff
    L15_2 = L9_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = Buff
    L13_2 = L13_2.create
    L14_2 = Defs
    L14_2 = L14_2.buffs
    L14_2 = L14_2.by_id
    L15_2 = A0_2.def
    L15_2 = L15_2.skill
    L15_2 = L15_2.script_args
    L15_2 = L15_2[2]
    L14_2 = L14_2[L15_2]
    L15_2 = L9_2
    L16_2 = L2_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L12_2 = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.apply_buff
    L15_2 = L9_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroInsect_sp1_goal
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroKerrigan_Sp1_Smoke
  L3_2(L4_2, L5_2)
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.on_die
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.on_die = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "activate"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1
