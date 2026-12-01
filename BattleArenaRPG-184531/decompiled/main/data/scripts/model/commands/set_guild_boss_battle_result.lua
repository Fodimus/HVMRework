local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_battle_result_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.guild_boss_battle"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L7_1.is_enum = "battle_result_code"
L6_1.result_code = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.log = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_guild_boss_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.guild_boss
  L3_2 = A1_2.ds
  L3_2 = L3_2.guild_boss_heroes
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.enemies
  L4_2 = #L4_2
  if not (0 < L4_2) then
    L4_2 = A0_2.throw
    L5_2 = "empty enemies"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.verify_log_heroes
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.verify_log_enemies
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.clear_battle
  L4_2(L5_2)
  L4_2 = ipairs
  L5_2 = A0_2.args
  L5_2 = L5_2.log
  L5_2 = L5_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = nil
    L10_2 = L8_2.type
    L11_2 = L3_1.unit_type
    L11_2 = L11_2.hero
    if L10_2 ~= L11_2 then
      L10_2 = L8_2.type
      L11_2 = L3_1.unit_type
      L11_2 = L11_2.pet
      if L10_2 ~= L11_2 then
        goto lbl_43
      end
    end
    L10_2 = L8_2.id
    L9_2 = L3_2[L10_2]
    goto lbl_51
    ::lbl_43::
    L10_2 = L8_2.type
    L11_2 = L3_1.unit_type
    L11_2 = L11_2.mercenary
    if L10_2 == L11_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.mercenaries
      L9_2 = L10_2.guild_boss
    end
    ::lbl_51::
    L9_2.is_dead = 1
    L9_2.hp_percent = 0
  end
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.boss_soul
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L2_1.guild_boss_settings
  L5_2 = L5_2.boss_max_level
  if L4_2 > L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "invalid souls"
    L6_2(L7_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.actions
  L6_2 = L6_2.guild_boss
  L7_2 = L6_2
  L6_2 = L6_2.is_active_for_me
  L8_2 = A1_2.exec_time
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  if L6_2 and 0 < L4_2 then
    L8_2 = A1_2.ds
    L8_2 = L8_2.actions
    L8_2 = L8_2.guild_boss
    L9_2 = A1_2.ds
    L9_2 = L9_2.actions
    L9_2 = L9_2.guild_boss
    L9_2 = L9_2.souls
    L9_2 = L9_2 + L4_2
    L8_2.souls = L9_2
    L8_2 = {}
    L8_2.action_id = L7_2
    L8_2.souls = L4_2
    L9_2 = A1_2.ds
    L9_2 = L9_2.actions
    L9_2 = L9_2.guild_boss
    L9_2 = L9_2.souls
    L8_2.total_souls = L9_2
    A0_2.guild_boss_add_souls = L8_2
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L8_2 = L8_2.stats
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L9_2 = L9_2.stats
    L9_2 = L9_2.boss_souls
    L9_2 = L9_2 + L4_2
    L8_2.boss_souls = L9_2
  end
end

L5_1.execute_impl = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = L4_1.create_pet
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  else
    L3_2 = L4_1.create_left_unit
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
end

L5_1.get_battle_hero = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = require
  L3_2 = "model.battle.guild_boss"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = L3_2.boss_config
  return L4_2(L5_2, L6_2)
end

L5_1.get_battle_enemy = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = nil
  L5_2 = A2_2.type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.hero
  if L5_2 == L6_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.heroes
    L6_2 = L3_2.id
    L5_2 = L5_2[L6_2]
    L6_2 = A0_2.assert
    L8_2 = L5_2
    L7_2 = L5_2.is_unlocked
    L7_2 = L7_2(L8_2)
    L8_2 = "locked hero"
    L9_2 = {}
    L10_2 = A2_2.id
    L9_2.hero_id = L10_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.guild_boss_heroes
    L7_2 = L3_2.id
    L4_2 = L6_2[L7_2]
  else
    L5_2 = A2_2.type
    L6_2 = L3_1.unit_type
    L6_2 = L6_2.mercenary
    if L5_2 == L6_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.mercenaries
      L4_2 = L5_2.guild_boss
    else
      L5_2 = A2_2.type
      L6_2 = L3_1.unit_type
      L6_2 = L6_2.pet
      if L5_2 == L6_2 then
        L5_2 = A1_2.ds
        L5_2 = L5_2.pets
        L6_2 = L3_2.id
        L5_2 = L5_2[L6_2]
        L6_2 = A0_2.assert
        L8_2 = L5_2
        L7_2 = L5_2.is_unlocked
        L7_2 = L7_2(L8_2)
        L8_2 = "locked pet"
        L9_2 = {}
        L10_2 = A2_2.id
        L9_2.pet_id = L10_2
        L6_2(L7_2, L8_2, L9_2)
        L6_2 = A1_2.ds
        L6_2 = L6_2.guild_boss_heroes
        L7_2 = L3_2.id
        L4_2 = L6_2[L7_2]
      end
    end
  end
  return L4_2
end

L5_1.get_hero_model = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.is_dead
  if L2_2 ~= 0 then
    L2_2 = A0_2.throw
    L3_2 = "try use dead hero"
    L2_2(L3_2)
  end
end

L5_1.verify_sp_fields = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.dump
  L5_2 = A1_2.exec_time
  return L3_2(L4_2, L5_2)
end

L5_1.hero_dump = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.verify_log_enemies
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L3_2 = L2_2.boss_config
  L4_2 = L2_1.guild_boss_configs
  L4_2 = L4_2.by_id
  L5_2 = L3_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.assert
  L6_2 = L4_2
  L7_2 = "boss_config not exist"
  L8_2 = {}
  L9_2 = L3_2.id
  L8_2.log = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.assert
  L6_2 = L4_2.boss_id
  L7_2 = L3_2.boss_id
  L6_2 = L6_2 == L7_2
  L7_2 = "boss_config invalid"
  L8_2 = {}
  L8_2.field = "boss_id"
  L9_2 = L4_2.boss_id
  L8_2.expected = L9_2
  L9_2 = L3_2.boss_id
  L8_2.log = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = ipairs
  L6_2 = L4_2.abilities
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.assert
    L11_2 = L3_2.abilities
    L11_2 = L11_2[L8_2]
    L11_2 = L9_2 == L11_2
    L12_2 = "boss_config abilities invalid"
    L13_2 = {}
    L13_2.field = L8_2
    L13_2.expected = L9_2
    L14_2 = L3_2.abilities
    L14_2 = L14_2[L8_2]
    L13_2.log = L14_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_boss
  L7_2 = L5_2
  L6_2 = L5_2.get_boss_tags
  L8_2 = A1_2.exec_time
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  if L7_2 then
    L8_2 = A0_2.assert
    L9_2 = L3_2.negative_tag
    L9_2 = L7_2 == L9_2
    L10_2 = "boss_config negative_tag invalid"
    L11_2 = {}
    L11_2.expected = L7_2
    L12_2 = L3_2.negative_tag
    L11_2.log = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  if L6_2 then
    L8_2 = A0_2.assert
    L9_2 = L3_2.positive_tag
    L9_2 = L6_2 == L9_2
    L10_2 = "boss_config positive_tag invalid"
    L11_2 = {}
    L11_2.expected = L6_2
    L12_2 = L3_2.positive_tag
    L11_2.log = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = A0_2.assert
  L9_2 = L2_2.positive_tags_value
  L10_2 = L2_1.guild_boss_settings
  L10_2 = L10_2.positive_tags_value
  L9_2 = L9_2 == L10_2
  L10_2 = "boss_config invalid"
  L11_2 = {}
  L11_2.field = "positive_tags_value"
  L12_2 = L2_1.guild_boss_settings
  L12_2 = L12_2.positive_tags_value
  L11_2.expected = L12_2
  L12_2 = L2_2.positive_tags_value
  L11_2.log = L12_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2.assert
  L9_2 = L2_2.negative_tags_value
  L10_2 = L2_1.guild_boss_settings
  L10_2 = L10_2.negative_tags_value
  L9_2 = L9_2 == L10_2
  L10_2 = "boss_config invalid"
  L11_2 = {}
  L11_2.field = "negative_tags_value"
  L12_2 = L2_1.guild_boss_settings
  L12_2 = L12_2.negative_tags_value
  L11_2.expected = L12_2
  L12_2 = L2_2.negative_tags_value
  L11_2.log = L12_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L2_2.boss_soul
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = 0
  L10_2 = 1
  L11_2 = L8_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L2_1.guild_boss_levels
    L14_2 = L14_2.by_level
    L14_2 = L14_2[L13_2]
    L15_2 = A0_2.assert
    L16_2 = L14_2
    L17_2 = "boss_HP invalid"
    L18_2 = {}
    L18_2.field = "boss_def"
    L18_2.level = L13_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = L14_2.HP
    L9_2 = L9_2 + L15_2
  end
  L10_2 = ipairs
  L11_2 = L2_2.enemies
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.id
    L16_2 = L3_2.boss_id
    if L15_2 == L16_2 then
      L15_2 = L14_2.damage_taken
      if L15_2 then
        L15_2 = A0_2.assert
        L16_2 = L14_2.damage_taken
        L16_2 = L9_2 <= L16_2
        L17_2 = "boss_HP invalid"
        L18_2 = {}
        L18_2.field = "damage_taken"
        L18_2.expected = L9_2
        L19_2 = L14_2.damage_taken
        L18_2.log = L19_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

L5_1.verify_log_enemies = L6_1
return L5_1
