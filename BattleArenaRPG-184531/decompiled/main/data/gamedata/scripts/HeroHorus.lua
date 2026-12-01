local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = A0_2.self_camp
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2.remove_buff_by_id
    L7_2 = 10031
    L5_2(L6_2, L7_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.current_skill
  if L2_2 then
    L2_2 = A0_2.current_skill
    L3_2 = L2_2
    L2_2 = L2_2.interrupt
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.walk_velocity = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_hp
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L5_2 = A0_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2 = L4_2 * L5_2
  L2_2(L3_2, L4_2)
  A0_2.mp = 0
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_revival_defend_buff
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_summon
  L4_2 = "Idle"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_info_popup
  L4_2 = {}
  L4_2.field = "cure"
  L4_2.key = "battle.popup.resurrection"
  L2_2(L3_2, L4_2)
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = hero
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroHorus_ult
  L5_2 = A1_2.undead
  L5_2 = L5_2[1]
  if L5_2 then
    L5_2 = L1_1
    L6_2 = A1_2
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    return
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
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
      L5_2(L6_2, L7_2)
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
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroHorus_atk5
  if L5_2 then
    L6_2 = A1_2.custom_data
    if not L6_2 then
      A1_2.custom_data = 1
      L6_2 = L1_1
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
  L6_2 = L0_1
  L7_2 = A1_2
  L6_2(L7_2)
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.undead
  if L3_2 then
    L3_2 = L2_2.undead
    L3_2[1] = false
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invulnerable
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invulnerable = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invincible
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invincible = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L4_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.target
  if not L2_2 then
    return
  end
  L3_2 = 10031
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = A1_2.buff_def
  A1_2.buff_def = L4_2
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L9_2 = A1_2
  L8_2 = A1_2.create_buff
  L10_2 = L2_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L6_2(L7_2, L8_2, L9_2, L10_2)
  A1_2.buff_def = L5_2
  L6_2 = L2_2.undead
  if not L6_2 then
    L6_2 = {}
    L2_2.undead = L6_2
  end
  L6_2 = L2_2.undead
  L6_2[1] = true
  L6_2 = L2_2.undead
  L6_2 = L6_2[2]
  if not L6_2 then
    L6_2 = L2_2.undead
    L6_2[2] = 1
    L6_2 = override_method
    L7_2 = L2_2.do_die
    L8_2 = L2_1
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.do_die = L6_2
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L6_2(L7_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.config
    L4_2 = L4_2.is_summoned
    if L4_2 then
      L3_2 = nil
    end
  end
  A1_2.target = L3_2
  L4_2 = A1_2.target
  return L4_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = #L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L8_2 = L8_2.config
    L8_2 = L8_2.is_summoned
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.remove
      L9_2 = L3_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L3_2
end

function L10_1()
  local L0_2, L1_2, L2_2
  L0_2 = 8
  L1_2 = hero
  L1_2 = L1_2.skills
  L1_2 = L1_2.HeroHorus_ult
  L2_2 = L1_2.def
  L2_2 = L2_2.base_value
  L2_2 = L2_2 * L0_2
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.update
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroHorus_ult
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = 10030
  L13_1(L14_1, L15_1)
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = 10031
  L13_1(L14_1, L15_1)
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.do_die
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_die = L14_1
  L13_1 = override_method
  L14_1 = L12_1.on_attack_frame
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.on_attack_frame = L13_1
  L13_1 = override_method
  L14_1 = L12_1.create_buff
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_buff = L13_1
  L13_1 = override_method
  L14_1 = L12_1.gs_by_damage_type
  L15_1 = L10_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.gs_by_damage_type = L13_1
  L13_1 = override_method
  L14_1 = L12_1.select_target
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.select_target = L13_1
  L13_1 = override_method
  L14_1 = L12_1.select_manual_target
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.select_manual_target = L13_1
end
