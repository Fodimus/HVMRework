local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L2_2 = L2_2.rand
  L4_2 = L2_2
  L3_2 = L2_2.rand
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  if L3_2 < L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.search_all_targets
    L6_2 = L1_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.holy
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L5_2.source = L1_2
    L7_2 = A0_2
    L6_2 = A0_2.get_arg0
    L6_2 = L6_2(L7_2)
    L5_2.amount = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L4_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L9_2 = A0_2
      L8_2 = A0_2.do_damage
      L10_2 = L6_2
      L11_2 = L5_2
      L8_2(L9_2, L10_2, L11_2)
      L9_2 = L6_2
      L8_2 = L6_2.add_effect
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L11_2 = L11_2.HeroDemonRobot_Sp2_Explosion
      L10_2.def = L11_2
      L8_2(L9_2, L10_2)
    end
  else
    L4_2 = A0_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[3]
    if L3_2 < L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.search_all_targets
      L6_2 = L1_2.opp_camp
      L6_2 = -L6_2
      L7_2 = {}
      L7_2.enchanted = true
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.get_random_target
      L7_2 = L4_2
      L5_2, L6_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L8_2 = A0_2
        L7_2 = A0_2.do_heal
        L9_2 = L5_2
        L11_2 = A0_2
        L10_2 = A0_2.get_arg0
        L10_2 = L10_2(L11_2)
        L11_2 = "hp"
        L12_2 = L1_2
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
        L8_2 = L5_2
        L7_2 = L5_2.add_effect
        L9_2 = {}
        L10_2 = Defs
        L10_2 = L10_2.effects
        L10_2 = L10_2.by_name
        L10_2 = L10_2.heal_100
        L9_2.def = L10_2
        L7_2(L8_2, L9_2)
      end
    elseif L1_2 then
      L5_2 = A0_2
      L4_2 = A0_2.do_heal
      L6_2 = L1_2
      L7_2 = L1_2.attribs
      L7_2 = L7_2.MP
      L8_2 = "mp"
      L9_2 = L1_2
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      L5_2 = L1_2
      L4_2 = L1_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.BattleMage_aura
      L6_2.def = L7_2
      L6_2.loop_off = true
      L4_2(L5_2, L6_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.tick_time = 0
  A1_2.update_all_time = true
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A1_2.update_all_time = false
    return
  end
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L0_1
      L4_2 = A1_2
      L3_2(L4_2)
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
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
  L3_2 = L0_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroDemonRobot_Sp2_Explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BattleMage_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_100
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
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
L7_1 = L7_1.apply_start_change
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.update
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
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
