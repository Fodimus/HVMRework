local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1
L0_1 = 5019
L1_1 = 1023
L2_1 = {}
L3_1 = 4018
L4_1 = 14
L5_1 = 1
L6_1 = 623
L2_1[1] = L3_1
L2_1[2] = L4_1
L2_1[3] = L5_1
L2_1[4] = L6_1
L3_1 = 623
L4_1 = 1
L5_1 = 615
L6_1 = 463
L7_1 = require
L8_1 = "model.battle.buffs.defend"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.buffs.fear"
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L7_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L6_2 = A1_2.attack_counter
      if L6_2 == 2 then
        L7_2 = A2_2
        L6_2 = A2_2.hurt
        L6_2(L7_2)
      else
        L6_2 = Defs
        L6_2 = L6_2.buffs
        L6_2 = L6_2.by_id
        L7_2 = L1_1
        L6_2 = L6_2[L7_2]
        L7_2 = common
        L7_2 = L7_2.wraptable
        L8_2 = L6_2
        L9_2 = {}
        L10_2 = A1_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[1]
        L9_2.MAGIC_RESISTANCE = L10_2
        L10_2 = A1_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[2]
        L9_2.time = L10_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L7_2
        L10_2 = A2_2
        L11_2 = L5_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = A2_2
        L9_2 = A2_2.add_buff
        L11_2 = L8_2
        L12_2 = L5_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 50
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L4_2 = 10 * L3_2
  L4_2 = L4_2 - 1
  L4_2 = L4_2 * 0.04
  L3_2 = 1 + L4_2
  L4_2 = A1_2.level
  L4_2 = L4_2 * L2_2
  L4_2 = L4_2 * L3_2
  return L4_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A2_2.def
      L4_2 = L4_2.unit_type
      L5_2 = Constants
      L5_2 = L5_2.unit_type
      L5_2 = L5_2.titan
      if L4_2 == L5_2 then
        L5_2 = A1_2
        L4_2 = A1_2.is_alive
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L4_2 = A1_2.passive1_damage
          if not L4_2 then
            L4_2 = 0
          end
          L4_2 = L4_2 + 1
          A1_2.passive1_damage = L4_2
        end
      end
    end
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.passive1_damage
  if L3_2 then
    L3_2 = 1
    L4_2 = A1_2.passive1_damage
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A1_2.skills
      L7_2 = L7_2.TitanMorta_pasv1
      L9_2 = L7_2
      L8_2 = L7_2.select_target
      L10_2 = nil
      L8_2(L9_2, L10_2)
      L8_2 = L7_2.target
      if L8_2 then
        L8_2 = L7_2.target
        L9_2 = L8_2
        L8_2 = L8_2.is_alive
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L9_2 = L7_2
          L8_2 = L7_2.base_take_effect_on
          L10_2 = L7_2.target
          L11_2 = A1_2
          L8_2(L9_2, L10_2, L11_2)
        end
      end
      L9_2 = A1_2
      L8_2 = A1_2.is_alive
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = L7_2.def
        L8_2 = L8_2.script_args
        L8_2 = L8_2[1]
        L10_2 = A1_2
        L9_2 = A1_2.take_heal
        L11_2 = L8_2
        L12_2 = "hp"
        L13_2 = A1_2
        L9_2(L10_2, L11_2, L12_2, L13_2)
      end
    end
    A1_2.passive1_damage = nil
  end
end

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = 30
  L5_2 = L3_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.used_counter
  L4_2 = L4_2 + 1
  A1_2.used_counter = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.used_counter
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    if L5_2 >= L6_2 then
      L6_2 = A2_2
      L5_2 = A2_2.is_alive
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A1_2.used_counter
        L6_2 = A1_2.def
        L6_2 = L6_2.script_args
        L6_2 = L6_2[1]
        L5_2 = L5_2 - L6_2
        A1_2.used_counter = L5_2
        L5_2 = A1_2.unit
        L6_2 = L5_2.battle
        L6_2 = L6_2.rand
        L8_2 = L6_2
        L7_2 = L6_2.random_element
        L9_2 = L2_1
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L4_1
        if L7_2 == L8_2 then
          L8_2 = A1_2.def
          L8_2 = L8_2.script_args
          L8_2 = L8_2[3]
          if L8_2 then
            goto lbl_42
          end
        end
        L8_2 = 0
        ::lbl_42::
        L10_2 = A1_2
        L9_2 = A1_2.get_element_coeff
        L11_2 = A1_2.unit
        L12_2 = A2_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L10_2 = common
        L10_2 = L10_2.wraptable
        L11_2 = Defs
        L11_2 = L11_2.buffs
        L11_2 = L11_2.by_id
        L11_2 = L11_2[L7_2]
        L12_2 = {}
        L13_2 = -1 * L8_2
        L13_2 = L13_2 * L9_2
        L12_2.HEALTH_SUPPLY = L13_2
        L13_2 = A1_2.def
        L13_2 = L13_2.script_args
        L13_2 = L13_2[2]
        L12_2.time = L13_2
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = nil
        L12_2 = L3_1
        if L7_2 == L12_2 then
          L12_2 = L8_1.create
          L13_2 = L10_2
          L14_2 = A2_2
          L15_2 = L5_2
          L16_2 = A2_2.direction
          L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
          L11_2 = L12_2
        else
          L12_2 = Buff
          L12_2 = L12_2.create
          L13_2 = L10_2
          L14_2 = A2_2
          L15_2 = L5_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L11_2 = L12_2
        end
        L13_2 = A2_2
        L12_2 = A2_2.add_buff
        L14_2 = L11_2
        L15_2 = L5_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L3_2 = 1 / L3_2
  L4_2 = 148.5 * L3_2
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = 10 * L5_2
  L6_2 = L6_2 - 1
  L6_2 = L6_2 * 0.04
  L5_2 = 1 + L6_2
  L6_2 = A1_2.level
  L6_2 = L6_2 * L4_2
  L6_2 = L6_2 * L5_2
  L2_2 = L2_2 + L6_2
  L7_2 = -10 * L3_2
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[3]
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[2]
  L8_2 = L8_2 * L9_2
  L9_2 = L8_2 * L7_2
  L2_2 = L2_2 + L9_2
  return L2_2
end

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_invulnerable
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.add_invulnerable_popup
    L2_2(L3_2)
  else
    L2_2 = A0_2.attack_skill
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.take_damage
      L4_2 = {}
      L5_2 = A0_2.attack_skill
      L5_2 = L5_2.def
      L5_2 = L5_2.script_args
      L5_2 = L5_2[1]
      L4_2.amount = L5_2
      L4_2.ult = false
      L5_2 = Constants
      L5_2 = L5_2.damage_type
      L5_2 = L5_2.holy
      L4_2.damage_type = L5_2
      L4_2.field = "hp"
      L5_2 = A0_2.caster
      L4_2.source = L5_2
      L2_2(L3_2, L4_2)
    end
  end
end

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 - A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  if L3_2 <= 0 then
    L3_2 = A1_2.attack_timer
    L3_2 = L3_2 + 1
    A1_2.attack_timer = L3_2
    L3_2 = L19_1
    L4_2 = A1_2
    L3_2(L4_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.attack_skill
  L2_2 = L2_2.affected_units
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.attack_skill
  L2_2 = L2_2.affected_units
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.used_counter
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[5]
  if L5_2 < L6_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_invulnerable
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L6_2 = L5_1
      L5_2 = L5_2[L6_2]
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = L5_2
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[3]
      L8_2.MAGIC_STRENGTH = L9_2
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[4]
      L8_2.IGNORE_MAGIC_RESISTANCE = L9_2
      L8_2.time = 999
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = L4_2
      L10_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L4_2
      L8_2 = L4_2.add_buff
      L10_2 = L7_2
      L11_2 = L4_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L5_2 = A1_2.affected_units
  L5_2 = L5_2[A2_2]
  if not L5_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L6_1
    L5_2 = L5_2[L6_2]
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L8_2.HEALTH_SUPPLY = 0
    L9_2 = A1_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[2]
    L9_2 = L9_2 + 0.1
    L8_2.time = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = A2_2
    L10_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L7_2.attack_timer = 1
    L7_2.attack_skill = A1_2
    L8_2 = override_method
    L9_2 = L7_2.update
    L10_2 = L20_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.update = L8_2
    L8_2 = override_method
    L9_2 = L7_2.on_added
    L10_2 = L21_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_added = L8_2
    L8_2 = override_method
    L9_2 = L7_2.on_removed
    L10_2 = L22_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_removed = L8_2
    L9_2 = A2_2
    L8_2 = A2_2.add_buff
    L10_2 = L7_2
    L11_2 = L4_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 5
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2 = L4_2 * L5_2
  L5_2 = L4_2 * L3_2
  L2_2 = L2_2 + L5_2
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[3]
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[4]
  L6_2 = L6_2 * 4
  L7_2 = 20
  L8_2 = L5_2 + L6_2
  L8_2 = L8_2 * L7_2
  L8_2 = L8_2 * 0.3
  L2_2 = L2_2 + L8_2
  return L2_2
end

L25_1 = titan
L25_1 = L25_1.skills
L25_1 = L25_1.TitanMorta_ult
if L25_1 then
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_buff
  L28_1 = L0_1
  L26_1(L27_1, L28_1)
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_buff
  L28_1 = L1_1
  L26_1(L27_1, L28_1)
  L26_1 = override_method
  L27_1 = L25_1.start
  L28_1 = L9_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.start = L26_1
  L26_1 = override_method
  L27_1 = L25_1.finish
  L28_1 = L10_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.finish = L26_1
  L26_1 = override_method
  L27_1 = L25_1.take_effect_on
  L28_1 = L11_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_on = L26_1
  L26_1 = override_method
  L27_1 = L25_1.gs_by_buff
  L28_1 = L12_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.gs_by_buff = L26_1
end
L26_1 = titan
L26_1 = L26_1.skills
L26_1 = L26_1.TitanMorta_pasv1
if L26_1 then
  L27_1 = titan
  L28_1 = override_method
  L29_1 = titan
  L29_1 = L29_1.handle_unit_die_event
  L30_1 = L13_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.handle_unit_die_event = L28_1
  L27_1 = titan
  L28_1 = override_method
  L29_1 = titan
  L29_1 = L29_1.do_delay_damage
  L30_1 = L14_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.do_delay_damage = L28_1
  L27_1 = override_method
  L28_1 = L26_1.calc_events_multiplier
  L29_1 = L15_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.calc_events_multiplier = L27_1
  L27_1 = override_method
  L28_1 = L26_1.gs_by_damage_type
  L29_1 = L16_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.gs_by_damage_type = L27_1
end
L27_1 = titan
L27_1 = L27_1.support_skills
L27_1 = L27_1.TitanMorta_atk_support
if L27_1 then
  L27_1.used_counter = 0
  L28_1 = ipairs
  L29_1 = L2_1
  L28_1, L29_1, L30_1 = L28_1(L29_1)
  for L31_1, L32_1 in L28_1, L29_1, L30_1 do
    L34_1 = L27_1
    L33_1 = L27_1.register_additional_buff
    L35_1 = L32_1
    L33_1(L34_1, L35_1)
  end
  L28_1 = override_method
  L29_1 = L27_1.take_effect_on
  L30_1 = L17_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.take_effect_on = L28_1
  L28_1 = override_method
  L29_1 = L27_1.gs_by_buff
  L30_1 = L18_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.gs_by_buff = L28_1
end
L28_1 = titan
L28_1 = L28_1.support_skills
L28_1 = L28_1.TitanMorta_ult_support
if L28_1 then
  L28_1.used_counter = 0
  L29_1 = {}
  L28_1.affected_units = L29_1
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_buff
  L31_1 = L5_1
  L29_1(L30_1, L31_1)
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_buff
  L31_1 = L6_1
  L29_1(L30_1, L31_1)
  L29_1 = override_method
  L30_1 = L28_1.take_effect_on
  L31_1 = L23_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.take_effect_on = L29_1
  L29_1 = override_method
  L30_1 = L28_1.gs_by_buff
  L31_1 = L24_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.gs_by_buff = L29_1
end
