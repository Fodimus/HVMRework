local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.guild_boss_skill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.guild_boss_ability"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.buffs.defend"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.random"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L9_1 = L1_1.create
L8_1.create = L9_1
L9_1 = 5020

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  A0_2.mobs = L3_2
end

L8_1._init = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "guild_boss_levels"
  return L1_2
end

L8_1.get_boss_levels_defs = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.init_data
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.init_abilities
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_skin
  L3_2 = L3_2(L4_2)
  A0_2.boss_skin = L3_2
  L3_2 = 0
  L4_2 = ipairs
  L6_2 = A0_2
  L5_2 = A0_2.get_boss_levels_defs
  L5_2 = L5_2(L6_2)
  L5_2 = L2_1[L5_2]
  L5_2 = L5_2.by_level_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.HP
    L10_2 = L8_2.MAGIC_RESISTANCE
    L11_2 = L8_2.PHYSICAL_ARMOR
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 * 0.1
    L10_2 = 1 + L10_2
    L9_2 = L9_2 * L10_2
    L9_2 = L3_2 + L9_2
    L10_2 = L8_2.damage
    L11_2 = L8_2.ability_level
    L10_2 = L10_2 * L11_2
    L11_2 = L8_2.abilities_mod
    L10_2 = L10_2 * L11_2
    L10_2 = L10_2 * 0.1
    L3_2 = L9_2 + L10_2
  end
  A0_2.gs = L3_2
end

L8_1.init_data = L10_1
L10_1 = {}
L11_1 = "HP"
L12_1 = "PHYSICAL_ARMOR"
L13_1 = "MAGIC_RESISTANCE"
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.init_attribs
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.attribs
  L3_2 = A0_2
  L2_2 = A0_2.get_boss_levels_defs
  L2_2 = L2_2(L3_2)
  L2_2 = L2_1[L2_2]
  L2_2 = L2_2.by_level
  L3_2 = A0_2.level
  L2_2 = L2_2[L3_2]
  L3_2 = ipairs
  L4_2 = L10_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_2[L7_2]
    L1_2[L7_2] = L8_2
  end
  L3_2 = L1_2.HP
  L4_2 = A0_2.config
  L4_2 = L4_2.hp_mod
  L3_2 = L3_2 * L4_2
  L1_2.HP = L3_2
end

L8_1.init_attribs = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.level
  return L1_2
end

L8_1.calculate_SKILL_LEVEL = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L3_1
  return L1_2
end

L8_1.get_skill_class = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  A0_2.skill_list = L1_2
  L1_2 = {}
  A0_2.aura_skill_list = L1_2
  L1_2 = {}
  A0_2.passive_skill_list = L1_2
  L1_2 = {}
  A0_2.skills = L1_2
  A0_2.manual_skill = nil
  L2_2 = A0_2
  L1_2 = A0_2.calculate_SKILL_LEVEL
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L2_1.skill_slots
  L4_2 = L4_2.by_id
  L5_2 = A0_2.def
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.groups
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.skill_id
    L8_2 = L8_2[L9_2]
    L9_2 = L7_2.unlock_monster
    L10_2 = A0_2.level
    if L9_2 > L10_2 then
    elseif L1_2 <= 0 then
    else
      L10_2 = L8_2.active_type
      L11_2 = L5_1.skill_active_type
      L11_2 = L11_2.active
      if L10_2 == L11_2 then
        L11_2 = A0_2
        L10_2 = A0_2.get_skill_class
        L10_2 = L10_2(L11_2)
        L11_2 = L10_2
        L12_2 = L8_2
        L13_2 = L7_2
        L14_2 = L1_2
        L15_2 = A0_2.config
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
        L13_2 = A0_2
        L12_2 = A0_2.add_skill
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
        L12_2 = L8_2.id
        L2_2[L12_2] = L11_2
        L12_2 = L8_2.name
        L2_2[L12_2] = L11_2
      else
        L10_2 = L8_2.active_type
        L11_2 = L5_1.skill_active_type
        L11_2 = L11_2.passive
        if L10_2 == L11_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A0_2.passive_skill_list
          L12_2 = {}
          L12_2.level = L1_2
          L12_2.def = L8_2
          L12_2.group_def = L7_2
          L10_2(L11_2, L12_2)
        else
          L10_2 = L8_2.active_type
          L11_2 = L5_1.skill_active_type
          L11_2 = L11_2.aura
          if L10_2 == L11_2 then
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = A0_2.aura_skill_list
            L12_2 = {}
            L12_2.level = L1_2
            L12_2.def = L8_2
            L12_2.group_def = L7_2
            L10_2(L11_2, L12_2)
          else
            L10_2 = L8_2.active_type
            L11_2 = L5_1.skill_active_type
            L11_2 = L11_2.negative_aura
            if L10_2 == L11_2 then
              L10_2 = table
              L10_2 = L10_2.insert
              L11_2 = A0_2.negative_aura_skill_list
              L12_2 = {}
              L12_2.level = L1_2
              L12_2.def = L8_2
              L12_2.group_def = L7_2
              L10_2(L11_2, L12_2)
            else
              L10_2 = error
              L11_2 = "unexpected skill active_type"
              L10_2(L11_2)
            end
          end
        end
      end
    end
  end
  L3_2 = assert
  L4_2 = A0_2.def
  L4_2 = L4_2.basic_skill_id
  L4_2 = L2_2[L4_2]
  L5_2 = "not found basic_skill_id "
  L6_2 = A0_2.def
  L6_2 = L6_2.basic_skill_id
  L7_2 = " for "
  L8_2 = A0_2.def
  L8_2 = L8_2.id
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.basic_skill = L3_2
  L4_2 = L3_2.def
  L4_2 = L4_2.max_range
  L4_2 = L4_2 - 5
  A0_2.attack_range = L4_2
  A0_2.skills = L2_2
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2.skill_list
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.group_def
    L2_3 = L2_3.priority
    L3_3 = A1_3.group_def
    L3_3 = L3_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
end

L8_1.init_skills = L11_1

function L11_1(A0_2)
  local L1_2
end

L8_1.init_relic = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.update_skills
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.attribs
  L3_2 = L3_2.HASTEV
  if 0 < L3_2 then
    L4_2 = 100 + L3_2
    L4_2 = L4_2 / 100
    if L4_2 then
      goto lbl_17
    end
  end
  L4_2 = 100 - L3_2
  L4_2 = 100 / L4_2
  ::lbl_17::
  L4_2 = A1_2 * L4_2
  L5_2 = A0_2.battle
  L5_2 = L5_2.cd_speedup
  L4_2 = L4_2 * L5_2
  L5_2 = ipairs
  L6_2 = A0_2.ability_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.update
    L12_2 = A2_2
    L13_2 = L4_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L8_1.update_skills = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_runtime_scale
  L2_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_boss_levels_defs
  L3_2 = L3_2(L4_2)
  L3_2 = L2_1[L3_2]
  L3_2 = L3_2.by_level
  L4_2 = A0_2.level
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.scale
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = L1_2 * L4_2
  L6_2 = L2_2 * L4_2
  return L5_2, L6_2
end

L8_1.get_runtime_scale = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L8_1.must_unit_die = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L7_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = #A0_2
  while 0 < L3_2 do
    L5_2 = L2_2
    L4_2 = L2_2.random
    L6_2 = 1
    L7_2 = #A0_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = L11_1
    L6_2 = A0_2
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
    L3_2 = L3_2 - 1
  end
  return A0_2
end

function L13_1(A0_2)
  local L1_2
  L1_2 = L4_1
  return L1_2
end

L8_1.get_ability_class = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  A0_2.ability_list = L1_2
  L1_2 = {}
  A0_2.abilities = L1_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.config
  L3_2 = L3_2.abilities
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L2_1.guild_boss_abilities
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L8_2 = L7_2.level
      L9_2 = A0_2.level
      if L8_2 <= L9_2 then
        L8_2 = nil
        L9_2 = ipairs
        L10_2 = L2_1.skill_slots
        L10_2 = L10_2.by_id
        L11_2 = L7_2.hero_id
        L10_2 = L10_2[L11_2]
        L10_2 = L10_2.groups
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = L13_2.skill_id
          L15_2 = L7_2.skill_id
          if L14_2 == L15_2 then
            L8_2 = L13_2
            break
          end
        end
        L10_2 = A0_2
        L9_2 = A0_2.get_boss_levels_defs
        L9_2 = L9_2(L10_2)
        L9_2 = L2_1[L9_2]
        L9_2 = L9_2.by_level
        L10_2 = A0_2.level
        L9_2 = L9_2[L10_2]
        L11_2 = A0_2
        L10_2 = A0_2.get_ability_class
        L10_2 = L10_2(L11_2)
        L11_2 = L10_2
        L12_2 = L7_2.skill_def
        L13_2 = L8_2
        L14_2 = L9_2.ability_level
        L15_2 = L7_2.name
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
        L13_2 = A0_2
        L12_2 = A0_2.add_ability
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
        L12_2 = L11_2.name
        L1_2[L12_2] = L11_2
      end
    end
  end
  L2_2 = A0_2.proto
  L2_2 = L2_2.seed
  if L2_2 then
    L2_2 = L12_1
    L3_2 = A0_2.ability_list
    L4_2 = A0_2.proto
    L4_2 = L4_2.seed
    L2_2(L3_2, L4_2)
  end
  A0_2.abilities = L1_2
end

L8_1.init_abilities = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.attach
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.ability_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.add_ability = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.find_next_ability
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.select_target
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L4_2 = A0_2
      L3_2 = A0_2.change_state
      L5_2 = L5_1.unit_state
      L5_2 = L5_2.attack
      L3_2(L4_2, L5_2)
      L3_2 = A0_2.walk_velocity
      L3_2[1] = 0
      L3_2 = A0_2.walk_velocity
      L3_2[2] = 0
      L4_2 = A0_2
      L3_2 = A0_2.update_velocity
      L3_2(L4_2)
      L4_2 = L1_2
      L3_2 = L1_2.start
      L5_2 = L2_2
      L6_2 = nil
      L3_2(L4_2, L5_2, L6_2)
      A0_2.current_skill = L1_2
    end
  end
end

L8_1.cast_ability = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.ability_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_deactivated
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      return L5_2
    end
  end
  L1_2 = next
  L2_2 = A0_2.ability_list
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.ability_list
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.activated
      L6_2(L7_2)
    end
  end
  L1_2 = A0_2.ability_list
  L1_2 = L1_2[1]
  return L1_2
end

L8_1.find_next_ability = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.preload_resources
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.ability_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.preload_resources
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L8_1.preload_resources = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L8_1.is_has_uncontrol_buff_effect = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L8_1.is_stable = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.rebirth_timer
  if not L1_2 then
    L1_2 = A0_2.birth_timer
    if not L1_2 then
      L1_2 = A0_2.transform_timer
      if L1_2 then
      else
        L1_2 = L8_1.baseclass
        L1_2 = L1_2.on_action_finished
        L2_2 = A0_2
        L1_2(L2_2)
      end
    end
  end
end

L8_1.on_action_finished = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = A0_2.mobs
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_alive
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.do_die
      L8_2(L9_2)
    end
  end
  L3_2 = {}
  A0_2.mobs = L3_2
  L3_2 = A0_2.walk_velocity
  L3_2[1] = 0
  L3_2 = A0_2.walk_velocity
  L3_2[2] = 0
  L4_2 = A0_2
  L3_2 = A0_2.update_velocity
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.change_state
  L5_2 = L5_1.unit_state
  L5_2 = L5_2.dying
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_action
  L5_2 = "Death"
  L6_2 = false
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_rebirth_timer
  L3_2 = L3_2(L4_2)
  A0_2.rebirth_timer = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.remove_all_buffs
  L3_2(L4_2)
  L3_2 = A0_2.boss_skin
  if not L3_2 then
    L3_2 = 0
  end
  A0_2.last_boss_skin = L3_2
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  A0_2.walk_velocity = L3_2
  L3_2 = A0_2.battle
  L4_2 = A0_2.level
  L3_2.boss_soul = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.notify_boss_die
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_hp
  L5_2 = 1
  L3_2(L4_2, L5_2)
  A0_2.mp = 0
  A0_2.can_cast_manual = false
  L3_2 = A0_2.current_skill
  if L3_2 then
    L3_2 = A0_2.current_skill
    L4_2 = L3_2
    L3_2 = L3_2.interrupt
    L3_2(L4_2)
  end
  L3_2 = A0_2.frozen_model
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.unfreeze
    L3_2(L4_2)
  end
  L3_2 = L2_1.buffs
  L3_2 = L3_2.by_id
  L4_2 = L9_1
  L3_2 = L3_2[L4_2]
  L4_2 = L6_1.create
  L5_2 = L3_2
  L6_2 = A0_2
  L7_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.add_buff
  L7_2 = L4_2
  L8_2 = A0_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.change_state
  L7_2 = L5_1.unit_state
  L7_2 = L7_2.birth
  L5_2(L6_2, L7_2)
end

L8_1.do_die = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.rebirth_timer
  if L2_2 then
    L2_2 = A0_2.rebirth_timer
    L2_2 = L2_2 - A1_2
    A0_2.rebirth_timer = L2_2
    L2_2 = A0_2.rebirth_timer
    if L2_2 <= 0 then
      A0_2.rebirth_timer = nil
      L3_2 = A0_2
      L2_2 = A0_2.level_up
      L2_2(L3_2)
      L3_2 = A0_2
      L2_2 = A0_2.get_boss_levels_defs
      L2_2 = L2_2(L3_2)
      L2_2 = L2_1[L2_2]
      L2_2 = L2_2.by_level
      L3_2 = A0_2.level
      L2_2 = L2_2[L3_2]
      L4_2 = A0_2
      L3_2 = A0_2.set_hp
      L5_2 = L2_2.HP
      L3_2(L4_2, L5_2)
      L4_2 = A0_2
      L3_2 = A0_2.get_birth_timer
      L3_2 = L3_2(L4_2)
      A0_2.birth_timer = L3_2
      L4_2 = A0_2
      L3_2 = A0_2.do_summon
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.add_info_popup
      L5_2 = {}
      L5_2.field = "buff"
      L5_2.key = "guild_boss.strengthening"
      L3_2(L4_2, L5_2)
    end
  else
    L2_2 = A0_2.birth_timer
    if L2_2 then
      L2_2 = A0_2.birth_timer
      L2_2 = L2_2 - A1_2
      A0_2.birth_timer = L2_2
      L2_2 = A0_2.birth_timer
      if L2_2 <= 0 then
        A0_2.birth_timer = nil
        L3_2 = A0_2
        L2_2 = A0_2.setup_skin
        L2_2 = L2_2(L3_2)
        L3_2 = A0_2.last_boss_skin
        if L2_2 ~= L3_2 then
          L4_2 = A0_2
          L3_2 = A0_2.get_transform_timer
          L3_2 = L3_2(L4_2)
          A0_2.transform_timer = L3_2
          L4_2 = A0_2
          L3_2 = A0_2.set_action
          L5_2 = "Transform"
          L6_2 = false
          L3_2(L4_2, L5_2, L6_2)
        else
          L4_2 = A0_2
          L3_2 = A0_2.do_idle
          L3_2(L4_2)
          L4_2 = A0_2
          L3_2 = A0_2.cast_ability
          L3_2(L4_2)
          L4_2 = A0_2
          L3_2 = A0_2.remove_buff_by_id
          L5_2 = L9_1
          L3_2(L4_2, L5_2)
        end
      end
    else
      L2_2 = A0_2.transform_timer
      if L2_2 then
        L2_2 = A0_2.transform_timer
        L2_2 = L2_2 - A1_2
        A0_2.transform_timer = L2_2
        L2_2 = A0_2.transform_timer
        if L2_2 <= 0 then
          A0_2.transform_timer = nil
          L3_2 = A0_2
          L2_2 = A0_2.setup_skin
          L2_2 = L2_2(L3_2)
          A0_2.boss_skin = L2_2
          L3_2 = A0_2
          L2_2 = A0_2.do_idle
          L2_2(L3_2)
          L3_2 = A0_2
          L2_2 = A0_2.cast_ability
          L2_2(L3_2)
          L3_2 = A0_2
          L2_2 = A0_2.remove_buff_by_id
          L4_2 = L9_1
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
end

L8_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.level
  L1_2 = L1_2 + 1
  L2_2 = L2_1.guild_boss_settings
  L2_2 = L2_2.boss_max_level
  if L1_2 <= L2_2 then
    A0_2.level = L1_2
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "BossUnit level_up "
    L4_2 = A0_2.level
    L2_2(L3_2, L4_2)
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "BossUnit can not do level_up"
    L4_2 = A0_2.level
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.rebuild
  L2_2(L3_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.update_hp_info
    L2_2(L3_2)
  end
end

L8_1.level_up = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L5_1.unit_state
  L2_2 = L2_2.birth
  if L1_2 == L2_2 then
    L1_2 = A0_2.rebirth_timer
    if L1_2 then
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.is_reborn
  L2_2 = A0_2
  return L1_2(L2_2)
end

L8_1.is_reborn = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L5_1.unit_state
  L2_2 = L2_2.birth
  if L1_2 == L2_2 then
    return
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.hurt
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.hurt = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L8_1.is_guild_boss = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.amount
  L3_2 = A1_2.source
  L4_2 = 0
  L5_2 = A1_2.from_relic
  if not L5_2 then
    L5_2 = A1_2.from_resonance
    if not L5_2 then
      L5_2 = ipairs
      L6_2 = L3_2.def
      L6_2 = L6_2.tags
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = A0_2.config
        L10_2 = L10_2.positive_tag
        if L9_2 == L10_2 then
          L10_2 = L2_1.guild_boss_settings
          L10_2 = L10_2.positive_tags_value
          L10_2 = L10_2 / 100
          L4_2 = L4_2 - L10_2
        end
        L10_2 = A0_2.config
        L10_2 = L10_2.negative_tag
        if L9_2 == L10_2 then
          L10_2 = L2_1.guild_boss_settings
          L10_2 = L10_2.negative_tags_value
          L10_2 = L10_2 / 100
          L4_2 = L4_2 + L10_2
        end
      end
      L5_2 = L2_2 * L4_2
      L2_2 = L2_2 + L5_2
    end
  end
  L5_2 = L8_1.baseclass
  L5_2 = L5_2.take_damage
  L6_2 = A0_2
  L7_2 = L0_1.wraptable
  L8_2 = A1_2
  L9_2 = {}
  L9_2.amount = L2_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
  return L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L8_1.take_damage = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L8_1.get_mp_percent = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = ""
  L2_2 = A0_2.boss_skin
  if L2_2 then
    L2_2 = A0_2.boss_skin
    if 0 < L2_2 then
      L2_2 = "_"
      L3_2 = A0_2.boss_skin
      L1_2 = L2_2 .. L3_2
    end
  end
  L2_2 = "Death"
  L3_2 = L1_2
  L2_2 = L2_2 .. L3_2
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_animations_info
  L5_2 = A0_2.def
  L5_2 = L5_2.skelet
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.anim
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.duration
  L4_2 = L3_2 + 0.5
  return L4_2
end

L8_1.get_rebirth_timer = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = ""
  L2_2 = A0_2.boss_skin
  if L2_2 then
    L2_2 = A0_2.boss_skin
    if 0 < L2_2 then
      L2_2 = "_"
      L3_2 = A0_2.boss_skin
      L1_2 = L2_2 .. L3_2
    end
  end
  L2_2 = "Birth"
  L3_2 = L1_2
  L2_2 = L2_2 .. L3_2
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_animations_info
  L5_2 = A0_2.def
  L5_2 = L5_2.skelet
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.anim
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.duration
  L4_2 = L3_2 + 0.2
  return L4_2
end

L8_1.get_birth_timer = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = ""
  L2_2 = A0_2.boss_skin
  if L2_2 then
    L2_2 = A0_2.boss_skin
    if 0 < L2_2 then
      L2_2 = "_"
      L3_2 = A0_2.boss_skin
      L1_2 = L2_2 .. L3_2
    end
  end
  L2_2 = "Transform"
  L3_2 = L1_2
  L2_2 = L2_2 .. L3_2
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_animations_info
  L5_2 = A0_2.def
  L5_2 = L5_2.skelet
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.anim
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.duration
  return L3_2
end

L8_1.get_transform_timer = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.on_boss_die
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L8_1.notify_boss_die = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_boss_levels_defs
  L1_2 = L1_2(L2_2)
  L1_2 = L2_1[L1_2]
  L2_2 = L1_2.by_level
  L3_2 = A0_2.level
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = L1_2.by_level_sorted
    L4_2 = L1_2.by_level_sorted
    L4_2 = #L4_2
    L2_2 = L3_2[L4_2]
  end
  L3_2 = L2_2.skin
  if not L3_2 then
    L3_2 = 0
  end
  return L3_2
end

L8_1.setup_skin = L13_1
return L8_1
