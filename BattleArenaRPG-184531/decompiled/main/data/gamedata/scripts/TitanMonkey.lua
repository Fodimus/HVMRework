local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if A2_2 == L5_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[3]
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L7_2 = Engine
    L7_2 = L7_2.vec_normalize
    L8_2 = Engine
    L8_2 = L8_2.vec_comp_mult
    L9_2 = {}
    L10_2 = 1
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L10_2 = Engine
    L10_2 = L10_2.vec_sub
    L11_2 = A2_2.position
    L12_2 = L4_2.position
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2)
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L8_2 = A2_2.position
    L8_2 = L8_2[1]
    L9_2 = L4_2.position
    L9_2 = L9_2[1]
    if L8_2 == L9_2 then
      L8_2 = Engine
      L8_2 = L8_2.vec_normalize
      L9_2 = {}
      L10_2 = L4_2.direction
      L11_2 = 0
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L8_2 = L8_2(L9_2)
      L7_2 = L8_2
    end
    L9_2 = A2_2
    L8_2 = A2_2.knock_up
    L10_2 = L5_2
    L11_2 = Engine
    L11_2 = L11_2.vec_mult
    L12_2 = L7_2
    L13_2 = L6_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affected_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = Engine
    L7_2 = L7_2.calc_distance_sq
    L8_2 = L6_2.position
    L9_2 = A1_2.position
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2 ^ 0.5
    L8_2 = A1_2.aoe
    if L7_2 < L8_2 then
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if not L8_2 then
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = A1_2.buff
        L10_2 = L6_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2.area = A1_2
        L9_2 = override_method
        L10_2 = L8_2.on_added
        L11_2 = L2_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_added = L9_2
        L10_2 = L6_2
        L9_2 = L6_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
    else
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.remove_buff
        L10_2 = A1_2.affected_unit
        L10_2 = L10_2[L6_2]
        L8_2(L9_2, L10_2)
        L8_2 = A1_2.affected_unit
        L8_2[L6_2] = nil
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.support_skills
  L5_2 = L5_2.TitanMonkey_ult_support
  L7_2 = L4_2
  L6_2 = L4_2.take_heal
  L8_2 = L5_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L9_2 = "hp"
  L10_2 = L4_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = L4_2
  L6_2 = L4_2.add_effect
  L8_2 = {}
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.heal_plus
  L8_2.def = L9_2
  L8_2.external = true
  L6_2(L7_2, L8_2)
  L6_2 = 5.666
  L7_2 = A2_2
  L8_2 = {}
  L9_2 = L4_2.opp_camp
  L8_2.affect_camp = L9_2
  L8_2.position = L7_2
  L8_2.effect_scale = 0.14
  L8_2.effect = "TitanMonkey#animation_TitanMonkey_area"
  L9_2 = L6_2 + 1
  L8_2.interval = L9_2
  L8_2.time = L6_2
  L9_2 = {}
  L10_2 = L5_2.def
  L10_2 = L10_2.aoe_radius
  L9_2.aoe = L10_2
  L10_2 = L4_2.opp_camp
  L9_2.affected_camp = L10_2
  L10_2 = L5_2.buff_def
  L9_2.buff = L10_2
  L10_2 = L0_1.create
  L11_2 = L4_2
  L12_2 = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L3_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = override_method
  L12_2 = L10_2.terminate
  L13_2 = L4_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.terminate = L11_2
  L11_2 = {}
  L10_2.affected_unit = L11_2
  L11_2 = L4_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  return L10_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L7_2 = L6_2.support_skills
  L7_2 = L7_2.TitanMonkey_atk_support
  if L4_2 and L7_2 then
    L8_2 = L6_2.hp
    L9_2 = L6_2.attribs
    L9_2 = L9_2.HP
    L8_2 = L8_2 / L9_2
    if 0.5 <= L8_2 then
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L10_2 = L7_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[3]
      L9_2 = L9_2[L10_2]
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = A2_2
      L13_2 = L6_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = A2_2
      L11_2 = A2_2.add_buff
      L13_2 = L10_2
      L14_2 = L6_2
      L11_2(L12_2, L13_2, L14_2)
    else
      L10_2 = L6_2
      L9_2 = L6_2.take_heal
      L11_2 = L7_2.def
      L11_2 = L11_2.script_args
      L11_2 = L11_2[1]
      L12_2 = "hp"
      L13_2 = L6_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
      L10_2 = L6_2
      L9_2 = L6_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.heal_plus
      L11_2.def = L12_2
      L11_2.external = true
      L9_2(L10_2, L11_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.support_skills
  L6_2 = L6_2.TitanMonkey_atk_support
  L8_2 = L6_2
  L7_2 = L6_2.power
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2 + L7_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A1_2.skills
  L6_2 = L6_2.TitanMonkey_pasv1
  if A4_2 ~= "hp" or not L6_2 then
    return L5_2
  end
  L7_2 = A1_2.hp
  L8_2 = A1_2.attribs
  L8_2 = L8_2.HP
  L7_2 = L7_2 / L8_2
  L7_2 = 1 - L7_2
  L8_2 = L7_2 * 0.2
  L9_2 = L6_2.def
  L9_2 = L9_2.base_value
  L8_2 = L8_2 * L9_2
  L8_2 = 1 - L8_2
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = 1
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = L5_2 * L8_2
  L11_2, L12_2 = L11_2(L12_2)
  return L9_2(L10_2, L11_2, L12_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.TitanMonkey_pasv1
  if L4_2 and L3_2 < 0 then
    L5_2 = A1_2.hp
    L6_2 = A1_2.attribs
    L6_2 = L6_2.HP
    L5_2 = L5_2 / L6_2
    L5_2 = 1 - L5_2
    L6_2 = L5_2 * 0.2
    L7_2 = L4_2.def
    L7_2 = L7_2.base_value
    L6_2 = L6_2 * L7_2
    L6_2 = 1 - L6_2
    L3_2 = L3_2 * L6_2
  end
  return L3_2
end

L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanMonkey_ult
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L1_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
end
L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanMonkey_atk
L12_1 = titan
L12_1 = L12_1.support_skills
L12_1 = L12_1.TitanMonkey_atk_support
if L11_1 and L12_1 then
  L14_1 = L11_1
  L13_1 = L11_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1.heal_plus
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L11_1.take_effect_on
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L11_1.take_effect_on = L13_1
  L13_1 = override_method
  L14_1 = L11_1.power
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L11_1.power = L13_1
end
L13_1 = titan
L13_1 = L13_1.support_skills
L13_1 = L13_1.TitanMonkey_ult_support
if L10_1 and L13_1 then
  L15_1 = L10_1
  L14_1 = L10_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.TitanMonkey_area
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L10_1.take_effect_at
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L10_1.take_effect_at = L14_1
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanMonkey_pasv1
if L14_1 then
  L15_1 = titan
  L16_1 = override_method
  L17_1 = titan
  L17_1 = L17_1.get_hp_regen
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.get_hp_regen = L16_1
  L15_1 = titan
  L16_1 = override_method
  L17_1 = titan
  L17_1 = L17_1.get_lost_hp_after_immunity
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.get_lost_hp_after_immunity = L16_1
end
