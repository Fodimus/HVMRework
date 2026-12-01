local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = L2_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 0
    L5_2.time = 0.5
    L3_2(L4_2, L5_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_hide_hp
  L3_2(L4_2)
  L3_2 = L2_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.Owl_funnel
    L5_2.def = L6_2
    L6_2 = L2_2.position
    L5_2.origin = L6_2
    L6_2 = L2_2.direction
    L5_2.dir = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.funnel_effect_452 = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.funnel_effect_452
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect_452
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = {}
  L4_2 = L1_2
  L3_2 = L1_2.get_affected_camp
  L5_2 = L1_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.role
    L10_2 = Constants
    L10_2 = L10_2.unit_role
    L10_2 = L10_2.doctor
    if L9_2 == L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = nil
  L5_2 = L2_2[1]
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  else
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_invulnerable
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.add_invulnerable_popup
      L5_2(L6_2)
      return
    end
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.TitanCentaur_sp1_goal
    L5_2.def = L6_2
    L5_2.external = true
    L7_2 = L4_2
    L6_2 = L4_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = {}
    L7_2 = L4_2.mp
    L6_2.amount = L7_2
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.holy
    L6_2.damage_type = L7_2
    L6_2.field = "mp"
    L6_2.source = L1_2
    L8_2 = L4_2
    L7_2 = L4_2.take_damage
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = assert
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.buff
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L12_2 = A0_2
    L11_2 = A0_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2.time = L11_2
    L10_2.not_need_mod = true
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = L4_2
    L12_2 = L1_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L8_2.time
    L9_2.timer = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_removed
    L12_2 = L1_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_added
    L12_2 = L0_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_added = L10_2
    L11_2 = A0_2
    L10_2 = A0_2.apply_buff
    L12_2 = L4_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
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
        L5_2 = L2_1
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.tick_time = 0
  L2_2 = L2_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.TitanCentaur_sp1_goal
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Owl_funnel
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.update
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L6_1.update_all_time = true
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "apply"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
