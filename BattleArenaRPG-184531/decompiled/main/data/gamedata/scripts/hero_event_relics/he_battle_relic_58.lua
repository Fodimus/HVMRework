local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 0
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L3_2 = A1_2.unit
    L3_2 = L3_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.Owl_funnel
    L5_2.def = L6_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L5_2.origin = L6_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.direction
    L5_2.dir = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.funnel_effect_452 = L3_2
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
  L5_2 = {}
  L7_2 = L4_2
  L6_2 = L4_2.get_affected_camp
  L8_2 = L4_2.opp_camp
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.def
    L12_2 = L12_2.role
    L13_2 = Constants
    L13_2 = L13_2.unit_role
    L13_2 = L13_2.doctor
    if L12_2 == L13_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = nil
  L8_2 = L5_2[1]
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L8_2
  else
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L8_2
  end
  if L7_2 then
    L9_2 = L7_2
    L8_2 = L7_2.is_invulnerable
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.add_invulnerable_popup
      L8_2(L9_2)
      return
    end
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.TitanCentaur_sp1_goal
    L8_2.def = L9_2
    L8_2.external = true
    L10_2 = L7_2
    L9_2 = L7_2.add_effect
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = {}
    L10_2 = L7_2.mp
    L9_2.amount = L10_2
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.holy
    L9_2.damage_type = L10_2
    L9_2.field = "mp"
    L9_2.source = L4_2
    L11_2 = L7_2
    L10_2 = L7_2.take_damage
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = common
    L11_2 = L11_2.wraptable
    L12_2 = assert
    L13_2 = A0_2.relic_def
    L13_2 = L13_2.skill
    L13_2 = L13_2.buff
    L12_2 = L12_2(L13_2)
    L13_2 = {}
    L15_2 = A0_2
    L14_2 = A0_2.get_arg0
    L14_2 = L14_2(L15_2)
    L13_2.time = L14_2
    L13_2.not_need_mod = true
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = Buff
    L12_2 = L12_2.create
    L13_2 = L11_2
    L14_2 = L7_2
    L15_2 = L4_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L11_2.time
    L12_2.timer = L13_2
    L13_2 = override_method
    L14_2 = L12_2.on_removed
    L15_2 = L1_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.on_removed = L13_2
    L13_2 = override_method
    L14_2 = L12_2.on_added
    L15_2 = L0_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.on_added = L13_2
    L14_2 = L7_2
    L13_2 = L7_2.add_buff
    L15_2 = L12_2
    L16_2 = L4_2
    L13_2(L14_2, L15_2, L16_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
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
      L6_2 = L2_1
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.tick_time = 0
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.TitanCentaur_sp1_goal
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Owl_funnel
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.put_in_battle
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.put_in_battle = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.preload_resources
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.update
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = he_relic
L7_1.update_all_time = true
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.apply
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply = L8_1
