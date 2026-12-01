local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanSquare_ult
  L3_2 = A1_2.support_skills
  L3_2 = L3_2.TitanSquare_ult_support
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L2_2.def
    L6_2 = {}
    L6_2.aoe_origin = "target"
    L6_2.aoe_form = "circle"
    L7_2 = L3_2.def
    L7_2 = L7_2.aoe_radius
    L6_2.aoe_radius = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
    L5_2 = L2_2
    L4_2 = L2_2.set_aoe_shape_function
    L4_2(L5_2)
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = 1
  if A3_2 then
    L7_2 = A1_2.unit
    L7_2 = L7_2.attribs
    L7_2 = L7_2.MAGIC_STRENGTH
    L8_2 = A3_2.attribs
    L8_2 = L8_2.MAGIC_STRENGTH
    if L7_2 > L8_2 then
      L7_2 = A1_2.unit
      L7_2 = L7_2.support_skills
      L7_2 = L7_2.TitanSquare_ult_support
      L8_2 = L7_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L8_2 = L8_2 * 0.01
      L6_2 = L6_2 + L8_2
    end
  end
  L7_2 = L4_2 * L6_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  A1_2.attack_counter = 0
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.get_affected_camp
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A1_2.target_list = L4_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.target_list = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = #A1_2
  L3_2 = nil
  L4_2 = 1
  L5_2 = L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.unit
    L8_2 = L8_2.battle
    L8_2 = L8_2.rand
    L10_2 = L8_2
    L9_2 = L8_2.random
    L11_2 = 1
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L3_2 = A1_2[L9_2]
    if L3_2 then
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = A1_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L11_2 = L3_2
      L10_2 = L3_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = L3_2.buff_effects
        L10_2 = L10_2.untargetable
        if not L10_2 then
          return L3_2
        end
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.select_target
  return L4_2(L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A1_2.target = nil
  L2_2 = A1_2.target_list
  L2_2 = L2_2[1]
  if L2_2 then
    L2_2 = L4_1
    L3_2 = A1_2
    L4_2 = A1_2.target_list
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.target = L2_2
  else
    L3_2 = A1_2
    L2_2 = A1_2.select_target
    L2_2 = L2_2(L3_2)
    A1_2.target = L2_2
  end
  L2_2 = A1_2.target
  if not L2_2 then
    return
  end
  L2_2 = A1_2.attack_counter
  if 4 < L2_2 then
    L2_2 = A1_2.def
    L3_2 = common
    L3_2 = L3_2.wraptable
    L4_2 = A1_2.def
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.magic
    L5_2.damage_type = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.def = L3_2
    L4_2 = A1_2
    L3_2 = A1_2.create_projectile
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.enable_track
      L6_2 = A1_2.target
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.unit
      L4_2 = L4_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.add_projectile
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
    A1_2.def = L2_2
  else
    L3_2 = A1_2
    L2_2 = A1_2.create_projectile
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.enable_track
      L5_2 = A1_2.target
      L3_2(L4_2, L5_2)
      L3_2 = A1_2.unit
      L3_2 = L3_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.add_projectile
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.improved
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.support_skills
    L4_2 = L4_2.TitanSquare_atk_support
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_at
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.cast_counter
  if L4_2 == 0 then
    L4_2 = A1_2.phase_list
    L4_2 = L4_2[1]
    L4_2.action_name = "atk"
    L4_2 = A1_2.phase_list
    L4_2 = L4_2[1]
    L4_2 = L4_2.event_list
    L4_2 = L4_2[1]
    L4_2.time = 1.2
    A1_2.improved = nil
    L4_2 = A1_2.cast_counter
    L4_2 = L4_2 + 1
    A1_2.cast_counter = L4_2
  else
    L4_2 = A1_2.cast_counter
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 >= L5_2 then
      L4_2 = A1_2.phase_list
      L4_2 = L4_2[1]
      L4_2.action_name = "atk2"
      L4_2 = A1_2.phase_list
      L4_2 = L4_2[1]
      L4_2 = L4_2.event_list
      L4_2 = L4_2[1]
      L4_2.time = 0.6
      A1_2.improved = true
      A1_2.cast_counter = 0
    else
      L4_2 = A1_2.cast_counter
      L4_2 = L4_2 + 1
      A1_2.cast_counter = L4_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L5_2 = A2_2.self_camp
  L6_2 = L4_2.opp_camp
  if L5_2 == L6_2 then
    L6_2 = A2_2
    L5_2 = A2_2.take_damage
    L7_2 = {}
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2.amount = L8_2
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.holy
    L7_2.damage_type = L8_2
    L7_2.field = "mp"
    L7_2.source = L4_2
    L5_2(L6_2, L7_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.hit_snd_positive_aura_1
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.aoe_atk_timer
    if L3_2 then
      goto lbl_13
    end
  end
  do return end
  ::lbl_13::
  L3_2 = A1_2.aoe_atk_timer
  L3_2 = L3_2 + A2_2
  A1_2.aoe_atk_timer = L3_2
  L3_2 = A1_2.aoe_atk_timer
  L4_2 = A1_2.skills
  L4_2 = L4_2.TitanSquare_pasv1
  L4_2 = L4_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  if L3_2 >= L4_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.TitanSquare_pasv1
    L4_2 = L3_2
    L3_2 = L3_2.take_effect_at
    L5_2 = A1_2.position
    L6_2 = A1_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A1_2.aoe_atk_timer
    L4_2 = A1_2.skills
    L4_2 = L4_2.TitanSquare_pasv1
    L4_2 = L4_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[2]
    L3_2 = L3_2 - L4_2
    A1_2.aoe_atk_timer = L3_2
  end
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanSquare_pasv2
  if L2_2 then
    L3_2 = common
    L3_2 = L3_2.wraptable
    L4_2 = L2_2.buff_def
    L5_2 = {}
    L6_2 = L2_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L5_2.PHYSICAL_DAMAGE = L6_2
    L6_2 = L2_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L5_2.MAGIC_STRENGTH = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L2_2.buff_def
    L6_2 = {}
    L7_2 = L2_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L7_2 = -L7_2
    L6_2.PHYSICAL_DAMAGE = L7_2
    L7_2 = L2_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[2]
    L7_2 = -L7_2
    L6_2.MAGIC_STRENGTH = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A1_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L8_2 = L2_2
    L7_2 = L2_2.affected_camp
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = nil
      L10_2 = L8_2.self_camp
      L11_2 = A1_2.self_camp
      if L10_2 == L11_2 then
        L10_2 = Buff
        L11_2 = L3_2
        L12_2 = L8_2
        L13_2 = A1_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L9_2 = L10_2
        L10_2 = override_method
        L11_2 = L9_2.is_positive_buff
        L12_2 = L11_1
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.is_positive_buff = L10_2
      else
        L10_2 = Buff
        L11_2 = L4_2
        L12_2 = L8_2
        L13_2 = A1_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L9_2 = L10_2
      end
      L10_2 = override_method
      L11_2 = L9_2.is_conflict_invulnerable
      L12_2 = L12_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.is_conflict_invulnerable = L10_2
      L10_2 = override_method
      L11_2 = L9_2.is_conflict_invincible
      L12_2 = L12_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.is_conflict_invincible = L10_2
      L11_2 = L8_2
      L10_2 = L8_2.add_buff
      L12_2 = L9_2
      L13_2 = A1_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanSquare_ult
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.start
  L17_1 = L2_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.start = L15_1
  L15_1 = override_method
  L16_1 = L14_1.finish
  L17_1 = L3_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.finish = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
  L15_1 = override_method
  L16_1 = L14_1.do_attack
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_attack = L15_1
end
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanSquare_atk
L16_1 = titan
L16_1 = L16_1.support_skills
L16_1 = L16_1.TitanSquare_atk_support
if L15_1 and L16_1 then
  L15_1.cast_counter = 0
  L17_1 = override_method
  L18_1 = L15_1.start
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.start = L17_1
  L17_1 = override_method
  L18_1 = L15_1.take_effect_at
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L15_1.take_effect_on
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.take_effect_on = L17_1
end
L17_1 = titan
L17_1 = L17_1.support_skills
L17_1 = L17_1.TitanSquare_ult_support
if L14_1 and L17_1 then
  L18_1 = titan
  L19_1 = override_method
  L20_1 = titan
  L20_1 = L20_1.reset
  L21_1 = L0_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.reset = L19_1
  L18_1 = override_method
  L19_1 = L14_1.power
  L20_1 = L1_1
  L18_1 = L18_1(L19_1, L20_1)
  L14_1.power = L18_1
end
L18_1 = titan
L18_1 = L18_1.skills
L18_1 = L18_1.TitanSquare_pasv1
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
  L19_1 = titan
  L20_1 = override_method
  L21_1 = titan
  L21_1 = L21_1.update
  L22_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.update = L20_1
  L19_1 = titan
  L19_1.aoe_atk_timer = 0
end
L19_1 = titan
L19_1 = L19_1.skills
L19_1 = L19_1.TitanSquare_pasv2
if L19_1 then
  L20_1 = titan
  L21_1 = override_method
  L22_1 = titan
  L22_1 = L22_1.reset
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.reset = L21_1
end
