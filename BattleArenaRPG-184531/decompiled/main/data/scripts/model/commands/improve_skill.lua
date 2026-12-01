local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.pet"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.titan"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "improve_skill"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L7_1._init = L8_1
L8_1 = {}
L9_1 = {}
L9_1.type = "number"
L8_1.hero_id = L9_1
L9_1 = {}
L9_1.type = "number"
L8_1.skill_id = L9_1
L7_1.arguments_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.unit_type
  L5_2 = L6_1.unit_type
  L5_2 = L5_2.hero
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.improve_hero_skill
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.unit_type
    L5_2 = L6_1.unit_type
    L5_2 = L5_2.pet
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.improve_pet_skill
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    else
      L4_2 = L3_2.unit_type
      L5_2 = L6_1.unit_type
      L5_2 = L5_2.titan
      if L4_2 == L5_2 then
        L5_2 = A0_2
        L4_2 = A0_2.improve_titan_skill
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L7_1.execute_impl = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.skill_id
  L4_2 = L3_1.check_hero_exist
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "heroes"
  L7_2 = L2_2
  L8_2 = "rank"
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2.assert
  L6_2 = L2_1.skill_slots
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L2_2]
  L6_2 = L6_2.groups
  L7_2 = "not info about skills for specified hero"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.assert
  L7_2 = L5_2.by_skill_id
  L7_2 = L7_2[L3_2]
  L8_2 = "no info about skill for speficied id"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = nil
  L8_2 = 1
  L9_2 = #L5_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L5_2[L11_2]
    L12_2 = L12_2.skill_id
    if L12_2 == L3_2 then
      L7_2 = L11_2
      break
    end
  end
  if not L7_2 then
    L8_2 = A0_2.throw
    L9_2 = "hero not have skill"
    L8_2(L9_2)
  end
  L8_2 = L5_2[L7_2]
  L9_2 = L8_2.unlock
  if L4_2 < L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "should not do anything as skill is not available for this rank"
    L9_2(L10_2)
  end
  L9_2 = A1_2.data_storage
  L10_2 = L9_2
  L9_2 = L9_2.get
  L11_2 = "heroes"
  L12_2 = L2_2
  L13_2 = "level"
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = A1_2.data_storage
  L11_2 = L10_2
  L10_2 = L10_2.get
  L12_2 = "heroes"
  L13_2 = L2_2
  L14_2 = "skill"
  L15_2 = L7_2
  L16_2 = "_level"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  if L9_2 <= L10_2 then
    L11_2 = A0_2.throw
    L12_2 = "skill cannot be improved higher than this level"
    L11_2(L12_2)
  end
  if L10_2 <= 0 then
    L10_2 = L8_2.init_level
  end
  L11_2 = A0_2.assert
  L12_2 = L2_1.skills_levelups
  L12_2 = L12_2.by_level
  L12_2 = L12_2[L10_2]
  L13_2 = "unexpected skill level "
  L14_2 = L10_2
  L13_2 = L13_2 .. L14_2
  L11_2 = L11_2(L12_2, L13_2)
  L11_2 = L11_2.price
  L12_2 = A1_2.model
  L12_2 = L12_2.actions
  L13_2 = L12_2
  L12_2 = L12_2.unlimited_skillpoints
  L14_2 = A1_2.exec_time
  L12_2 = L12_2(L13_2, L14_2)
  if not L12_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.user
    L14_2 = L13_2
    L13_2 = L13_2.add_skillpoints
    L15_2 = -1
    L16_2 = A1_2.exec_time
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    if not L13_2 then
      L13_2 = A0_2.throw
      L14_2 = "not enougth skillpoints"
      L13_2(L14_2)
    end
  end
  L13_2 = A1_2.ds
  L13_2 = L13_2.heroes
  L13_2 = L13_2[L2_2]
  L14_2 = require
  L15_2 = "utils.unit_utils"
  L14_2 = L14_2(L15_2)
  L15_2 = L14_2.get_team_power
  L16_2 = {}
  L18_2 = L13_2
  L17_2 = L13_2.dump
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L17_2(L18_2)
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L16_2[3] = L19_2
  L16_2[4] = L20_2
  L16_2[5] = L21_2
  L16_2[6] = L22_2
  L15_2 = L15_2(L16_2)
  L16_2 = A1_2.ds
  L16_2 = L16_2.user
  L17_2 = L16_2
  L16_2 = L16_2.spend_gold
  L18_2 = L11_2
  L19_2 = A0_2
  L16_2(L17_2, L18_2, L19_2)
  L16_2 = A1_2.data_storage
  L17_2 = L16_2
  L16_2 = L16_2.set
  L18_2 = "heroes"
  L19_2 = L2_2
  L20_2 = "skill"
  L21_2 = L7_2
  L22_2 = "_level"
  L20_2 = L20_2 .. L21_2 .. L22_2
  L21_2 = L10_2 + 1
  L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)
  L16_2 = L14_2.get_team_power
  L17_2 = {}
  L19_2 = L13_2
  L18_2 = L13_2.dump
  L18_2, L19_2, L20_2, L21_2, L22_2 = L18_2(L19_2)
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L17_2[3] = L20_2
  L17_2[4] = L21_2
  L17_2[5] = L22_2
  L16_2 = L16_2(L17_2)
  L17_2 = A1_2.ds
  L17_2 = L17_2.user
  L18_2 = L17_2
  L17_2 = L17_2.update_team_power
  L19_2 = L16_2 - L15_2
  L17_2(L18_2, L19_2)
  L18_2 = A0_2
  L17_2 = A0_2.emmit_quest_event
  L19_2 = "event_improve_skill"
  L17_2(L18_2, L19_2)
end

L7_1.improve_hero_skill = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.skill_id
  L4_2 = A1_2.ds
  L4_2 = L4_2.pets
  L4_2 = L4_2[L2_2]
  L6_2 = L4_2
  L5_2 = L4_2.can_improve
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "can not improve skill"
    L5_2(L6_2)
  end
  L5_2 = L4_1.check_pet_exist
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.assert
  L6_2 = L2_1.skill_slots
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L2_2]
  L6_2 = L6_2.groups
  L7_2 = "not info about skills for specified hero"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.assert
  L7_2 = L5_2.by_skill_id
  L7_2 = L7_2[L3_2]
  L8_2 = "no info about skill for speficied id"
  L6_2(L7_2, L8_2)
  L6_2 = nil
  L7_2 = 1
  L8_2 = #L5_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L5_2[L10_2]
    L11_2 = L11_2.skill_id
    if L11_2 == L3_2 then
      L6_2 = L10_2
      break
    end
  end
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "hero not have skill"
    L7_2(L8_2)
  end
  L7_2 = L5_2[L6_2]
  L8_2 = L4_2.rank
  L9_2 = L7_2.unlock
  if L8_2 < L9_2 then
    L8_2 = A0_2.throw
    L9_2 = "should not do anything as skill is not available for this rank"
    L8_2(L9_2)
  end
  L8_2 = "skill"
  L9_2 = L6_2
  L10_2 = "_level"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L8_2 = L4_2[L8_2]
  if L8_2 <= 0 then
    L8_2 = L7_2.init_level
  end
  L9_2 = L4_2.level
  if L8_2 >= L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "skill cannot be improved higher than this level"
    L9_2(L10_2)
  end
  L9_2 = A0_2.assert
  L10_2 = L2_1.pet_skills_levelups
  L10_2 = L10_2.by_level
  L10_2 = L10_2[L8_2]
  L11_2 = "unexpected skill level "
  L12_2 = L8_2
  L11_2 = L11_2 .. L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2.price
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L10_2 = L10_2.resources
  L10_2 = L10_2.pet_fragments
  if L9_2 > L10_2 then
    L11_2 = A0_2.throw
    L12_2 = "not enougth items"
    L11_2(L12_2)
  end
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L12_2 = L11_2
  L11_2 = L11_2.add_skillpoints
  L13_2 = -1
  L14_2 = A1_2.exec_time
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  if not L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "not enougth skillpoints"
    L11_2(L12_2)
  end
  L11_2 = require
  L12_2 = "utils.unit_utils"
  L11_2 = L11_2(L12_2)
  L12_2 = {}
  L14_2 = L4_2
  L13_2 = L4_2.dump
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L13_2(L14_2)
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L12_2[4] = L16_2
  L12_2[5] = L17_2
  L12_2[6] = L18_2
  L12_2[7] = L19_2
  L12_2[8] = L20_2
  L13_2 = {}
  L14_2 = A1_2.ds
  L14_2 = L14_2.user
  L15_2 = L14_2
  L14_2 = L14_2.spend_pet_fragments
  L16_2 = L9_2
  L17_2 = A0_2
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = L8_2 + 1
  L15_2 = "skill"
  L16_2 = L6_2
  L17_2 = "_level"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L4_2[L15_2] = L14_2
  L15_2 = L7_2.skill
  L15_2 = L15_2.active_type
  L16_2 = L6_1.skill_active_type
  L16_2 = L16_2.connection
  if L15_2 == L16_2 then
    L16_2 = L4_2
    L15_2 = L4_2.get_owner
    L15_2 = L15_2(L16_2)
    L16_2 = A1_2.ds
    L16_2 = L16_2.heroes
    L16_2 = L16_2[L15_2]
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L12_2
    L20_2 = L16_2
    L19_2 = L16_2.dump
    L19_2, L20_2 = L19_2(L20_2)
    L17_2(L18_2, L19_2, L20_2)
    L16_2.pet_connection_lv = L14_2
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L13_2
    L20_2 = L16_2
    L19_2 = L16_2.dump
    L19_2, L20_2 = L19_2(L20_2)
    L17_2(L18_2, L19_2, L20_2)
  end
  L15_2 = L11_2.get_team_power
  L16_2 = L12_2
  L15_2 = L15_2(L16_2)
  L16_2 = table
  L16_2 = L16_2.insert
  L17_2 = L13_2
  L19_2 = L4_2
  L18_2 = L4_2.dump
  L18_2, L19_2, L20_2 = L18_2(L19_2)
  L16_2(L17_2, L18_2, L19_2, L20_2)
  L16_2 = L11_2.get_team_power
  L17_2 = L13_2
  L16_2 = L16_2(L17_2)
  L17_2 = A1_2.ds
  L17_2 = L17_2.user
  L18_2 = L17_2
  L17_2 = L17_2.update_team_power
  L19_2 = L16_2 - L15_2
  L17_2(L18_2, L19_2)
  L18_2 = A0_2
  L17_2 = A0_2.emmit_quest_event
  L19_2 = "event_improve_pet_skill"
  L17_2(L18_2, L19_2)
  L18_2 = A0_2
  L17_2 = A0_2.emmit_quest_event
  L19_2 = "event_improve_skill"
  L17_2(L18_2, L19_2)
end

L7_1.improve_pet_skill = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.skill_id
  L4_2 = A1_2.ds
  L4_2 = L4_2.titans
  L4_2 = L4_2[L2_2]
  L6_2 = L4_2
  L5_2 = L4_2.can_improve
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "can not improve skill"
    L5_2(L6_2)
  end
  L5_2 = L5_1.check_exist
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.assert
  L6_2 = L2_1.skill_slots
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L2_2]
  L6_2 = L6_2.groups
  L7_2 = "not info about skills for specified hero"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.assert
  L7_2 = L5_2.by_skill_id
  L7_2 = L7_2[L3_2]
  L8_2 = "no info about skill for speficied id"
  L6_2(L7_2, L8_2)
  L6_2 = nil
  L7_2 = 1
  L8_2 = L5_2.by_skill_id_sorted
  L8_2 = #L8_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L5_2[L10_2]
    L11_2 = L11_2.skill_id
    if L11_2 == L3_2 then
      L6_2 = L10_2
      break
    end
  end
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "unit not have skill"
    L7_2(L8_2)
  end
  L7_2 = L5_2[L6_2]
  L8_2 = L4_2.rank
  L9_2 = L7_2.unlock
  if L8_2 < L9_2 then
    L8_2 = A0_2.throw
    L9_2 = "should not do anything as skill is not available for this rank"
    L8_2(L9_2)
  end
  L8_2 = "skill"
  L9_2 = L6_2
  L10_2 = "_level"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L8_2 = L4_2[L8_2]
  if L8_2 <= 0 then
    L8_2 = L7_2.init_level
  end
  L9_2 = tonumber
  L10_2 = L4_2.level
  L9_2 = L9_2(L10_2)
  L10_2 = L2_1.titans_levels
  L10_2 = L10_2.by_level
  L10_2 = L10_2[L9_2]
  L10_2 = L10_2.skill_max_lv
  if L8_2 >= L10_2 then
    L11_2 = A0_2.throw
    L12_2 = "skill cannot be improved higher than this level"
    L11_2(L12_2)
  end
  L11_2 = A0_2.assert
  L12_2 = L2_1.titans_skills_levelups
  L12_2 = L12_2.by_level
  L12_2 = L12_2[L8_2]
  L13_2 = "unexpected skill level "
  L14_2 = L8_2
  L13_2 = L13_2 .. L14_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L11_2.price
  L14_2 = L4_2
  L13_2 = L4_2.get_elemental_stone
  L13_2 = L13_2(L14_2)
  L14_2 = A1_2.ds
  L14_2 = L14_2.user
  L16_2 = L14_2
  L15_2 = L14_2.get_resource_value
  L17_2 = L13_2
  L15_2 = L15_2(L16_2, L17_2)
  if L12_2 > L15_2 then
    L16_2 = A0_2.throw
    L17_2 = "not enougth items"
    L16_2(L17_2)
  end
  L17_2 = L14_2
  L16_2 = L14_2.add_skillpoints
  L18_2 = -1
  L19_2 = A1_2.exec_time
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  if not L16_2 then
    L16_2 = A0_2.throw
    L17_2 = "not enougth skillpoints"
    L16_2(L17_2)
  end
  L16_2 = require
  L17_2 = "utils.unit_utils"
  L16_2 = L16_2(L17_2)
  L17_2 = {}
  L19_2 = L4_2
  L18_2 = L4_2.dump
  L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L18_2(L19_2)
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L17_2[3] = L20_2
  L17_2[4] = L21_2
  L17_2[5] = L22_2
  L17_2[6] = L23_2
  L17_2[7] = L24_2
  L17_2[8] = L25_2
  L17_2[9] = L26_2
  L17_2[10] = L27_2
  L17_2[11] = L28_2
  L17_2[12] = L29_2
  L17_2[13] = L30_2
  L18_2 = {}
  L19_2 = "spend_"
  L20_2 = L13_2
  L19_2 = L19_2 .. L20_2
  L19_2 = L14_2[L19_2]
  L20_2 = L14_2
  L21_2 = L12_2
  L22_2 = A0_2
  L19_2(L20_2, L21_2, L22_2)
  L19_2 = L8_2 + 1
  L20_2 = "skill"
  L21_2 = L6_2
  L22_2 = "_level"
  L20_2 = L20_2 .. L21_2 .. L22_2
  L4_2[L20_2] = L19_2
  L20_2 = L7_2.skill
  L20_2 = L20_2.active_type
  L21_2 = L6_1.skill_active_type
  L21_2 = L21_2.connection
  if L20_2 == L21_2 then
    L21_2 = L4_2
    L20_2 = L4_2.get_patronage_units
    L20_2 = L20_2(L21_2)
    L21_2 = ipairs
    L22_2 = L20_2
    L21_2, L22_2, L23_2 = L21_2(L22_2)
    for L24_2, L25_2 in L21_2, L22_2, L23_2 do
      L26_2 = A1_2.ds
      L26_2 = L26_2.heroes
      L26_2 = L26_2[L25_2]
      L27_2 = table
      L27_2 = L27_2.insert
      L28_2 = L17_2
      L30_2 = L26_2
      L29_2 = L26_2.dump
      L29_2, L30_2 = L29_2(L30_2)
      L27_2(L28_2, L29_2, L30_2)
      L28_2 = L26_2
      L27_2 = L26_2.set_patronage
      L29_2 = L2_2
      L30_2 = L19_2
      L27_2(L28_2, L29_2, L30_2)
      L27_2 = table
      L27_2 = L27_2.insert
      L28_2 = L18_2
      L30_2 = L26_2
      L29_2 = L26_2.dump
      L29_2, L30_2 = L29_2(L30_2)
      L27_2(L28_2, L29_2, L30_2)
    end
  end
  L20_2 = L16_2.get_team_power
  L21_2 = L17_2
  L20_2 = L20_2(L21_2)
  L21_2 = table
  L21_2 = L21_2.insert
  L22_2 = L18_2
  L24_2 = L4_2
  L23_2 = L4_2.dump
  L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L23_2(L24_2)
  L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
  L21_2 = L16_2.get_team_power
  L22_2 = L18_2
  L21_2 = L21_2(L22_2)
  L22_2 = A1_2.ds
  L22_2 = L22_2.user
  L23_2 = L22_2
  L22_2 = L22_2.update_team_power
  L24_2 = L21_2 - L20_2
  L22_2(L23_2, L24_2)
  L23_2 = A0_2
  L22_2 = A0_2.emmit_quest_event
  L24_2 = "event_improve_titan_skill"
  L22_2(L23_2, L24_2)
  L23_2 = A0_2
  L22_2 = A0_2.emmit_quest_event
  L24_2 = "event_improve_skill"
  L22_2(L23_2, L24_2)
end

L7_1.improve_titan_skill = L8_1
return L7_1
