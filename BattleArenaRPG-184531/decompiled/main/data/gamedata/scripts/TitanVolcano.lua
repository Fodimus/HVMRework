local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 1020

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.dmg_skill
  if L2_2 then
    L2_2 = common
    L2_2 = L2_2.copy
    L3_2 = A1_2.position
    L2_2 = L2_2(L3_2)
    L3_2 = A1_2.dmg_skill
    L4_2 = L3_2
    L3_2 = L3_2.take_effect_at
    L5_2 = L2_2
    L6_2 = A1_2.unit
    L3_2(L4_2, L5_2, L6_2)
    A1_2.dmg_skill = nil
  end
  L2_2 = A1_2.buff_skill
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.foreach_alive_unit
    L4_2 = A1_2.affect_camp
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    for L5_2 in L2_2, L3_2, L4_2 do
      L6_2 = L5_2.buff_effects
      L6_2 = L6_2.untargetable
      if L6_2 then
      else
        L6_2 = Engine
        L6_2 = L6_2.calc_distance_sq
        L7_2 = L5_2.position
        L8_2 = A1_2.position
        L6_2 = L6_2(L7_2, L8_2)
        L6_2 = L6_2 ^ 0.5
        L7_2 = A1_2.aoe
        if L6_2 < L7_2 then
          L7_2 = A1_2.affected_unit
          L7_2 = L7_2[L5_2]
          if not L7_2 then
            L8_2 = A1_2
            L7_2 = A1_2.take_effect_on
            L9_2 = L5_2
            L7_2 = L7_2(L8_2, L9_2)
            if L7_2 then
              L7_2 = A1_2.buff_skill
              L8_2 = L7_2
              L7_2 = L7_2.create_buff
              L9_2 = L5_2
              L7_2 = L7_2(L8_2, L9_2)
              L9_2 = L5_2
              L8_2 = L5_2.add_buff
              L10_2 = L7_2
              L11_2 = A1_2.unit
              L8_2(L9_2, L10_2, L11_2)
              L8_2 = A1_2.affected_unit
              L8_2[L5_2] = L7_2
            end
          end
        else
          L7_2 = A1_2.affected_unit
          L7_2 = L7_2[L5_2]
          if L7_2 then
            L8_2 = L5_2
            L7_2 = L5_2.remove_buff
            L9_2 = A1_2.affected_unit
            L9_2 = L9_2[L5_2]
            L7_2(L8_2, L9_2)
            L7_2 = A1_2.affected_unit
            L7_2[L5_2] = nil
          end
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2 = L2_2(L3_2)
      if L2_2 then
        return
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.target
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.select_target
    L2_2 = L2_2(L3_2)
  end
  A1_2._tile_target = L2_2
  L2_2 = A1_2._tile_target
  if L2_2 then
    L2_2 = A1_2.unit
    L3_2 = {}
    L4_2 = A1_2.def
    L4_2 = L4_2.aoe_radius
    L3_2.aoe = L4_2
    L3_2.dmg_skill = A1_2
    L4_2 = A1_2._tile_target
    L3_2.choosen_target = L4_2
    L4_2 = L2_2.support_skills
    L4_2 = L4_2.TitanVolcano_ult_support
    L5_2 = 0.5
    L6_2 = 0.3
    if L4_2 then
      L7_2 = L4_2.buff_def
      L8_2 = L7_2.time
      L5_2 = L5_2 + L8_2
      L6_2 = 0.3
      L3_2.buff_skill = L4_2
    end
    L7_2 = {}
    L8_2 = L2_2.opp_camp
    L7_2.affected_camp = L8_2
    L8_2 = common
    L8_2 = L8_2.copy
    L9_2 = A1_2._tile_target
    L9_2 = L9_2.position
    L8_2 = L8_2(L9_2)
    L7_2.position = L8_2
    L7_2.effect = "TitanVolcano#animation_TitanVolcano_ult"
    L7_2.interval = L6_2
    L7_2.time = L5_2
    L7_2.z = -1
    L8_2 = L0_1.create
    L9_2 = L2_2
    L10_2 = L7_2
    L11_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = override_method
    L10_2 = L8_2.terminate
    L11_2 = L3_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.terminate = L9_2
    L9_2 = {}
    L8_2.affected_unit = L9_2
    L9_2 = override_method
    L10_2 = L8_2.take_effect_at
    L11_2 = L2_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.take_effect_at = L9_2
    L9_2 = L2_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.add_area
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L1_1
  L4_2 = L4_2[L5_2]
  L5_2 = {}
  L5_2.shield_value = L2_2
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = A1_2.unit
  L7_2 = A1_2.unit
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.add_buff
  L7_2 = L4_2
  L8_2 = A1_2.unit
  L5_2(L6_2, L7_2, L8_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L7_2 = L6_2.support_skills
      L7_2 = L7_2.TitanVolcano_atk_support
      L8_2 = L7_2.def
      L9_2 = L6_2.battle
      L9_2 = L9_2.rand
      L10_2 = L9_2
      L9_2 = L9_2.rand
      L9_2 = L9_2(L10_2)
      L9_2 = L9_2 * 100
      L10_2 = L8_2.script_args
      L10_2 = L10_2[1]
      if L9_2 <= L10_2 then
        L10_2 = L8_2.knock_up
        L11_2 = L8_2.knock_back
        L12_2 = Engine
        L12_2 = L12_2.vec_normalize
        L13_2 = Engine
        L13_2 = L13_2.vec_comp_mult
        L14_2 = {}
        L15_2 = 1
        L16_2 = 0
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L15_2 = Engine
        L15_2 = L15_2.vec_sub
        L16_2 = A2_2.position
        L17_2 = L6_2.position
        L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2)
        L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
        L13_2 = A2_2.position
        L13_2 = L13_2[1]
        L14_2 = L6_2.position
        L14_2 = L14_2[1]
        if L13_2 == L14_2 then
          L13_2 = Engine
          L13_2 = L13_2.vec_normalize
          L14_2 = {}
          L15_2 = L6_2.direction
          L16_2 = 0
          L14_2[1] = L15_2
          L14_2[2] = L16_2
          L13_2 = L13_2(L14_2)
          L12_2 = L13_2
        end
        L14_2 = A2_2
        L13_2 = A2_2.knock_up
        L15_2 = L10_2
        L16_2 = Engine
        L16_2 = L16_2.vec_mult
        L17_2 = L12_2
        L18_2 = L11_2
        L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
        L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanVolcano_ult
  L3_2 = A1_2.support_skills
  L3_2 = L3_2.TitanVolcano_ult_support
  if L2_2 and L3_2 then
    L4_2 = L2_2.origin_aoe_radius
    if not L4_2 then
      L4_2 = L2_2.def
      L4_2 = L4_2.aoe_radius
      L2_2.origin_aoe_radius = L4_2
    end
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = assert
    L6_2 = L2_2.def
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = L2_2.origin_aoe_radius
    L8_2 = L3_2.def
    L8_2 = L8_2.aoe_radius
    L7_2 = L7_2 + L8_2
    L6_2.aoe_radius = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
  end
  L4_2 = A1_2.skills
  L4_2 = L4_2.TitanVolcano_atk
  L5_2 = A1_2.support_skills
  L5_2 = L5_2.TitanVolcano_atk_support
  if L4_2 and L5_2 then
    L6_2 = L5_2.buff_def
    L4_2.buff_def = L6_2
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L2_2.is_stasis_state = nil
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.do_idle
    L3_2(L4_2)
    L3_2 = L2_2.skills
    L3_2 = L3_2.TitanVolcano_pasv1
    L3_2 = L3_2.def
    L4_2 = A1_2.shield
    L5_2 = L3_2.script_args
    L5_2 = L5_2[1]
    L4_2 = L4_2 / L5_2
    L5_2 = L2_2.attribs
    L5_2 = L5_2.HP
    L5_2 = L5_2 * L4_2
    if L5_2 < 1 then
      L5_2 = 1
    end
    L7_2 = L2_2
    L6_2 = L2_2.set_hp
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = L2_2
    L6_2 = L2_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.heal_plus
    L8_2.def = L9_2
    L8_2.external = true
    L6_2(L7_2, L8_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.is_stasis_state = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.atk2_end_duration
  if L4_2 then
    L4_2 = A1_2.timer
    if L4_2 then
      L4_2 = A1_2.timer
      if 0 < L4_2 then
        L4_2 = A1_2.timer
        L5_2 = L3_2.atk2_end_duration
        if L4_2 <= L5_2 then
          L3_2.atk2_end_duration = nil
          L5_2 = L3_2
          L4_2 = L3_2.set_action
          L6_2 = "atk2_end"
          L7_2 = false
          L8_2 = true
          L4_2(L5_2, L6_2, L7_2, L8_2)
        end
      end
    end
  end
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L13_1(A0_2, A1_2, A2_2)
  return A2_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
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
    L7_2.die = true
    L7_2 = A1_2.unit
    L8_2 = L7_2
    L7_2 = L7_2.remove_buff
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    L7_2 = A2_2 - L6_2
    return L7_2
  end
  L7_2 = L6_2 / 10000
  return L7_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.current_skill
  if L2_2 then
    L2_2 = A0_2.current_skill
    L3_2 = L2_2
    L2_2 = L2_2.interrupt
    L2_2(L3_2)
  end
  A1_2.revival_applayed = true
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L5_2 = A0_2
  L4_2 = A0_2.remove_all_buffs
  L4_2(L5_2)
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  A0_2.walk_velocity = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_velocity
  L4_2(L5_2)
  A0_2.hp = L2_2
  A0_2.mp = 0
  L5_2 = A0_2
  L4_2 = A0_2.change_state
  L6_2 = Constants
  L6_2 = L6_2.unit_state
  L6_2 = L6_2.birth
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_action
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_action
  L6_2 = "atk2_start"
  L7_2 = false
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[9]
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[5015]
  L7_2 = {}
  L8_2 = L4_2.control_effects
  L7_2.control_effects = L8_2
  L7_2.time = L3_2
  L7_2.shield_value = L2_2
  L7_2.not_need_mod = true
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = A0_2
  L9_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.on_added
  L9_2 = L10_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_added = L7_2
  L7_2 = override_method
  L8_2 = L6_2.is_conflict_with_unctontrolable
  L9_2 = L12_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.is_conflict_with_unctontrolable = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L9_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_damaged
  L9_2 = L13_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_damaged = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_count_damaged
  L9_2 = L14_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_count_damaged = L7_2
  L7_2 = override_method
  L8_2 = L6_2.update
  L9_2 = L11_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.update = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.add_buff
  L9_2 = L6_2
  L10_2 = A0_2
  L7_2(L8_2, L9_2, L10_2)
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L5_2 = A1_2.skills
  L5_2 = L5_2.TitanVolcano_pasv1
  if L5_2 then
    L6_2 = L5_2.revival_applayed
    if not L6_2 then
      L6_2 = A1_2.is_stasis_state
      if not L6_2 then
        L6_2 = A1_2.die
        if not L6_2 then
          L6_2 = L15_1
          L7_2 = A1_2
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
          L7_2 = A1_2
          L6_2 = A1_2.show_skill
          L8_2 = L5_2.def
          L8_2 = L8_2.id
          L6_2(L7_2, L8_2)
          return
        end
      end
    end
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 ~= L3_2 then
    L2_2 = A1_2.is_stasis_state
    if not L2_2 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.is_stasis_state
  if L2_2 then
    L2_2 = A1_2.action_name
    if L2_2 == "atk2_start" then
      L3_2 = A1_2
      L2_2 = A1_2.is_alive
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = A1_2
        L2_2 = A1_2.set_action
        L4_2 = "atk2_loop"
        L5_2 = true
        L6_2 = true
        L2_2(L3_2, L4_2, L5_2, L6_2)
        L2_2 = Defs
        L3_2 = L2_2
        L2_2 = L2_2.get_animations_info
        L4_2 = A1_2.def
        L4_2 = L4_2.skelet
        L2_2 = L2_2(L3_2, L4_2)
        L2_2 = L2_2.anim
        L2_2 = L2_2.atk2_end
        L2_2 = L2_2.duration
        A1_2.atk2_end_duration = L2_2
        return
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0.001
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.HP
  L4_2 = L4_2 * L2_2
  L4_2 = L4_2 * L3_2
  return L4_2
end

L20_1 = titan
L21_1 = override_method
L22_1 = titan
L22_1 = L22_1.reset
L23_1 = L8_1
L21_1 = L21_1(L22_1, L23_1)
L20_1.reset = L21_1
L20_1 = titan
L20_1 = L20_1.skills
L20_1 = L20_1.TitanVolcano_ult
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L6_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L4_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.do_attack
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_attack = L21_1
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.TitanVolcano_ult
  L21_1(L22_1, L23_1)
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.Shield_physic
  L21_1(L22_1, L23_1)
end
L21_1 = titan
L21_1 = L21_1.skills
L21_1 = L21_1.TitanVolcano_atk
L22_1 = titan
L22_1 = L22_1.support_skills
L22_1 = L22_1.TitanVolcano_atk_support
if L21_1 and L22_1 then
  L23_1 = override_method
  L24_1 = L21_1.take_effect_on
  L25_1 = L7_1
  L23_1 = L23_1(L24_1, L25_1)
  L21_1.take_effect_on = L23_1
end
L23_1 = titan
L23_1 = L23_1.skills
L23_1 = L23_1.TitanVolcano_pasv1
if L23_1 then
  L24_1 = titan
  L25_1 = override_method
  L26_1 = titan
  L26_1 = L26_1.do_die
  L27_1 = L16_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.do_die = L25_1
  L24_1 = titan
  L25_1 = override_method
  L26_1 = titan
  L26_1 = L26_1.hurt
  L27_1 = L17_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.hurt = L25_1
  L24_1 = titan
  L25_1 = override_method
  L26_1 = titan
  L26_1 = L26_1.on_action_finished
  L27_1 = L18_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.on_action_finished = L25_1
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L26_1 = L26_1.heal_plus
  L24_1(L25_1, L26_1)
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L26_1 = L26_1.Druid_shield
  L24_1(L25_1, L26_1)
  L24_1 = override_method
  L25_1 = L23_1.calc_gs
  L26_1 = L19_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.calc_gs = L24_1
end
