local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    if L3_2 then
      L3_2 = A1_2.manual_position
      if not L3_2 then
        L4_2 = A1_2.target
        if L4_2 then
          L4_2 = A1_2.target
          L3_2 = L4_2.position
        end
      end
      if not L3_2 then
        return
      end
      L4_2 = L2_2.battle
      L4_2 = L4_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.TitanLion_sp1_goal
      L6_2.def = L7_2
      L6_2.origin = L3_2
      L7_2 = L2_2.direction
      L6_2.dir = L7_2
      L4_2(L5_2, L6_2)
      return
    end
  else
    L3_2 = A1_2.attack_counter
    if L3_2 == 2 then
      L3_2 = A1_2.target
      if L3_2 then
        L3_2 = A1_2.target
        L4_2 = L3_2
        L3_2 = L3_2.is_alive
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = A1_2.def
          L3_2 = L3_2.plus_mul
          L4_2 = A1_2.unit
          L4_2 = L4_2.attribs
          L5_2 = A1_2.def
          L5_2 = L5_2.plus_attr
          L4_2 = L4_2[L5_2]
          if not L4_2 then
            L4_2 = 0
          end
          L5_2 = L3_2 * L4_2
          L6_2 = A1_2.def
          L6_2 = L6_2.script_args
          L6_2 = L6_2[1]
          L5_2 = L5_2 + L6_2
          L6_2 = A1_2.unit
          L6_2 = L6_2.skills
          L6_2 = L6_2.TitanLion_ult_support
          if L6_2 then
            L7_2 = L6_2.def
            L3_2 = L7_2.plus_mul
            L7_2 = L6_2.unit
            L7_2 = L7_2.attribs
            L8_2 = A1_2.def
            L8_2 = L8_2.plus_attr
            L7_2 = L7_2[L8_2]
            L4_2 = L7_2 or L4_2
            if not L7_2 then
              L4_2 = 0
            end
            L7_2 = L3_2 * L4_2
            L8_2 = L6_2.def
            L8_2 = L8_2.script_args
            L8_2 = L8_2[1]
            L7_2 = L7_2 + L8_2
            L5_2 = L5_2 + L7_2
          end
          L7_2 = A1_2.target
          L8_2 = L7_2
          L7_2 = L7_2.take_damage
          L9_2 = {}
          L9_2.amount = L5_2
          L10_2 = Constants
          L10_2 = L10_2.damage_type
          L10_2 = L10_2.phisical
          L9_2.damage_type = L10_2
          L9_2.field = "hp"
          L10_2 = A1_2.unit
          L9_2.source = L10_2
          L7_2(L8_2, L9_2)
          if L6_2 then
            L7_2 = A1_2.target
            L8_2 = L7_2
            L7_2 = L7_2.is_alive
            L7_2 = L7_2(L8_2)
            if not L7_2 then
              L7_2 = L6_2.need_cast
              L7_2 = L7_2 + 1
              L6_2.need_cast = L7_2
            end
          end
        end
      end
    else
      L3_2 = A0_2
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.pasv_timer
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.pasv_timer
      L3_2 = L3_2 - A2_2
      A1_2.pasv_timer = L3_2
      L3_2 = A1_2.pasv_timer
      if L3_2 <= 0 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.TitanLion_pasv1
        if L3_2 then
          L4_2 = A1_2.pasv_timer
          L5_2 = L3_2.def
          L5_2 = L5_2.script_args
          L5_2 = L5_2[2]
          L4_2 = L4_2 + L5_2
          A1_2.pasv_timer = L4_2
          L5_2 = L3_2
          L4_2 = L3_2.take_effect_at
          L6_2 = A1_2.unit
          L4_2(L5_2, L6_2)
          L5_2 = L3_2
          L4_2 = L3_2.take_effect_on
          L6_2 = A1_2
          L4_2(L5_2, L6_2)
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  else
    L5_2 = A2_2
    L4_2 = A2_2.take_heal
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L7_2 = "hp"
    L8_2 = L3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L5_2 = A2_2
    L4_2 = A2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.heal_plus
    L6_2.def = L7_2
    L6_2.external = true
    L4_2(L5_2, L6_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.support_skills
  L3_2 = L3_2.TitanLion_atk_support
  L4_2 = L3_2.TitanLion_armor_debuff
  L5_2 = A1_2.unit
  L4_2[L5_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.support_skills
  L3_2 = L3_2.TitanLion_atk_support
  L4_2 = L3_2.TitanLion_armor_debuff
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2[L6_2]
      L6_2 = A1_2.TitanLion_armor_debuff
      if L6_2 then
        L6_2 = A1_2.TitanLion_armor_debuff
        L6_2 = L6_2[A2_2]
        if L6_2 then
          L6_2 = A1_2.TitanLion_armor_debuff
          L6_2 = L6_2[A2_2]
          L7_2 = L5_2.time
          L6_2.timer = L7_2
      end
      else
        L6_2 = common
        L6_2 = L6_2.wraptable
        L7_2 = L5_2
        L8_2 = {}
        L9_2 = A2_2.attribs
        L9_2 = L9_2.PHYSICAL_ARMOR
        L9_2 = -L9_2
        L10_2 = A1_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[2]
        L9_2 = L9_2 * L10_2
        L8_2.PHYSICAL_ARMOR = L9_2
        L9_2 = A2_2.attribs
        L9_2 = L9_2.MAGIC_RESISTANCE
        L9_2 = -L9_2
        L10_2 = A1_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[2]
        L9_2 = L9_2 * L10_2
        L8_2.MAGIC_RESISTANCE = L9_2
        L6_2 = L6_2(L7_2, L8_2)
        L5_2 = L6_2
        L6_2 = Buff
        L6_2 = L6_2.create
        L7_2 = L5_2
        L8_2 = A2_2
        L9_2 = A1_2.unit
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L7_2 = override_method
        L8_2 = L6_2.on_added
        L9_2 = L4_1
        L7_2 = L7_2(L8_2, L9_2)
        L6_2.on_added = L7_2
        L7_2 = override_method
        L8_2 = L6_2.on_removed
        L9_2 = L5_1
        L7_2 = L7_2(L8_2, L9_2)
        L6_2.on_removed = L7_2
        L8_2 = A2_2
        L7_2 = A2_2.add_buff
        L9_2 = L6_2
        L10_2 = A1_2.unit
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.TitanLion_ult_support
  L4_2 = L3_2.need_cast
  if L4_2 then
    L4_2 = L3_2.need_cast
    if 0 < L4_2 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.is_finished
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.do_attack
        L4_2(L5_2)
        L4_2 = L3_2.need_cast
        L4_2 = L4_2 - 1
        L3_2.need_cast = L4_2
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanLion_ult_support
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = L6_2.unit
    L8_2 = L8_2.attribs
    L9_2 = A1_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanLion_ult_support
  if L4_2 and L6_2 then
    L8_2 = A2_2
    L7_2 = A2_2.is_alive
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = L6_2.need_cast
      L7_2 = L7_2 + 1
      L6_2.need_cast = L7_2
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanLion_ult
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.TitanLion_sp1_goal
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.select_target
  L13_1 = L0_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.select_target = L11_1
  L11_1 = override_method
  L12_1 = L10_1.on_attack_frame
  L13_1 = L1_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.on_attack_frame = L11_1
end
L11_1 = titan
L11_1 = L11_1.support_skills
L11_1 = L11_1.TitanLion_atk_support
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.HeroSeaWolf_shield
  L12_1(L13_1, L14_1)
  L12_1 = {}
  L11_1.TitanLion_armor_debuff = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanLion_pasv1
if L12_1 then
  L13_1 = titan
  L14_1 = L12_1.def
  L14_1 = L14_1.script_args
  L14_1 = L14_1[2]
  L13_1.pasv_timer = L14_1
  L13_1 = titan
  L14_1 = override_method
  L15_1 = titan
  L15_1 = L15_1.update
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.update = L14_1
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1.heal_plus
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanLion_ult_support
if L10_1 and L13_1 then
  L13_1.need_cast = 0
  L14_1 = titan
  L15_1 = override_method
  L16_1 = titan
  L16_1 = L16_1.do_delay_damage
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_delay_damage = L15_1
  L14_1 = override_method
  L15_1 = L10_1.power
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L10_1.power = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
