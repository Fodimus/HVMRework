local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 627
L1_1 = 625

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = L0_1
    L4_2 = L4_2[L5_2]
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A2_2
    L8_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.aura_skill_list
  L6_2 = L6_2[1]
  if L6_2 then
    L7_2 = L6_2.level
    L8_2 = L6_2.group_def
    L8_2 = L8_2.growths
    L8_2 = L8_2[1]
    L8_2 = L8_2.value
    L9_2 = L6_2.group_def
    L9_2 = L9_2.growths
    L9_2 = L9_2[1]
    L9_2 = L9_2.mul
    L10_2 = L9_2 * L8_2
    L10_2 = L10_2 * L7_2
    L4_2 = L4_2 + L10_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = L1_1
    L4_2 = L4_2[L5_2]
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A2_2
    L8_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L3_2 = A0_2
  L2_2 = A0_2.get_affected_camp
  L4_2 = A0_2.opp_camp
  L4_2 = -L4_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = #L2_2
  if 0 < L3_2 then
    L3_2 = A0_2.battle
    L3_2 = L3_2.rand
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = #L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L1_2 = L2_2[L4_2]
  end
  return L1_2
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = A0_2.power
  L1_2.amount = L2_2
  L2_2 = Constants
  L2_2 = L2_2.damage_type
  L2_2 = L2_2.magic
  L1_2.damage_type = L2_2
  L1_2.field = "hp"
  L2_2 = A0_2.caster
  L1_2.source = L2_2
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.take_damage
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L5_1
  L4_2 = A0_2.caster
  L3_2 = L3_2(L4_2)
  if L2_2 and L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.take_heal
    L6_2 = L2_2
    L7_2 = "hp"
    L8_2 = A0_2.caster
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = {}
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.heal_plus
    L4_2.def = L5_2
    L4_2.external = true
    L6_2 = L3_2
    L5_2 = L3_2.add_effect
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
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
  L2_2 = L2_2.funnel_effect
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.delayed_actions
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = {}
    L2_2.delayed_actions = L3_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.delayed_actions
  L4_2 = 1
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = A1_2.delayed_actions
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.delayed_actions
      L3_2 = #L3_2
      L4_2 = L3_2
      L5_2 = 1
      L6_2 = -1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = A1_2.delayed_actions
        L8_2 = L8_2[L7_2]
        L9_2 = L6_1
        L10_2 = L8_2
        L9_2(L10_2)
        L9_2 = A1_2.delayed_actions
        L9_2[L7_2] = nil
      end
      A1_2.delayed_actions = nil
    end
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.delegate
  if L4_2 then
    L4_2 = A2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.make_visible
    L6_2 = {}
    L6_2.alpha = 0
    L6_2.time = 0.5
    L4_2(L5_2, L6_2)
  end
  L5_2 = A2_2
  L4_2 = A2_2.add_hide_hp
  L4_2(L5_2)
  L4_2 = A2_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A2_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroLuna_sp4_hole
    L6_2.def = L7_2
    L7_2 = A2_2.position
    L6_2.origin = L7_2
    L7_2 = A2_2.direction
    L6_2.dir = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    A2_2.funnel_effect = L4_2
  end
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L3_2.power = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed_damage
  L6_2 = L8_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed_damage = L4_2
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroLuna_pasv
  if L4_2 then
    L5_2 = A2_2.self_camp
    L6_2 = A1_2.opp_camp
    L6_2 = -L6_2
    if L5_2 == L6_2 then
      L5_2 = L4_2.times_activated
      L6_2 = L4_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      if L5_2 < L6_2 then
        L6_2 = L4_2
        L5_2 = L4_2.select_target
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L7_2 = L4_2
          L6_2 = L4_2.take_effect_on
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
          L6_2 = L4_2.times_activated
          L6_2 = L6_2 + 1
          L4_2.times_activated = L6_2
        end
      end
    end
  end
end

L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroLuna_ult
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = L0_1
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroLuna_atk3
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = L1_1
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroLuna_pasv
if L14_1 then
  L14_1.times_activated = 0
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L17_1 = L17_1.HeroLuna_sp4_hole
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.create_buff
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.create_buff = L15_1
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.handle_unit_die_event
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.handle_unit_die_event = L16_1
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.do_delay_damage
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_delay_damage = L16_1
end
L15_1 = hero
L15_1 = L15_1.aura_skill_list
L15_1 = L15_1[1]
if L15_1 then
  L16_1 = override_method
  L17_1 = L12_1.power
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L12_1.power = L16_1
end
