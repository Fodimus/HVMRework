local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1
L0_1 = 365
L1_1 = 59
L2_1 = 5019
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 == L3_2 then
    L2_2 = A1_2.rebirth_timer
    if L2_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.rebirth_timer = 1.83
  L2_2 = A0_2
  L1_2 = A0_2.remove_all_buffs
  L1_2(L2_2)
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L1_2 = A0_2.skills
  L1_2 = L1_2.HeroBug_atk5
  L3_2 = A0_2
  L2_2 = A0_2.set_hp
  L4_2 = L1_2.def
  L4_2 = L4_2.base_value
  L5_2 = A0_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2 = L4_2 * L5_2
  L2_2(L3_2, L4_2)
  A0_2.mp = 0
  L2_2 = common
  L2_2 = L2_2.wraptable
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L4_2 = L1_1
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L4_2.time = 2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = A0_2
  L6_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_with_unctontrolable
  L6_2 = L4_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_with_unctontrolable = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.add_buff
  L6_2 = L3_2
  L7_2 = A0_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_action
  L6_2 = "Death"
  L7_2 = false
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L4_2 = A0_2.change_state
  L6_2 = Constants
  L6_2 = L6_2.unit_state
  L6_2 = L6_2.birth
  L4_2(L5_2, L6_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.rebirth_timer
  if L3_2 then
    L3_2 = A1_2.rebirth_timer
    L3_2 = L3_2 - A2_2
    A1_2.rebirth_timer = L3_2
    L3_2 = A1_2.rebirth_timer
    if L3_2 <= 0 then
      A1_2.rebirth_timer = nil
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroBug_atk5
      L5_2 = A1_2
      L4_2 = A1_2.do_summon
      L4_2(L5_2)
      L5_2 = A1_2
      L4_2 = A1_2.remove_buff_by_id
      L6_2 = L1_1
      L4_2(L5_2, L6_2)
      L5_2 = A1_2
      L4_2 = A1_2.show_skill
      L6_2 = L3_2.def
      L6_2 = L6_2.id
      L4_2(L5_2, L6_2)
      L5_2 = A1_2
      L4_2 = A1_2.add_info_popup
      L6_2 = {}
      L6_2.field = "cure"
      L6_2.key = "battle.popup.resurrection"
      L4_2(L5_2, L6_2)
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.reset_unit_manually_casting
  L2_2(L3_2)
  L2_2 = A1_2.attack_counter
  if L2_2 == 0 then
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
  else
    L2_2 = A1_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.remove_buff_by_id
    L4_2 = 3000
    L2_2(L3_2, L4_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L4_2 = L2_1
  L3_2 = L3_2[L4_2]
  L4_2 = L3_1.create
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

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L5_2 = A1_2.unit
    L6_2 = A1_2.target
    A1_2.orig_target = L6_2
    if L6_2 then
      L7_2 = L5_2.direction
      A1_2.init_dir = L7_2
      L8_2 = L5_2
      L7_2 = L5_2.set_position_near_target
      L9_2 = L6_2
      L10_2 = -60
      L11_2 = 1
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  elseif L4_2 == 2 then
    L5_2 = A1_2.orig_target
    A1_2.target = L5_2
    L5_2 = nil
    L6_2 = A1_2.orig_target
    if L6_2 then
      L6_2 = A1_2.target
      L5_2 = L6_2.position
    end
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_battle_borders
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.direction
  if L2_2 == 1 then
    L2_2 = {}
    L3_2 = 60
    L4_2 = A0_2.position
    L4_2 = L4_2[2]
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    if L2_2 then
      goto lbl_19
    end
  end
  L2_2 = {}
  L3_2 = L1_2.maxX
  L3_2 = L3_2 - 60
  L4_2 = A0_2.position
  L4_2 = L4_2[2]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  ::lbl_19::
  A0_2.mobs_position = L2_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.mobs_position
  if not L2_2 then
    L2_2 = L13_1
    L3_2 = A1_2
    L2_2(L3_2)
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = pairs
  L5_2 = A1_2.summon_bugs
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.is_alive
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.do_die
      L9_2(L10_2)
    end
  end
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
  L5_2 = L5_2.HeroBug_atk5
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroBug_ult
  if L5_2 then
    L8_2 = A1_2
    L7_2 = A1_2.is_force_target
    L9_2 = A1_2.position
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = A1_2.current_skill
      if L7_2 then
        L7_2 = A1_2.state
        L8_2 = Constants
        L8_2 = L8_2.unit_state
        L8_2 = L8_2.birth
        if L7_2 ~= L8_2 then
          L7_2 = L5_2.counter
          if not L7_2 then
            L7_2 = 0
          end
          L7_2 = L7_2 + 1
          L5_2.counter = L7_2
          L7_2 = L5_2.def
          L7_2 = L7_2.script_args
          L7_2 = L7_2[1]
          L8_2 = L5_2.counter
          if L7_2 > L8_2 then
            L9_2 = A1_2
            L8_2 = A1_2.change_state
            L10_2 = Constants
            L10_2 = L10_2.unit_state
            L10_2 = L10_2.dying
            L8_2(L9_2, L10_2)
            L8_2 = A1_2.current_skill
            L9_2 = L8_2
            L8_2 = L8_2.interrupt
            L8_2(L9_2)
            L8_2 = L6_1
            L9_2 = A1_2
            L8_2(L9_2)
            L9_2 = A1_2
            L8_2 = A1_2.show_skill
            L10_2 = L5_2.def
            L10_2 = L10_2.id
            L8_2(L9_2, L10_2)
            return
          end
        end
      end
    end
  end
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.level
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = {}
  L3_2.id = 180
  L4_2 = A0_2.level
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.level = L4_2
  L4_2 = L1_2.stars
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.stars = L4_2
  L4_2 = L1_2.rank
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.rank = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.estimate_rank = true
  L4_2.estimate_skill = true
  L5_2 = L1_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = L1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = Unit
  L5_2 = L5_2.create
  L6_2 = L3_2
  L7_2 = L1_2.self_camp
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.level
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.skill_level = L6_2
  return L5_2
end

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.mobs_position
  if not L1_2 then
    L1_2 = Unit
    L2_2 = L1_2
    L1_2 = L1_2.get_position_near_target
    L3_2 = A0_2.position
    L4_2 = A0_2.direction
    L5_2 = -100
    L6_2 = 0
    return L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  end
  L1_2 = A0_2.mobs_position
  return L1_2
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L16_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = common
  L4_2 = L4_2.copy
  L5_2 = L17_1
  L6_2 = A1_2.unit
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.summon_unit
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A1_2.unit
  L10_2 = "Appear"
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A1_2.unit
  L6_2 = L6_2.summon_bugs
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.unit
  L4_2 = 0
  L5_2 = pairs
  L6_2 = L3_2.summon_bugs
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_alive
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L4_2 = L4_2 + 1
    end
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 >= L5_2 then
    L6_2 = false
    L7_2 = "max_bugs_count"
    return L6_2, L7_2
  end
  L6_2 = true
  return L6_2
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = Defs
  L4_2 = L4_2.units
  L4_2 = L4_2.by_id
  L4_2 = L4_2[180]
  L5_2 = L4_2.basic_skill
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = Defs
  L8_2 = L8_2.skill_slots
  L8_2 = L8_2.by_id
  L8_2 = L8_2[180]
  L8_2 = L8_2.groups
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.skill_id
    L13_2 = L5_2.id
    if L12_2 ~= L13_2 then
      L12_2 = L11_2.growths
      L6_2 = L12_2[1]
      L12_2 = L5_2.base_value
      L13_2 = L6_2.value
      L14_2 = L6_2.mul
      L15_2 = A1_2.level
      L16_2 = L15_2 - 1
      L16_2 = L16_2 * L14_2
      L16_2 = L16_2 * L13_2
      L16_2 = L12_2 + L16_2
      L16_2 = L16_2 * L3_2
      L2_2 = L2_2 + L16_2
    else
      L12_2 = L5_2.base_value
      L13_2 = L12_2 * L3_2
      L2_2 = L2_2 + L13_2
    end
  end
  L7_2 = L2_2 * 100
  return L7_2
end

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.count
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 + 1
  A1_2.count = L5_2
  L5_2 = A1_2.count
  if L4_2 >= L5_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L0_1
    L6_2 = L6_2[L7_2]
    L7_2 = {}
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L7_2.PHYSICAL_ARMOR = L8_2
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[3]
    L7_2.MAGIC_RESISTANCE = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A1_2.unit
    L7_2 = L6_2
    L6_2 = L6_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = 3000
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  if L3_2 == L4_2 then
    L3_2 = A0_2
    L4_2 = A1_2
    L3_2(L4_2)
  end
end

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 6.5
  L4_2 = 200
  L5_2 = 10 * L3_2
  L5_2 = L5_2 - 1
  L5_2 = L5_2 * 0.04
  L3_2 = 1 + L5_2
  L5_2 = A1_2.level
  L5_2 = L5_2 * L4_2
  L5_2 = L5_2 * L3_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L25_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = 1
  L3_2 = A1_2.def
  L3_2 = L3_2.base_value
  L3_2 = L3_2 * L2_2
  return L3_2
end

function L26_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A1_2.buff_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    L7_2 = L7_2.id
    if L7_2 == 3000 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 == L3_2 then
    return
  end
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroBug_ult
  L3_2 = A1_2.current_skill
  if L3_2 then
    L3_2 = A1_2.current_skill
    if L3_2 == L2_2 then
      return
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroBug_ult
  L3_2 = A1_2.current_skill
  if L3_2 then
    L3_2 = A1_2.current_skill
    if L3_2 == L2_2 then
      L3_2 = A1_2.current_skill
      L4_2 = L3_2
      L3_2 = L3_2.finish
      L3_2(L4_2)
    end
  end
end

L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroBug_ult
if L29_1 then
  L30_1 = hero
  L31_1 = override_method
  L32_1 = hero
  L32_1 = L32_1.is_force_target
  L33_1 = L26_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.is_force_target = L31_1
  L30_1 = override_method
  L31_1 = L29_1.take_effect_on
  L32_1 = L21_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.take_effect_on = L30_1
  L30_1 = override_method
  L31_1 = L29_1.finish
  L32_1 = L22_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.finish = L30_1
  L30_1 = hero
  L31_1 = override_method
  L32_1 = hero
  L32_1 = L32_1.hurt
  L33_1 = L27_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.hurt = L31_1
  L30_1 = override_method
  L31_1 = L29_1.interrupt
  L32_1 = L23_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.interrupt = L30_1
  L30_1 = override_method
  L31_1 = L29_1.gs_by_buff
  L32_1 = L24_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.gs_by_buff = L30_1
  L30_1 = override_method
  L31_1 = L29_1.on_attack_frame
  L32_1 = L8_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.on_attack_frame = L30_1
end
L30_1 = hero
L30_1 = L30_1.skills
L30_1 = L30_1.HeroBug_atk2
if L30_1 then
  L32_1 = L30_1
  L31_1 = L30_1.register_additional_buff
  L33_1 = L2_1
  L31_1(L32_1, L33_1)
  L31_1 = override_method
  L32_1 = L30_1.start
  L33_1 = L9_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.start = L31_1
  L31_1 = override_method
  L32_1 = L30_1.finish
  L33_1 = L10_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.finish = L31_1
  L31_1 = override_method
  L32_1 = L30_1.take_effect_at
  L33_1 = L11_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.take_effect_at = L31_1
  L31_1 = override_method
  L32_1 = L30_1.calc_events_multiplier
  L33_1 = L12_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.calc_events_multiplier = L31_1
end
L31_1 = hero
L31_1 = L31_1.skills
L31_1 = L31_1.HeroBug_atk3
if L31_1 then
  L32_1 = hero
  L33_1 = L32_1
  L32_1 = L32_1.register_additional_unit
  L34_1 = 180
  L35_1 = {}
  L36_1 = "Appear"
  L37_1 = "Death"
  L38_1 = "Damaged"
  L39_1 = "Idle"
  L40_1 = "atk"
  L41_1 = "atk2"
  L42_1 = "Move"
  L35_1[1] = L36_1
  L35_1[2] = L37_1
  L35_1[3] = L38_1
  L35_1[4] = L39_1
  L35_1[5] = L40_1
  L35_1[6] = L41_1
  L35_1[7] = L42_1
  L32_1(L33_1, L34_1, L35_1)
  L33_1 = L31_1
  L32_1 = L31_1.register_additional_effect
  L34_1 = Defs
  L34_1 = L34_1.effects
  L34_1 = L34_1.by_name
  L34_1 = L34_1.MonsBug_explosion
  L32_1(L33_1, L34_1)
  L33_1 = L31_1
  L32_1 = L31_1.register_additional_effect
  L34_1 = Defs
  L34_1 = L34_1.effects
  L34_1 = L34_1.by_name
  L34_1 = L34_1.MonsBug_explosion2
  L32_1(L33_1, L34_1)
  L32_1 = hero
  L33_1 = L32_1
  L32_1 = L32_1.register_additional_skelet
  L34_1 = "animation_MonsBug_bullet"
  L35_1 = {}
  L36_1 = "Start"
  L37_1 = "Loop"
  L35_1[1] = L36_1
  L35_1[2] = L37_1
  L32_1(L33_1, L34_1, L35_1)
  L32_1 = hero
  L33_1 = L32_1
  L32_1 = L32_1.register_additional_skelet
  L34_1 = "animation_MonsBug_bullet2"
  L35_1 = {}
  L36_1 = "Start"
  L37_1 = "Loop"
  L35_1[1] = L36_1
  L35_1[2] = L37_1
  L32_1(L33_1, L34_1, L35_1)
  L32_1 = hero
  L33_1 = override_method
  L34_1 = hero
  L34_1 = L34_1.reset
  L35_1 = L14_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.reset = L33_1
  L32_1 = hero
  L33_1 = override_method
  L34_1 = hero
  L34_1 = L34_1.do_die
  L35_1 = L15_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.do_die = L33_1
  L32_1 = hero
  L33_1 = {}
  L32_1.summon_bugs = L33_1
  L32_1 = override_method
  L33_1 = L31_1.take_effect_on
  L34_1 = L18_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.take_effect_on = L32_1
  L32_1 = override_method
  L33_1 = L31_1.can_cast_with_target
  L34_1 = L19_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.can_cast_with_target = L32_1
  L32_1 = override_method
  L33_1 = L31_1.calc_gs
  L34_1 = L20_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.calc_gs = L32_1
end
L32_1 = hero
L32_1 = L32_1.skills
L32_1 = L32_1.HeroBug_atk5
if L32_1 then
  L33_1 = hero
  L34_1 = override_method
  L35_1 = hero
  L35_1 = L35_1.update
  L36_1 = L7_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.update = L34_1
  L33_1 = override_method
  L34_1 = L32_1.calc_gs
  L35_1 = L25_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.calc_gs = L33_1
  L33_1 = hero
  L34_1 = override_method
  L35_1 = hero
  L35_1 = L35_1.is_reborn
  L36_1 = L5_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.is_reborn = L34_1
end
L33_1 = hero
L33_1 = L33_1.on_monsters_pack_clear
if L33_1 then
  L33_1 = hero
  L34_1 = override_method
  L35_1 = hero
  L35_1 = L35_1.on_monsters_pack_clear
  L36_1 = L28_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.on_monsters_pack_clear = L34_1
end
