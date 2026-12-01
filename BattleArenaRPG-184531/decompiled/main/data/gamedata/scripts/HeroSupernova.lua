local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.Supernova_pasv
  L4_2 = L3_2.def
  L6_2 = L2_2
  L5_2 = L2_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L2_2
    L5_2 = L2_2.set_hp
    L7_2 = L4_2.script_args
    L7_2 = L7_2[2]
    L8_2 = L2_2.config
    L8_2 = L8_2.hp_mod
    if not L8_2 then
      L8_2 = 1
    end
    L7_2 = L7_2 * L8_2
    L5_2(L6_2, L7_2)
  end
  L2_2.is_dandan = false
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "[Supernova] try revival "
  L8_2 = L2_2
  L7_2 = L2_2.is_alive
  L7_2 = L7_2(L8_2)
  L8_2 = L2_2.hp
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L4_2 = L4_2 * L3_2
  L2_2 = L2_2 + L4_2
  return L2_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_2.skills
    L3_2 = L3_2.Supernova_atk3
    if L3_2 then
      L5_2 = L2_2
      L4_2 = L2_2.cast_skill
      L6_2 = L3_2
      L7_2 = L3_2.target
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L3_1(A0_2, A1_2, A2_2)
  return A2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A4_2.field
  if not L5_2 then
    L5_2 = "hp"
  end
  if L5_2 ~= "hp" then
    return A2_2
  end
  if 0 < A2_2 then
    L6_2 = 1
    if L6_2 then
      goto lbl_14
    end
  end
  L6_2 = 0
  ::lbl_14::
  L7_2 = A1_2.shield
  L7_2 = L7_2 - L6_2
  A1_2.shield = L7_2
  L7_2 = A1_2.shield
  if L7_2 <= 0 then
    L7_2 = A1_2.unit
    L8_2 = L7_2
    L7_2 = L7_2.remove_buff
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    L7_2 = A2_2 - L6_2
    return L7_2
  end
  return L6_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A1_2.config
    L5_2 = L5_2.is_summoned
    if L5_2 then
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
      return
    end
  end
  L6_2 = A1_2
  L5_2 = A1_2.must_unit_die
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = A1_2.is_dandan
  if not L5_2 then
    L5_2 = A1_2.custom_data
    if L5_2 ~= 3 then
      L5_2 = A1_2.custom_data
      if not L5_2 then
        L5_2 = 0
      end
      L5_2 = L5_2 + 1
      A1_2.custom_data = L5_2
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "[Supernova] wait revival num "
      L7_2 = A1_2.custom_data
      L5_2(L6_2, L7_2)
      L6_2 = A1_2
      L5_2 = A1_2.change_state
      L7_2 = Constants
      L7_2 = L7_2.unit_state
      L7_2 = L7_2.dying
      L5_2(L6_2, L7_2)
      A1_2.is_dandan = true
      L6_2 = A1_2
      L5_2 = A1_2.remove_all_buffs
      L5_2(L6_2)
      A1_2.can_cast_manual = false
      A1_2.disable_cast_manual_reason = "die"
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      A1_2.walk_velocity = L5_2
      L5_2 = A1_2.custom_data
      if L5_2 == 1 then
        A1_2.hp = 4
      else
        L5_2 = A1_2.custom_data
        if L5_2 == 2 then
          A1_2.hp = 3
        else
          L5_2 = A1_2.custom_data
          if L5_2 == 3 then
            A1_2.hp = 2
          end
        end
      end
      A1_2.mp = 0
      L5_2 = 129
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L6_2 = L6_2[L5_2]
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = A1_2
      L10_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if L7_2 then
        L8_2 = override_method
        L9_2 = L7_2.on_removed
        L10_2 = L0_1
        L8_2 = L8_2(L9_2, L10_2)
        L7_2.on_removed = L8_2
      end
      L9_2 = A1_2
      L8_2 = A1_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2
      L8_2(L9_2, L10_2, L11_2)
      L5_2 = 126
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L6_2 = L8_2[L5_2]
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L6_2
      L10_2 = A1_2
      L11_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L9_2 = override_method
        L10_2 = L8_2.on_removed
        L11_2 = L2_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_removed = L9_2
      end
      L10_2 = A1_2
      L9_2 = A1_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
      L5_2 = 135
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L6_2 = L9_2[L5_2]
      L10_2 = A1_2
      L9_2 = A1_2.add_buff
      L11_2 = L6_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = A1_2.need_die
      if not L9_2 then
        L5_2 = 5015
        L9_2 = Defs
        L9_2 = L9_2.buffs
        L9_2 = L9_2.by_id
        L9_2 = L9_2[158]
        L9_2 = L9_2.time
        L10_2 = A1_2.hp
        L11_2 = common
        L11_2 = L11_2.wraptable
        L12_2 = Defs
        L12_2 = L12_2.buffs
        L12_2 = L12_2.by_id
        L12_2 = L12_2[L5_2]
        L13_2 = {}
        L13_2.time = L9_2
        L13_2.shield_value = L10_2
        L13_2.not_need_mod = true
        L11_2 = L11_2(L12_2, L13_2)
        L6_2 = L11_2
        L11_2 = Buff
        L11_2 = L11_2.create
        L12_2 = L6_2
        L13_2 = A1_2
        L14_2 = A1_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L11_2 then
          L12_2 = override_method
          L13_2 = L11_2.on_damaged
          L14_2 = L3_1
          L12_2 = L12_2(L13_2, L14_2)
          L11_2.on_damaged = L12_2
          L12_2 = override_method
          L13_2 = L11_2.on_count_damaged
          L14_2 = L4_1
          L12_2 = L12_2(L13_2, L14_2)
          L11_2.on_count_damaged = L12_2
        end
        L13_2 = A1_2
        L12_2 = A1_2.add_buff
        L14_2 = L11_2
        L15_2 = A1_2
        L12_2(L13_2, L14_2, L15_2)
      end
      L9_2 = Constants
      L9_2 = L9_2.unit_state
      L9_2 = L9_2.birth
      A1_2.state = L9_2
      L9_2 = A1_2.skills
      L9_2 = L9_2.Supernova_pasv
      if L9_2 then
        L11_2 = A1_2
        L10_2 = A1_2.cast_skill
        L12_2 = L9_2
        L13_2 = L9_2.target
        L10_2(L11_2, L12_2, L13_2)
      end
  end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2
  L9_2 = A2_2
  L8_2 = A2_2.take_damage
  L10_2 = {}
  L10_2.amount = A3_2
  L10_2.damage_type = A4_2
  L10_2.field = A5_2
  L10_2.source = A6_2
  L10_2.coefficient = 0.25
  L10_2.crit_mod = A7_2
  L8_2 = L8_2(L9_2, L10_2)
  return L8_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.Supernova_atk
  L3_2 = L2_2.def
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L6_2.tile_art = "animation_Supernova_bullet"
  L6_2.aoe_origin = ""
  L6_2.aoe_form = ""
  L6_2.aoe_radius = 0
  L6_2.point_effect = nil
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.phisical
  L6_2.damage_type = L7_2
  L6_2.plus_attr = "PHYSICAL_DAMAGE"
  L6_2.plus_mul = 1
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.def = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.set_aoe_shape_function
  L4_2(L5_2)
  L4_2 = A1_2.unit
  L4_2.atk4_buff = false
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = L3_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.Supernova_atk
  L5_2 = L4_2.def
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2
  L8_2 = {}
  L8_2.tile_art = "animation_Supernova_bullet"
  L8_2.aoe_origin = "target"
  L8_2.aoe_form = "circle"
  L8_2.aoe_radius = 100
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.Supernova_explosion
  L8_2.point_effect = L9_2
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.magic
  L8_2.damage_type = L9_2
  L8_2.plus_attr = "MAGIC_STRENGTH"
  L8_2.plus_mul = 0.6
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.def = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.set_aoe_shape_function
  L6_2(L7_2)
  L6_2 = L4_2.unit
  L6_2.atk4_buff = true
  return L3_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 0.3
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.MAGIC_STRENGTH
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs_gs
  L4_2 = L4_2.MAGIC_STRENGTH
  L3_2 = L3_2 * L4_2
  L4_2 = A1_2.buff_def
  L4_2 = L4_2.time
  L3_2 = L3_2 * L4_2
  L3_2 = L3_2 * L2_2
  L4_2 = A1_2.def
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2
  L7_2 = {}
  L7_2.aoe_origin = "target"
  L7_2.aoe_form = "circle"
  L7_2.aoe_radius = 100
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.def = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.calc_aoe_multiplier
  L5_2 = L5_2(L6_2)
  L7_2 = A1_2
  L6_2 = A1_2.calc_skill_portion
  L6_2 = L6_2(L7_2)
  A1_2.def = L4_2
  L7_2 = L3_2 * L5_2
  L3_2 = L7_2 * L6_2
  return L3_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.Supernova_atk5
  if L3_2 then
    L4_2 = true
    L5_2 = ipairs
    L6_2 = A2_2.buff_list
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.def
      L10_2 = L10_2.id
      if L10_2 == 255 then
        L4_2 = false
        break
      end
    end
    if L4_2 then
      L6_2 = L3_2
      L5_2 = L3_2.take_effect_on
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = A1_2.def
  L4_2 = A1_2.attack_counter
  L5_2 = 0
  if L4_2 == 1 then
    L6_2 = 128
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = L2_2
    L11_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L2_2.attribs
    L9_2 = L9_2.HP
    L9_2 = -L9_2
    L5_2 = L9_2 * 0.15
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = L8_2.def
    L11_2 = {}
    L11_2.HEALTH_SUPPLY = L5_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.def = L9_2
    L10_2 = L2_2
    L9_2 = L2_2.add_buff
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L6_2 = L2_2.attribs
  L6_2 = L6_2.HP
  L5_2 = L6_2 * 0.15
  L6_2 = L2_2.hp
  if L6_2 == 1 then
    L6_2 = nil
    L7_2 = ipairs
    L8_2 = L2_2.buff_list
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.def
      L12_2 = L12_2.id
      if L12_2 == 31 then
        L6_2 = L11_2
        break
      end
    end
    if L6_2 then
      L7_2 = L5_2 * 0.8
      L8_2 = L6_2.shield
      if L7_2 < L8_2 then
        L8_2 = L6_2.shield
        L8_2 = L8_2 - L7_2
        L6_2.shield = L8_2
        return
      else
        L7_2 = L6_2.shield
        L6_2.shield = 0
        L9_2 = L2_2
        L8_2 = L2_2.remove_buff
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
        L9_2 = L2_2
        L8_2 = L2_2.do_die
        L8_2(L9_2)
      end
    end
    L8_2 = L2_2
    L7_2 = L2_2.do_die
    L7_2(L8_2)
  end
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.skills
  L2_2 = L2_2.Supernova_atk5
  if L2_2 then
    L3_2 = L1_2.battle
    if L3_2 then
      L3_2 = 255
      L4_2 = L1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L7_2 = A0_2
      L6_2 = A0_2.affected_camp
      L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2)
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L8_2 = ipairs
        L9_2 = L7_2.buff_list
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L13_2 = L12_2.def
          L13_2 = L13_2.id
          if L13_2 == L3_2 then
            L14_2 = L7_2
            L13_2 = L7_2.remove_buff_by_id
            L15_2 = L3_2
            L13_2(L14_2, L15_2)
          end
        end
      end
    end
  end
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L12_1
  L4_2 = A1_2
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 128
  L3_2(L4_2, L5_2)
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L12_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0.2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 * L2_2
  return L4_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = 125
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2.atk4_buff
  if L4_2 then
    L4_2 = false
    L5_2 = "atk4_buff"
    return L4_2, L5_2
  end
  L4_2 = true
  return L4_2
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.buff_def
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L4_2 / 100
  L5_2 = A2_2.attribs
  L5_2 = L5_2.MAGIC_RESISTANCE
  L5_2 = -1 * L5_2
  L5_2 = L5_2 * L4_2
  L5_2 = L5_2 - 0.1
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L3_2
  L8_2 = {}
  L8_2.MAGIC_RESISTANCE = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L6_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L3_2
  return L6_2
end

L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.Supernova_atk4
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L22_1 = L22_1.Supernova_explosion
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.create_buff
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_buff = L20_1
  L20_1 = override_method
  L21_1 = L19_1.calc_gs
  L22_1 = L9_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.calc_gs = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.Supernova_pasv
if L20_1 then
  L21_1 = hero
  L22_1 = override_method
  L23_1 = hero
  L23_1 = L23_1.do_die
  L24_1 = L5_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.do_die = L22_1
  L21_1 = override_method
  L22_1 = L20_1.calc_gs
  L23_1 = L1_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_gs = L21_1
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.Druid_shield
  L21_1(L22_1, L23_1)
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.Supernova_ult
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.on_attack_frame
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.on_attack_frame = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_on
  L24_1 = L10_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_on = L22_1
  L22_1 = override_method
  L23_1 = L21_1.get_damage
  L24_1 = L6_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.get_damage = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.interrupt
  L24_1 = L14_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.interrupt = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_gs
  L24_1 = L15_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_gs = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.Supernova_atk3
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.on_attack_frame
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.on_attack_frame = L23_1
  L23_1 = override_method
  L24_1 = L22_1.can_cast_with_target
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.can_cast_with_target = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.Supernova_atk5
if L21_1 and L23_1 then
  L24_1 = override_method
  L25_1 = L23_1.create_buff
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.create_buff = L24_1
end
