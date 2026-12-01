local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroTreant_atk2
  L3_2 = L3_2.def
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.set_hp
    L6_2 = L3_2.script_args
    L6_2 = L6_2[1]
    if not L6_2 then
      L6_2 = 100
    end
    L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L4_2 = L2_2.change_state
    L6_2 = Constants
    L6_2 = L6_2.unit_state
    L6_2 = L6_2.idle
    L4_2(L5_2, L6_2)
  end
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[HeroTreant] try revival "
  L7_2 = L2_2
  L6_2 = L2_2.is_alive
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2.hp
  L4_2(L5_2, L6_2, L7_2)
  L2_2.is_stasis_state = false
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L1_1(A0_2, A1_2, A2_2)
  return A2_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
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
    L7_2 = A1_2.unit
    L7_2.die = true
    L7_2 = A1_2.unit
    L7_2.is_stasis_state = false
    L7_2 = A2_2 - L6_2
    return L7_2
  end
  return L6_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.dying
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.count
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 + 1
  A0_2.count = L1_2
  A0_2.is_stasis_state = true
  L1_2 = A0_2.skills
  L1_2 = L1_2.HeroTreant_atk2
  L1_2 = L1_2.def
  L1_2 = L1_2.script_args
  L1_2 = L1_2[2]
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.walk_velocity = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_velocity
  L2_2(L3_2)
  A0_2.hp = L1_2
  A0_2.mp = 0
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_action
  L4_2 = "atk2"
  L5_2 = false
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = 348
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = A0_2
  L7_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = override_method
    L6_2 = L4_2.on_removed
    L7_2 = L0_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.on_removed = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.add_buff
    L7_2 = L4_2
    L8_2 = A0_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L2_2 = 5015
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L2_2]
  L7_2 = {}
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L8_2 = L8_2[348]
  L8_2 = L8_2.time
  L7_2.time = L8_2
  L8_2 = A0_2.hp
  L7_2.shield_value = L8_2
  L7_2.not_need_mod = true
  L5_2 = L5_2(L6_2, L7_2)
  L3_2 = L5_2
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L3_2
  L7_2 = A0_2
  L8_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L6_2 = override_method
    L7_2 = L5_2.on_damaged
    L8_2 = L1_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_damaged = L6_2
    L6_2 = override_method
    L7_2 = L5_2.on_count_damaged
    L8_2 = L2_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_count_damaged = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.add_buff
    L8_2 = L5_2
    L9_2 = A0_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L4_1(A0_2, A1_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L5_2 = L5_2.HeroTreant_atk2
  if L5_2 then
    L6_2 = A1_2.is_stasis_state
    if not L6_2 then
      L6_2 = A1_2.die
      if not L6_2 then
        L6_2 = A1_2.count
        if L6_2 then
          L6_2 = A1_2.count
          if not (L6_2 < 3) then
            goto lbl_54
          end
        end
        L6_2 = log
        L6_2 = L6_2.info
        L7_2 = "[HeroTreant] wait revival num "
        L8_2 = A1_2.count
        L6_2(L7_2, L8_2)
        L6_2 = L3_1
        L7_2 = A1_2
        L6_2(L7_2)
        L7_2 = A1_2
        L6_2 = A1_2.show_skill
        L8_2 = L5_2.def
        L8_2 = L8_2.id
        L6_2(L7_2, L8_2)
        return
      end
    end
  end
  ::lbl_54::
  L6_2 = A1_2.summon_flower
  if L6_2 then
    L6_2 = A1_2.summon_flower
    L7_2 = L6_2
    L6_2 = L6_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.summon_flower
      L8_2 = L6_2
      L7_2 = L6_2.do_die
      L7_2(L8_2)
    end
  end
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroTreant_atk4
  if L6_2 then
    L7_2 = A1_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.foreach_alive_unit
    L9_2 = A1_2.self_camp
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    for L10_2 in L7_2, L8_2, L9_2 do
      if L10_2 ~= A1_2 then
        L12_2 = L6_2
        L11_2 = L6_2.take_effect_on
        L13_2 = L10_2
        L14_2 = A1_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = ipairs
  L4_2 = A1_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == 294 then
      A1_2.immoblilize = true
    else
      A1_2.immoblilize = false
    end
  end
  L3_2 = A1_2.immoblilize
  if not L3_2 then
    L3_2 = 294
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A1_2
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = override_method
    L7_2 = L5_2.is_conflict_invulnerable
    L8_2 = L7_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.is_conflict_invulnerable = L6_2
    L6_2 = override_method
    L7_2 = L5_2.is_conflict_invincible
    L8_2 = L7_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.is_conflict_invincible = L6_2
    L7_2 = A1_2
    L6_2 = A1_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.def
  L3_2 = L2_2.plus_mul
  L4_2 = A1_2.unit
  L4_2 = L4_2.skill_level
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = A1_2.group_def
  L5_2 = L5_2.growths
  L5_2 = L5_2[1]
  L5_2 = L5_2.value
  L6_2 = A1_2.unit
  L6_2 = L6_2.attribs
  L7_2 = L2_2.plus_attr
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L4_2 - 1
  L7_2 = L5_2 * L7_2
  L7_2 = L6_2 + L7_2
  L8_2 = L3_2 * L7_2
  L9_2 = L2_2.base_value
  L8_2 = L8_2 + L9_2
  L9_2 = L8_2
  L10_2 = 1
  return L9_2, L10_2
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 176
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = L1_2.proto
  L3_2 = L3_2.selected_at
  L2_2.selected_at = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L3_2.estimate_skill = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L3_2.stable_place = true
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.skills
  L5_2 = L5_2.MonsFlower_HeroTreant_atk
  L5_2 = L5_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if not L5_2 then
    L5_2 = 5
  end
  L4_2.mDuration = L5_2
  L5_2 = L1_2.skills
  L5_2 = L5_2.HeroTreant_ult
  L5_2 = L5_2.level
  L4_2.skill_level = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L8_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = L4_2.skills
  L5_2 = L5_2.MonsFlower_HeroTreant_atk
  if L5_2 then
    L6_2 = override_method
    L7_2 = L5_2.power
    L8_2 = L9_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.power = L6_2
  end
  return L4_2
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = A0_2[1]
  L2_2 = L2_2.hp
  L3_2 = A0_2[1]
  L3_2 = L3_2.attribs
  L3_2 = L3_2.HP
  L2_2 = L2_2 / L3_2
  L3_2 = 2
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L7_2 = L7_2.hp
    L8_2 = A0_2[L6_2]
    L8_2 = L8_2.attribs
    L8_2 = L8_2.HP
    L7_2 = L7_2 / L8_2
    if L2_2 > L7_2 then
      L2_2 = L7_2
      L1_2 = L6_2
    end
  end
  return L1_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.casting
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.current_skill
    if A1_2 == L3_2 then
      L3_2 = A1_2.manual_target
      if not L3_2 then
        L3_2 = A1_2.target
      end
      return L3_2
  end
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    return L3_2
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.summon_flower
  if L4_2 then
    L4_2 = L3_2.summon_flower
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L3_2.summon_flower
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = L10_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L3_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = L3_2.self_camp
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.config
    L10_2 = L10_2.is_summoned
    if not L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L5_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L6_2 = A1_2.manual_target
  if not L6_2 then
    L7_2 = L5_2[1]
    if L7_2 then
      L7_2 = L11_1
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L6_2 = L5_2[L7_2]
    else
      L6_2 = L3_2
    end
  end
  L8_2 = L4_2
  L7_2 = L4_2.get_position_near_target
  L9_2 = L6_2.position
  L10_2 = L6_2.direction
  L11_2 = -60
  L12_2 = 0
  L13_2 = 0
  L14_2 = -40
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L6_2.direction
  L4_2.direction = L9_2
  L4_2.target = L6_2
  L9_2 = L3_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L4_2
  L12_2 = L7_2
  L13_2 = L3_2
  L14_2 = "Birth"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2.summon_flower = L4_2
  L9_2 = L3_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.foreach_alive_unit
  L12_2 = A1_2
  L11_2 = A1_2.affected_camp
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L11_2(L12_2)
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  for L12_2 in L9_2, L10_2, L11_2 do
    L13_2 = Engine
    L13_2 = L13_2.vec_sub
    L14_2 = L12_2.position
    L15_2 = L4_2.position
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = A1_2.test_point_in_shape
    L15_2 = L13_2
    L14_2 = L14_2(L15_2)
    if L14_2 then
      L15_2 = A1_2
      L14_2 = A1_2.take_effect_on
      L16_2 = L12_2
      L17_2 = L3_2
      L14_2(L15_2, L16_2, L17_2)
    end
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.get_affected_camp
  L5_2 = A1_2.unit
  L5_2 = L5_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.attribs
    L2_3 = L2_3.MAGIC_STRENGTH
    L3_3 = A1_3.attribs
    L3_3 = L3_3.MAGIC_STRENGTH
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = #L3_2
  if L4_2 > L5_2 then
    L4_2 = #L3_2
  end
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A1_2
    L9_2 = A1_2.take_effect_on
    L11_2 = L3_2[L8_2]
    L12_2 = A1_2.unit
    L9_2(L10_2, L11_2, L12_2)
  end
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.do_die
L18_1 = L5_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.do_die = L16_1
L15_1 = hero
L16_1 = L15_1
L15_1 = L15_1.register_additional_unit
L17_1 = 176
L18_1 = {}
L19_1 = "Death"
L20_1 = "Damaged"
L21_1 = "Birth"
L22_1 = "atk"
L18_1[1] = L19_1
L18_1[2] = L20_1
L18_1[3] = L21_1
L18_1[4] = L22_1
L15_1(L16_1, L17_1, L18_1)
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroTreant_ult
L16_1 = override_method
L17_1 = L15_1.take_effect_at
L18_1 = L13_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.take_effect_at = L16_1
L16_1 = override_method
L17_1 = L15_1.select_target
L18_1 = L12_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.select_target = L16_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroTreant_atk2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = 5015
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.do_attack
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_attack = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroTreant_atk3
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L14_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
end
