local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = common
  L2_2 = L2_2.wraptable
  L3_2 = assert
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = L1_2.attribs
  L5_2 = L5_2.HP
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 * 0.01
  L4_2.shield_value = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = L1_2
  L6_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.add_buff
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[4]
  L5_2 = L5_2[L6_2]
  L6_2 = L1_2
  L7_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2 = L4_2
  L5_2 = L1_2
  L4_2 = L1_2.add_buff
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L1_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_sq
    L11_2 = L9_2.position
    L12_2 = L1_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    L11_2 = A0_2.def
    L11_2 = L11_2.skill
    L11_2 = L11_2.script_args
    L11_2 = L11_2[2]
    if L10_2 < L11_2 then
      L11_2 = Defs
      L11_2 = L11_2.buffs
      L11_2 = L11_2.by_id
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.script_args
      L12_2 = L12_2[3]
      L2_2 = L11_2[L12_2]
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L2_2
      L13_2 = L9_2
      L14_2 = L1_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L3_2 = L11_2
      L12_2 = L9_2
      L11_2 = L9_2.add_buff
      L13_2 = L3_2
      L14_2 = L1_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
end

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
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
  L5_2 = A1_2.tick_time
  if L5_2 then
    L5_2 = A1_2.tick_time
    L5_2 = L5_2 + A2_2
    A1_2.tick_time = L5_2
    L5_2 = A1_2.tick_time
    L6_2 = A1_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    if L5_2 >= L6_2 then
      L5_2 = A1_2.unit
      L6_2 = L5_2
      L5_2 = L5_2.is_alive
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        A1_2.update_all_time = false
        return
      else
        L5_2 = L0_1
        L6_2 = A1_2
        L5_2(L6_2)
      end
      L5_2 = A1_2.tick_time
      L6_2 = A1_2.def
      L6_2 = L6_2.skill
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.tick_time = 0
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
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
  L5_2 = L5_2.HeroArchmage_aura_ult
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
L4_1.update_all_time = true
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "apply"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
