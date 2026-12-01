local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 0.375

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 - A2_2
  while L3_2 <= 0 do
    L4_2 = L0_1
    L3_2 = L3_2 + L4_2
    L4_2 = A1_2.caster
    L4_2 = L4_2.skills
    L4_2 = L4_2.HeroAngel_ult
    L5_2 = L4_2.def
    L6_2 = L4_2.target
    L7_2 = L4_2.buff_def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L5_2
    L10_2 = {}
    L10_2.buff_id = 0
    L11_2 = Constants
    L11_2 = L11_2.damage_type
    L11_2 = L11_2.magic
    L10_2.damage_type = L11_2
    L11_2 = Constants
    L11_2 = L11_2.camp_mod
    L11_2 = L11_2.enemy
    L10_2.target_camp = L11_2
    L11_2 = Constants
    L11_2 = L11_2.camp_mod
    L11_2 = L11_2.enemy
    L10_2.affected_camp = L11_2
    L11_2 = Constants
    L11_2 = L11_2.skill_target_type
    L11_2 = L11_2.random
    L10_2.target_type = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.def = L8_2
    L4_2.buff_def = nil
    L9_2 = L4_2
    L8_2 = L4_2.select_target
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L10_2 = L4_2
      L9_2 = L4_2.take_effect_on
      L11_2 = L8_2
      L12_2 = L4_2.unit
      L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
      L11_2 = A1_2.caster
      L11_2 = L11_2.skills
      L11_2 = L11_2.HeroAngel_atk5
      L12_2 = A1_2.total_times
      L12_2 = L12_2 + 1
      A1_2.total_times = L12_2
      if L10_2 then
        L12_2 = 1
        L13_2 = A1_2.total_times
        if 2 < L13_2 then
          L12_2 = 0.8
        end
        L13_2 = A1_2.total_dmg
        L14_2 = L10_2 * L12_2
        L13_2 = L13_2 + L14_2
        A1_2.total_dmg = L13_2
      end
      if L9_2 and L11_2 then
        L13_2 = L11_2
        L12_2 = L11_2.take_effect_on
        L14_2 = L8_2
        L15_2 = A1_2.caster
        L12_2(L13_2, L14_2, L15_2)
      end
    end
    L4_2.def = L5_2
    L4_2.target = L6_2
    L4_2.buff_def = L7_2
  end
  A1_2.attack_timer = L3_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = nil
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A0_2.self_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    if L6_2 ~= A0_2 then
      L7_2 = L6_2.config
      L7_2 = L7_2.is_summoned
      if not L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.is_alive
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = table
          L7_2 = L7_2.insert
          L8_2 = L1_2
          L9_2 = L6_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  L3_2 = #L1_2
  if 0 < L3_2 then
    L3_2 = A0_2.battle
    L3_2 = L3_2.rand
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = #L1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L2_2 = L1_2[L4_2]
  end
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.take_heal
  L5_2 = A2_2
  L6_2 = "hp"
  L7_2 = A1_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = {}
  L4_2 = Defs
  L4_2 = L4_2.effects
  L4_2 = L4_2.by_name
  L4_2 = L4_2.heal_plus
  L3_2.def = L4_2
  L3_2.external = true
  L5_2 = A0_2
  L4_2 = A0_2.add_effect
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.battle_effect_ref
  if L2_2 then
    L2_2 = A1_2.battle_effect_ref
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A1_2.battle_effect_ref = nil
  end
  L2_2 = L3_1
  L3_2 = A1_2.caster
  L4_2 = A1_2.caster
  L5_2 = A1_2.total_dmg
  L5_2 = L5_2 * 0.5
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroAngel_atk5
  if L2_2 then
    L3_2 = L2_1
    L4_2 = A1_2.caster
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_1
      L5_2 = L3_2
      L6_2 = A1_2.caster
      L7_2 = A1_2.total_dmg
      L7_2 = L7_2 * 0.5
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1
  L4_2.attack_timer = L5_2
  L4_2.total_dmg = 0
  L4_2.total_times = 0
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L1_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed = L5_2
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroAngel_souls_ult
  L5_2.def = L6_2
  L6_2 = {}
  L7_2 = 400
  L8_2 = -20
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.origin = L6_2
  L6_2 = L3_2.direction
  L5_2.dir = L6_2
  L6_2 = L3_2.battle
  L6_2 = L6_2.delegate
  if L6_2 then
    L6_2 = L3_2.battle
    L6_2 = L6_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.battle_effect_ref = L6_2
  end
  return L4_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 40
  L3_2 = 0.8 * L2_2
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L3_2 = L3_2 * L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.plus_mul
  L3_2 = L3_2 * L4_2
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 24
  return L2_2
end

L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroAngel_ult
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L11_1 = L11_1.heal_plus
  L9_1(L10_1, L11_1)
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L11_1 = L11_1.HeroAngel_souls_ult
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
  L9_1 = override_method
  L10_1 = L8_1.gs_by_damage_type
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.gs_by_damage_type = L9_1
  L9_1 = override_method
  L10_1 = L8_1.calc_events_multiplier
  L11_1 = L7_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.calc_events_multiplier = L9_1
end
