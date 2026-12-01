local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 4141
L2_1 = require
L3_1 = "model.battle.buffs.retract"
L2_1 = L2_1(L3_1)
L3_1 = 1033
L4_1 = 1034

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L4_2 = -L4_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.buff_effects
    L6_2 = L6_2.untargetable
    if L6_2 then
    else
      L6_2 = A1_2.parent_skill
      L7_2 = L6_2
      L6_2 = L6_2.get_element_coeff
      L8_2 = A1_2.unit
      L9_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = L5_2
      L7_2 = L5_2.take_heal
      L9_2 = A1_2.parent_skill
      L9_2 = L9_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L9_2 = L9_2 * L6_2
      L10_2 = "hp"
      L11_2 = A1_2.unit
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L8_2 = L5_2
      L7_2 = L5_2.add_effect
      L9_2 = {}
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.heal_plus
      L9_2.def = L10_2
      L7_2(L8_2, L9_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.parent_skill
    L5_2 = L4_2
    L4_2 = L4_2.base_take_effect_on
    L6_2 = A2_2
    L7_2 = A1_2.unit
    L4_2(L5_2, L6_2, L7_2)
  end
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = A1_2.affect_camp
  L5_2 = -L5_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = A1_2.affected_unit
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = A1_2.buff
      L9_2 = L6_2
      L10_2 = A1_2.unit
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L7_2.area = A1_2
      L8_2 = override_method
      L9_2 = L7_2.on_added
      L10_2 = L7_1
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.on_added = L8_2
      L9_2 = L6_2
      L8_2 = L6_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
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
        L9_2 = A1_2.debuff
        L10_2 = L6_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2.area = A1_2
        L9_2 = override_method
        L10_2 = L8_2.on_added
        L11_2 = L7_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_added = L9_2
        L9_2 = override_method
        L10_2 = L8_2.on_removed
        L11_2 = L8_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_removed = L9_2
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

function L10_1(A0_2, A1_2)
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

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = 5.1
  L4_2 = common
  L4_2 = L4_2.copy
  L5_2 = A1_2.position
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L2_2.opp_camp
  L5_2.affect_camp = L6_2
  L5_2.position = L4_2
  L5_2.effect_scale = 0.14
  L5_2.effect = "TitanWater#animation_TitanWater_area"
  L5_2.interval = 1
  L5_2.time = L3_2
  L6_2 = {}
  L7_2 = A0_2.def
  L7_2 = L7_2.aoe_radius
  L6_2.aoe = L7_2
  L6_2.parent_skill = A0_2
  L7_2 = L2_2.opp_camp
  L6_2.affect_camp = L7_2
  L7_2 = L0_1.create
  L8_2 = L2_2
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L7_2.timer = 0.9
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L6_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_at
  L10_2 = L5_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_at = L8_2
  L8_2 = titan
  L8_2 = L8_2.skills
  L8_2 = L8_2.TitanWater_ult_support
  if L8_2 then
    L9_2 = {}
    L7_2.affected_unit = L9_2
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = Defs
    L10_2 = L10_2.buffs
    L10_2 = L10_2.by_id
    L11_2 = L4_1
    L10_2 = L10_2[L11_2]
    L11_2 = {}
    L12_2 = L8_2.def
    L12_2 = L12_2.script_args
    L12_2 = L12_2[1]
    L11_2.HEALTH_SUPPLY = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.buff = L9_2
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = Defs
    L10_2 = L10_2.buffs
    L10_2 = L10_2.by_id
    L11_2 = L3_1
    L10_2 = L10_2[L11_2]
    L11_2 = {}
    L12_2 = L8_2.def
    L12_2 = L12_2.script_args
    L12_2 = L12_2[2]
    L12_2 = -L12_2
    L11_2.MAGIC_RESISTANCE = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.debuff = L9_2
    L9_2 = override_method
    L10_2 = L7_2.update
    L11_2 = L9_1
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.update = L9_2
    L9_2 = override_method
    L10_2 = L7_2.terminate
    L11_2 = L10_1
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.terminate = L9_2
  end
  L9_2 = L2_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  return L7_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_sq
    L9_2 = L7_2.position
    L10_2 = A2_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2 ^ 0.5
    L9_2 = A1_2.def
    L9_2 = L9_2.aoe_radius
    if L8_2 < L9_2 and L7_2 ~= A2_2 then
      L9_2 = L2_1.create
      L10_2 = Defs
      L10_2 = L10_2.buffs
      L10_2 = L10_2.by_id
      L11_2 = L1_1
      L10_2 = L10_2[L11_2]
      L11_2 = L7_2
      L12_2 = L3_2
      L13_2 = 70
      L14_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
      L11_2 = L7_2
      L10_2 = L7_2.add_buff
      L12_2 = L9_2
      L13_2 = L3_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
  L4_2 = L11_1
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanWater_pasv1
  L8_2 = L6_2
  L7_2 = L6_2.select_target
  L7_2(L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.do_attack
  L7_2(L8_2)
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = A1_2.unit
  L8_2 = L8_2.passive_skill_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.def
    if L12_2 then
      L12_2 = L11_2.def
      L12_2 = L12_2.name
      if L12_2 then
        L12_2 = L11_2.def
        L12_2 = L12_2.name
        if L12_2 == "TitanWater_atk_support" then
          L6_2 = L11_2
        end
      end
    end
  end
  if L6_2 then
    L8_2 = A1_2
    L7_2 = A1_2.get_element_coeff
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L6_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L8_2 = L8_2 * L7_2
    L4_2 = L4_2 + L8_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L17_1 = titan
L17_1 = L17_1.skills
L17_1 = L17_1.TitanWater_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L4_1
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L3_1
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.TitanMWater_area
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
end
L18_1 = titan
L18_1 = L18_1.skills
L18_1 = L18_1.TitanWater_atk
L19_1 = titan
L19_1 = L19_1.skills
L19_1 = L19_1.TitanWater_pasv1
if L19_1 then
  L20_1 = override_method
  L21_1 = L18_1.take_effect_on
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L18_1.take_effect_on = L20_1
end
L20_1 = titan
L21_1 = L20_1
L20_1 = L20_1.have_passive_skill
L22_1 = "TitanWater_atk_support"
L20_1 = L20_1(L21_1, L22_1)
if L18_1 and L20_1 then
  L21_1 = override_method
  L22_1 = L18_1.power
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L18_1.power = L21_1
  L21_1 = override_method
  L22_1 = L18_1.do_attack
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L18_1.do_attack = L21_1
end
