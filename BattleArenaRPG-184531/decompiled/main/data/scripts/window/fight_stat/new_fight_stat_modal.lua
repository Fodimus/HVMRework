local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.fight_stat.fight_stat_modal"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.fight_stat.popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.units_controller"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.player_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L3_1
L11_1 = L11_1(L12_1)
L11_1.name = "new_fight_stat"
L12_1 = {}
L12_1.pvp_arena = true
L12_1.pvp_duel = true
L12_1.spaceport = true
L12_1.tournament = true
L12_1.guild_boss = true
L12_1.bastion = true
L12_1.local_battle = true
L12_1.clanwar = true
L12_1.clanwar_boss = true
L12_1.eq_arena = true

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/fight_stat/new_window.layout"
  L2_2 = A1_2.soul_icon
  A0_2.soul_icon_name = L2_2
  L2_2 = A0_2.soul_icon_name
  if L2_2 then
    L2_2 = images
    L2_2 = L2_2.icons
    L3_2 = A0_2.soul_icon_name
    L2_2 = L2_2[L3_2]
    if L2_2 then
      goto lbl_19
    end
  end
  L2_2 = nil
  ::lbl_19::
  A0_2.soul_icon = L2_2
  L2_2 = {}
  A0_2.hero_units = L2_2
  L2_2 = {}
  A0_2.opponent_units = L2_2
  L2_2 = A1_2.log
  A0_2.log = L2_2
  L2_2 = assert
  L3_2 = A1_2.type
  L2_2 = L2_2(L3_2)
  A0_2.type = L2_2
  L2_2 = A1_2.my_log
  A0_2.my_log = L2_2
  A0_2.full_data = A1_2
  L2_2 = {}
  A0_2.units = L2_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = 0
  L5_2 = pairs
  L6_2 = A1_2.heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_1.units
    L10_2 = L10_2.by_id
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = {}
    L12_2 = L9_2.id
    L11_2.id = L12_2
    L12_2 = L9_2.stars
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.stars = L12_2
    L12_2 = L9_2.rank
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.rank = L12_2
    L12_2 = L9_2.level
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.level = L12_2
    L12_2 = L9_2.damage_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_done = L12_2
    L12_2 = L9_2.bonus_damage_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.bonus_damage_done = L12_2
    L12_2 = L9_2.damage_done_summoned
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_done_summoned = L12_2
    L12_2 = L9_2.damage_taken
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_taken = L12_2
    L12_2 = L9_2.heal_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.heal_done = L12_2
    L12_2 = L9_2.shield_taken
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.shield_taken = L12_2
    L12_2 = L9_2.wave_id
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.wave_id = L12_2
    L12_2 = L9_2.is_dead
    L11_2.is_dead = L12_2
    L12_2 = L9_2.unit_id
    L11_2.unit_id = L12_2
    L12_2 = L9_2.active_skin
    L11_2.active_skin = L12_2
    L12_2 = L10_2.unit_type
    L11_2.unit_type = L12_2
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.hero_units
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L2_2
    L14_2 = L11_2.damage_done
    L15_2 = L11_2.bonus_damage_done
    L14_2 = L14_2 + L15_2
    L15_2 = L11_2.damage_done_summoned
    L14_2 = L14_2 + L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L2_2 = L12_2
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L3_2
    L14_2 = L11_2.damage_taken
    L12_2 = L12_2(L13_2, L14_2)
    L3_2 = L12_2
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L4_2
    L14_2 = L11_2.heal_done
    L12_2 = L12_2(L13_2, L14_2)
    L4_2 = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.save_unit
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.is_boss
    L3_3 = A1_3.is_boss
    if L2_3 ~= L3_3 then
      L2_3 = A0_3.is_boss
      return L2_3
    else
      L2_3 = A0_3.unit_type
      L3_3 = L1_1.unit_type
      L3_3 = L3_3.pet
      if L2_3 ~= L3_3 then
        L2_3 = A1_3.unit_type
        L3_3 = L1_1.unit_type
        L3_3 = L3_3.pet
        if L2_3 ~= L3_3 then
          L2_3 = A0_3.unit_id
          L3_3 = A1_3.unit_id
          L2_3 = L2_3 < L3_3
          return L2_3
      end
      else
        L2_3 = A0_3.unit_type
        L3_3 = L1_1.unit_type
        L3_3 = L3_3.pet
        L2_3 = L2_3 == L3_3
        return L2_3
      end
    end
  end
  
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = A0_2.hero_units
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L5_2
    L3_3 = A0_3
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = pairs
  L7_2 = A1_2.enemies
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L9_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = {}
    L13_2 = L10_2.id
    L12_2.id = L13_2
    L13_2 = L10_2.stars
    if not L13_2 then
      L13_2 = 1
    end
    L12_2.stars = L13_2
    L13_2 = L10_2.rank
    if not L13_2 then
      L13_2 = 1
    end
    L12_2.rank = L13_2
    L13_2 = L10_2.level
    if not L13_2 then
      L13_2 = 1
    end
    L12_2.level = L13_2
    L13_2 = L10_2.damage_done
    if not L13_2 then
      L13_2 = 0
    end
    L12_2.damage_done = L13_2
    L13_2 = L10_2.bonus_damage_done
    if not L13_2 then
      L13_2 = 0
    end
    L12_2.bonus_damage_done = L13_2
    L13_2 = L10_2.damage_done_summoned
    if not L13_2 then
      L13_2 = 0
    end
    L12_2.damage_done_summoned = L13_2
    L13_2 = L10_2.damage_taken
    if not L13_2 then
      L13_2 = 0
    end
    L12_2.damage_taken = L13_2
    L13_2 = L10_2.heal_done
    if not L13_2 then
      L13_2 = 0
    end
    L12_2.heal_done = L13_2
    L13_2 = L10_2.shield_taken
    if not L13_2 then
      L13_2 = 0
    end
    L12_2.shield_taken = L13_2
    L13_2 = L10_2.wave_id
    if not L13_2 then
      L13_2 = 1
    end
    L12_2.wave_id = L13_2
    L13_2 = L10_2.is_dead
    if not L13_2 then
      L13_2 = L10_2.death_in_battle
    end
    L12_2.is_dead = L13_2
    L13_2 = L10_2.unit_id
    L12_2.unit_id = L13_2
    L13_2 = L10_2.active_skin
    L12_2.active_skin = L13_2
    L13_2 = L11_2.unit_type
    L12_2.unit_type = L13_2
    L13_2 = L10_2.is_boss
    L12_2.is_boss = L13_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.opponent_units
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = math
    L13_2 = L13_2.max
    L14_2 = L2_2
    L15_2 = L12_2.damage_done
    L16_2 = L12_2.bonus_damage_done
    L15_2 = L15_2 + L16_2
    L16_2 = L12_2.damage_done_summoned
    L15_2 = L15_2 + L16_2
    L13_2 = L13_2(L14_2, L15_2)
    L2_2 = L13_2
    L13_2 = math
    L13_2 = L13_2.max
    L14_2 = L3_2
    L15_2 = L12_2.damage_taken
    L13_2 = L13_2(L14_2, L15_2)
    L3_2 = L13_2
    L13_2 = math
    L13_2 = L13_2.max
    L14_2 = L4_2
    L15_2 = L12_2.heal_done
    L13_2 = L13_2(L14_2, L15_2)
    L4_2 = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.save_unit
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = A0_2.opponent_units
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.wave_id
    if L2_3 then
      L2_3 = A1_3.wave_id
      if L2_3 then
        L2_3 = A0_3.wave_id
        L3_3 = A1_3.wave_id
        if L2_3 == L3_3 then
          L2_3 = L5_2
          L3_3 = A0_3
          L4_3 = A1_3
          return L2_3(L3_3, L4_3)
        else
          L2_3 = A0_3.wave_id
          L3_3 = A1_3.wave_id
          L2_3 = L2_3 < L3_3
          return L2_3
        end
    end
    else
      L2_3 = L5_2
      L3_3 = A0_3
      L4_3 = A1_3
      return L2_3(L3_3, L4_3)
    end
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = pairs
  L7_2 = A0_2.hero_units
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L10_2.damage_done_max = L2_2
    L10_2.damage_taken_max = L3_2
    L10_2.heal_done_max = L4_2
  end
  L6_2 = pairs
  L7_2 = A0_2.opponent_units
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L10_2.damage_done_max = L2_2
    L10_2.damage_taken_max = L3_2
    L10_2.heal_done_max = L4_2
  end
  L6_2 = A1_2.hero_info
  if L6_2 then
    L6_2 = nil
    L7_2 = A1_2.hero_info
    L7_2 = L7_2.rating
    if L7_2 then
      L7_2 = A1_2.hero_info
      L7_2 = L7_2.rating
      L8_2 = A1_2.hero_info
      L8_2 = L8_2.start_rating
      L6_2 = L7_2 - L8_2
    end
    L7_2 = {}
    L7_2.is_opponent = false
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.skip_guild_name
    L7_2.skip_guild_name = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.stars
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.stars = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.name
    L7_2.name = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.guild_name
    if not L8_2 then
      L8_2 = A1_2.hero_info
      L8_2 = L8_2.squad_name
      if not L8_2 then
        L8_2 = ""
      end
    end
    L7_2.guild_name = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.rating
    L7_2.rating = L8_2
    L7_2.rating_diff = L6_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.league
    L7_2.league = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.vip_level
    L7_2.vip_level = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.level
    if not L8_2 then
      L8_2 = A1_2.hero_info
      L8_2 = L8_2.team_level
    end
    L7_2.level = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.avatar
    L7_2.avatar = L8_2
    L8_2 = A1_2.hero_info
    L8_2 = L8_2.uid
    L7_2.uid = L8_2
    A0_2.hero = L7_2
    L7_2 = A0_2.my_log
    if L7_2 then
      L7_2 = A0_2.hero
      L8_2 = A1_2.log
      L8_2 = L8_2.result
      L9_2 = L1_1.battle_result_code
      L9_2 = L9_2.win
      L8_2 = L8_2 == L9_2
      L7_2.win = L8_2
    else
      L7_2 = A0_2.hero
      L8_2 = A1_2.log
      L8_2 = L8_2.result
      L9_2 = L1_1.battle_result_code
      L9_2 = L9_2.lose
      L8_2 = L8_2 == L9_2
      L7_2.win = L8_2
    end
  end
  L6_2 = A1_2.enemy_info
  if L6_2 then
    L6_2 = nil
    L7_2 = A1_2.enemy_info
    L7_2 = L7_2.rating
    if L7_2 then
      L7_2 = A1_2.enemy_info
      L7_2 = L7_2.rating
      L8_2 = A1_2.enemy_info
      L8_2 = L8_2.start_rating
      L6_2 = L7_2 - L8_2
    end
    L7_2 = L10_1.get_name_or_banned_name
    L8_2 = A1_2.enemy_info
    L8_2 = L8_2.name
    L9_2 = false
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L10_1.get_guild_name_or_banned_name
    L9_2 = A1_2.enemy_info
    L9_2 = L9_2.guild_name
    if not L9_2 then
      L9_2 = A1_2.enemy_info
      L9_2 = L9_2.squad_name
    end
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L9_2.is_opponent = true
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.skip_guild_name
    L9_2.skip_guild_name = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.stars
    if not L10_2 then
      L10_2 = 0
    end
    L9_2.stars = L10_2
    L9_2.name = L7_2
    L10_2 = L8_2 or L10_2
    if not L8_2 then
      L10_2 = ""
    end
    L9_2.guild_name = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.rating
    L9_2.rating = L10_2
    L9_2.rating_diff = L6_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.league
    L9_2.league = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.vip_level
    L9_2.vip_level = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.level
    if not L10_2 then
      L10_2 = A1_2.enemy_info
      L10_2 = L10_2.team_level
      if not L10_2 then
        L10_2 = A1_2.hero_info
        L10_2 = L10_2.team_level
      end
    end
    L9_2.level = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.avatar
    L9_2.avatar = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.hide_guild_name
    L9_2.hide_guild_name = L10_2
    L10_2 = A1_2.enemy_info
    L10_2 = L10_2.uid
    L9_2.uid = L10_2
    A0_2.opponent = L9_2
    L9_2 = A0_2.my_log
    if L9_2 then
      L9_2 = A0_2.opponent
      L10_2 = A1_2.log
      L10_2 = L10_2.result
      L11_2 = L1_1.battle_result_code
      L11_2 = L11_2.lose
      L10_2 = L10_2 == L11_2
      L9_2.win = L10_2
    else
      L9_2 = A0_2.opponent
      L10_2 = A1_2.log
      L10_2 = L10_2.result
      L11_2 = L1_1.battle_result_code
      L11_2 = L11_2.win
      L10_2 = L10_2 == L11_2
      L9_2.win = L10_2
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.setup_kill_events
  L6_2(L7_2)
end

L11_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit_id
  if L2_2 then
    L2_2 = A0_2.units
    L3_2 = A1_2.unit_id
    L2_2 = L2_2[L3_2]
    if not L2_2 then
      goto lbl_18
    end
  end
  L2_2 = log
  L2_2 = L2_2.error
  L3_2 = "["
  L4_2 = A0_2.name
  L5_2 = "] unit is saved by id "
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = A1_2.unit_id
  L2_2(L3_2, L4_2)
  do return end
  ::lbl_18::
  L2_2 = A0_2.units
  L3_2 = A1_2.unit_id
  L2_2[L3_2] = A1_2
end

L11_1.save_unit = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  A0_2.kill_time = L1_2
  L1_2 = pairs
  L2_2 = A0_2.log
  L2_2 = L2_2.events
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.e
    if L6_2 then
      L6_2 = L5_2.e
      if L6_2 == "hkl" then
        L6_2 = L0_1.copy
        L7_2 = L5_2
        L6_2 = L6_2(L7_2)
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A0_2.kill_time
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
    end
    else
      L6_2 = A0_2.type
      if L6_2 == "expedition" then
        L6_2 = L5_2.e
        if L6_2 then
          L6_2 = L5_2.e
          if L6_2 == "mkl" then
            L7_2 = A0_2
            L6_2 = A0_2.is_initial_monster
            L8_2 = L5_2.m
            L6_2 = L6_2(L7_2, L8_2)
            if L6_2 then
              L6_2 = {}
              L7_2 = L5_2.e
              L6_2.e = L7_2
              L7_2 = L5_2.m
              L6_2.u = L7_2
              L7_2 = L5_2.k
              L6_2.k = L7_2
              L7_2 = L5_2.t
              L6_2.t = L7_2
              L7_2 = table
              L7_2 = L7_2.insert
              L8_2 = A0_2.kill_time
              L9_2 = L6_2
              L7_2(L8_2, L9_2)
            end
          end
        end
      end
    end
  end
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2.kill_time
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.t
    L3_3 = A1_3.t
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L1_2(L2_2, L3_2)
end

L11_1.setup_kill_events = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.info_popup = L1_2
  L1_2 = A0_2.info_popup
  L1_2 = L1_2.widget
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "descr"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.setProperty
  L4_2 = "FontName"
  L5_2 = "ng_main_12"
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = L1_2
  L2_2 = L1_2.setProperty
  L4_2 = "WordWrap"
  L5_2 = "false"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L5_1
  L3_2 = A0_2.root
  L2_2 = L2_2(L3_2)
  A0_2.killing_popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_killing_panel
  L2_2(L3_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_units
  L3_2 = A0_2.hero_units
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "ui/fight_stat/new_hero_cell.layout"
  L6_2 = nil
  L7_2 = "ui/fight_stat/new_pet_cell.layout"
  L8_2 = "ui/fight_stat/new_titan_cell.layout"
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_units
  L3_2 = A0_2.opponent_units
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "ui/fight_stat/new_hero_cell.layout"
  L6_2 = nil
  L7_2 = "ui/fight_stat/new_pet_cell.layout"
  L8_2 = "ui/fight_stat/new_titan_cell.layout"
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
end

L11_1.setup_units_block = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.info_popup
  if L3_2 then
    L3_2 = A0_2.info_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L11_1.show_popup = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L8_2 = A2_2
  L7_2 = A2_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = 3
  L8_2 = 15
  L9_2 = nil
  L10_2 = ipairs
  L11_2 = A1_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = MyGUI
    L15_2 = L15_2.LayoutManager
    L15_2 = L15_2.getInstancePtr
    L15_2 = L15_2()
    L16_2 = L15_2
    L15_2 = L15_2.loadLayout
    L17_2 = L7_1.choose_layout
    L18_2 = L14_2
    L19_2 = A3_2
    L20_2 = A5_2
    L21_2 = A6_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = ""
    L19_2 = A2_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = L15_2[1]
    L9_2 = L15_2.width
    L16_2 = L15_2.height
    L16_2 = L16_2 + 2
    L17_2 = L15_2.position
    L17_2.left = 0
    L18_2 = L13_2 - 1
    L18_2 = L16_2 * L18_2
    L18_2 = 4 + L18_2
    L19_2 = L14_2.wave_id
    L19_2 = L19_2 - 1
    L19_2 = L19_2 * L8_2
    L18_2 = L18_2 + L19_2
    L17_2.top = L18_2
    L15_2.position = L17_2
    L7_2 = L7_2 + L16_2
    L18_2 = log
    L18_2 = L18_2.debug
    L19_2 = "fight_stat:fill_units"
    L20_2 = L0_1.tostringf
    L21_2 = L14_2
    L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L20_2(L21_2)
    L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
    L19_2 = L15_2
    L18_2 = L15_2.findWidget
    L20_2 = "damage_done"
    L18_2 = L18_2(L19_2, L20_2)
    L20_2 = L15_2
    L19_2 = L15_2.findWidget
    L21_2 = "damage_taken"
    L19_2 = L19_2(L20_2, L21_2)
    L21_2 = L15_2
    L20_2 = L15_2.findWidget
    L22_2 = "heal_done"
    L20_2 = L20_2(L21_2, L22_2)
    if L18_2 then
      L21_2 = L14_2.damage_done
      L22_2 = L14_2.damage_done_summoned
      L21_2 = L21_2 + L22_2
      L23_2 = L18_2
      L22_2 = L18_2.eventMouseButtonClick
      
      function L24_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
        L1_3 = "new_fight_stat.info_popup.damage_done"
        L2_3 = L14_2.unit_type
        L3_3 = L1_1.unit_type
        L3_3 = L3_3.pet
        if L2_3 == L3_3 then
          L1_3 = "new_fight_stat.info_popup.pet_damage_done"
        else
          L2_3 = L14_2.unit_type
          L3_3 = L1_1.unit_type
          L3_3 = L3_3.titan
          if L2_3 == L3_3 then
            L1_3 = "new_fight_stat.info_popup.titan_damage_done"
          end
        end
        L2_3 = TRSTR
        L2_3 = L2_3[L1_3]
        L3_3 = "\n"
        L4_3 = L2_1.int_to_string
        L5_3 = L14_2.damage_done
        L4_3 = L4_3(L5_3)
        L2_3 = L2_3 .. L3_3 .. L4_3
        L3_3 = L14_2.bonus_damage_done
        if 0 < L3_3 then
          L3_3 = L2_3
          L4_3 = "#ffe21d + #ffffff"
          L5_3 = TRSTR
          L5_3 = L5_3.icon_bonus_atk
          L6_3 = "#ffe21d"
          L7_3 = L2_1.int_to_string
          L8_3 = L14_2.bonus_damage_done
          L7_3 = L7_3(L8_3)
          L2_3 = L3_3 .. L4_3 .. L5_3 .. L6_3 .. L7_3
        end
        L3_3 = L14_2.damage_done_summoned
        if 0 < L3_3 then
          L3_3 = L2_3
          L4_3 = "\n"
          L5_3 = "#ffffff"
          L6_3 = TRSTR
          L6_3 = L6_3["new_fight_stat.info_popup.summon_damage"]
          L7_3 = "\n"
          L8_3 = L2_1.int_to_string
          L9_3 = L14_2.damage_done_summoned
          L8_3 = L8_3(L9_3)
          L2_3 = L3_3 .. L4_3 .. L5_3 .. L6_3 .. L7_3 .. L8_3
        end
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.show_popup
        L5_3 = A0_3
        L6_3 = L2_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L22_2(L23_2, L24_2)
      L23_2 = L18_2
      L22_2 = L18_2.isTypeOf
      L24_2 = "ProgressBar"
      L22_2 = L22_2(L23_2, L24_2)
      if L22_2 then
        L22_2 = L14_2.damage_done_max
        L18_2.progressRange = L22_2
        L18_2.progressPosition = L21_2
      else
        L22_2 = 0
        L23_2 = 0
        if not (0 < L21_2) then
          L24_2 = L14_2.bonus_damage_done
          if not (0 < L24_2) then
            goto lbl_92
          end
        end
        L24_2 = L14_2.bonus_damage_done
        L24_2 = L21_2 + L24_2
        L25_2 = L14_2.damage_done_max
        L22_2 = L24_2 / L25_2
        L25_2 = 100 * L21_2
        L23_2 = L25_2 / L24_2
        L25_2 = L14_2.bonus_damage_done
        if 0 < L25_2 and 95 < L23_2 then
          L23_2 = 95
        end
        ::lbl_92::
        L24_2 = {}
        L24_2.widget = L18_2
        L25_2 = L18_2.width
        L25_2 = L25_2 * L22_2
        L24_2.length = L25_2
        L24_2.total_progress = L23_2
        L24_2.old_progress = 100
        L25_2 = L10_1.setup_progress_overlay_widget
        L26_2 = L24_2
        L25_2(L26_2)
        L25_2 = L14_2.damage_done_summoned
        if 0 < L25_2 then
          L26_2 = L18_2
          L25_2 = L18_2.findWidget
          L27_2 = "summon_progress"
          L25_2 = L25_2(L26_2, L27_2)
          if L25_2 then
            L25_2.visible = true
            L27_2 = L18_2
            L26_2 = L18_2.findWidget
            L28_2 = "full_progress"
            L26_2 = L26_2(L27_2, L28_2)
            L27_2 = L14_2.damage_done_summoned
            L27_2 = L27_2 / L21_2
            L28_2 = math
            L28_2 = L28_2.floor
            L29_2 = L26_2.width
            L30_2 = 1 - L27_2
            L29_2 = L29_2 * L30_2
            L28_2 = L28_2(L29_2)
            L29_2 = L26_2.width
            L29_2 = L29_2 - L28_2
            L30_2 = MyGUI
            L30_2 = L30_2.IntSize
            L31_2 = L29_2
            L32_2 = L25_2.height
            L30_2 = L30_2(L31_2, L32_2)
            L25_2.size = L30_2
            L30_2 = MyGUI
            L30_2 = L30_2.IntPoint
            L31_2 = L28_2
            L32_2 = 0
            L30_2 = L30_2(L31_2, L32_2)
            L25_2.position = L30_2
          end
        end
      end
      L23_2 = L15_2
      L22_2 = L15_2.findWidget
      L24_2 = "damage_done_label"
      L22_2 = L22_2(L23_2, L24_2)
      L23_2 = L2_1.int_to_string
      L24_2 = L14_2.bonus_damage_done
      L24_2 = L21_2 + L24_2
      L23_2 = L23_2(L24_2)
      L22_2.caption = L23_2
    end
    if L19_2 then
      L22_2 = L19_2
      L21_2 = L19_2.eventMouseButtonClick
      
      function L23_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = "new_fight_stat.info_popup.damage_taken"
        L2_3 = L14_2.unit_type
        L3_3 = L1_1.unit_type
        L3_3 = L3_3.titan
        if L2_3 == L3_3 then
          L1_3 = "new_fight_stat.info_popup.titan_damage_taken"
        end
        L2_3 = TRSTR
        L2_3 = L2_3[L1_3]
        L3_3 = "\n"
        L4_3 = L14_2.damage_taken
        L2_3 = L2_3 .. L3_3 .. L4_3
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.show_popup
        L5_3 = A0_3
        L6_3 = L2_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L21_2(L22_2, L23_2)
      L21_2 = L14_2.damage_taken_max
      L19_2.progressRange = L21_2
      L21_2 = L14_2.damage_taken
      L19_2.progressPosition = L21_2
      L22_2 = L15_2
      L21_2 = L15_2.findWidget
      L23_2 = "damage_taken_label"
      L21_2 = L21_2(L22_2, L23_2)
      L22_2 = L2_1.int_to_string
      L23_2 = L14_2.damage_taken
      L22_2 = L22_2(L23_2)
      L21_2.caption = L22_2
    end
    if L20_2 then
      L21_2 = L14_2.unit_type
      L22_2 = L1_1.unit_type
      L22_2 = L22_2.pet
      L21_2 = L21_2 == L22_2
      if L21_2 then
        L22_2 = L14_2.shield_taken
        if L22_2 then
          goto lbl_175
        end
      end
      L22_2 = 0
      ::lbl_175::
      L23_2 = L14_2.heal_done
      L23_2 = L23_2 + L22_2
      L25_2 = L20_2
      L24_2 = L20_2.eventMouseButtonClick
      
      function L26_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = "new_fight_stat.info_popup.heal_done"
        L2_3 = L14_2.unit_type
        L3_3 = L1_1.unit_type
        L3_3 = L3_3.pet
        if L2_3 == L3_3 then
          L1_3 = "new_fight_stat.info_popup.pet_heal_done"
        else
          L2_3 = L14_2.unit_type
          L3_3 = L1_1.unit_type
          L3_3 = L3_3.titan
          if L2_3 == L3_3 then
            L1_3 = "new_fight_stat.info_popup.titan_heal_done"
          end
        end
        L2_3 = TRSTR
        L2_3 = L2_3[L1_3]
        L3_3 = "\n"
        L4_3 = L23_2
        L2_3 = L2_3 .. L3_3 .. L4_3
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.show_popup
        L5_3 = A0_3
        L6_3 = L2_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L24_2(L25_2, L26_2)
      L24_2 = L14_2.heal_done_max
      L24_2 = L24_2 + L22_2
      L20_2.progressRange = L24_2
      L20_2.progressPosition = L23_2
      L25_2 = L15_2
      L24_2 = L15_2.findWidget
      L26_2 = "heal_done_label"
      L24_2 = L24_2(L25_2, L26_2)
      L25_2 = L2_1.int_to_string
      L26_2 = L23_2
      L25_2 = L25_2(L26_2)
      L24_2.caption = L25_2
    end
    L22_2 = L15_2
    L21_2 = L15_2.findWidget
    L23_2 = "hero_cell"
    L21_2 = L21_2(L22_2, L23_2)
    L23_2 = L21_2
    L22_2 = L21_2.findSkinWidget
    L24_2 = "hero"
    L22_2 = L22_2(L23_2, L24_2)
    L23_2 = L7_1.fill_layout
    L24_2 = L22_2
    L25_2 = L14_2
    L26_2 = {}
    L26_2.mirror = A4_2
    L23_2(L24_2, L25_2, L26_2)
    L23_2 = L14_2.is_dead
    if L23_2 then
      L24_2 = L22_2
      L23_2 = L22_2.findWidget
      L25_2 = "hero_icon"
      L23_2 = L23_2(L24_2, L25_2)
      if not L23_2 then
        L24_2 = L22_2
        L23_2 = L22_2.findSkinWidget
        L25_2 = "hero_icon"
        L23_2 = L23_2(L24_2, L25_2)
      end
      L25_2 = L23_2
      L24_2 = L23_2.findSkinWidget
      L26_2 = "hero_frame"
      L24_2 = L24_2(L25_2, L26_2)
      L25_2 = "#555555"
      L26_2 = L14_2.unit_type
      L27_2 = L1_1.unit_type
      L27_2 = L27_2.titan
      if L26_2 ~= L27_2 then
        L26_2 = L6_1.rank_to_color
        L27_2 = L14_2.rank
        L26_2 = L26_2(L27_2)
        if L26_2 then
          goto lbl_232
        end
      end
      L26_2 = L6_1.titan_rank_to_color
      L27_2 = L14_2.rank
      L26_2 = L26_2(L27_2)
      ::lbl_232::
      L27_2 = shaders
      L27_2 = L27_2.grayscaled
      L23_2.shader = L27_2
      L23_2.colour = L25_2
      L24_2.colour = L26_2
      L28_2 = L21_2
      L27_2 = L21_2.findSkinWidget
      L29_2 = "soul"
      L27_2 = L27_2(L28_2, L29_2)
      L28_2 = L14_2.unit_type
      L29_2 = L1_1.unit_type
      L29_2 = L29_2.pet
      L28_2 = L28_2 ~= L29_2
      L27_2.visible = L28_2
      L27_2 = A0_2.soul_icon
      if L27_2 then
        L28_2 = L21_2
        L27_2 = L21_2.findSkinWidget
        L29_2 = "soul"
        L27_2 = L27_2(L28_2, L29_2)
        L28_2 = A0_2.soul_icon
        L27_2.image = L28_2
      end
    else
      L24_2 = L21_2
      L23_2 = L21_2.findSkinWidget
      L25_2 = "soul"
      L23_2 = L23_2(L24_2, L25_2)
      L23_2.visible = false
    end
    L24_2 = A0_2
    L23_2 = A0_2.calk_unit_killings
    L25_2 = L14_2
    L23_2 = L23_2(L24_2, L25_2)
    L25_2 = L15_2
    L24_2 = L15_2.findWidget
    L26_2 = "killings"
    L24_2 = L24_2(L25_2, L26_2)
    if 0 < L23_2 then
      L24_2.visible = true
      L25_2 = A0_2.soul_icon_name
      if not L25_2 then
        L25_2 = "soul"
      end
      L26_2 = L23_2
      L27_2 = "x"
      L28_2 = TRSTR
      L29_2 = "icon_"
      L30_2 = L25_2
      L29_2 = L29_2 .. L30_2
      L28_2 = L28_2[L29_2]
      L26_2 = L26_2 .. L27_2 .. L28_2
      L24_2.caption = L26_2
    else
      L24_2.visible = false
    end
  end
  L10_2 = #A1_2
  L10_2 = A1_2[L10_2]
  L10_2 = L10_2.wave_id
  L10_2 = L10_2 - 1
  L10_2 = L10_2 * L8_2
  L7_2 = L7_2 + L10_2
  L10_2 = A2_2.canvasSize
  L10_2.width = L9_2
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = A2_2.contentSize
  L12_2 = L12_2.height
  L13_2 = L7_2
  L14_2 = A2_2.height
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L10_2.height = L11_2
  A2_2.canvasSize = L10_2
end

L11_1.fill_units = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = pairs
  L4_2 = A0_2.kill_time
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.k
    if L8_2 then
      L8_2 = L7_2.k
      L9_2 = A1_2.unit_id
      if L8_2 == L9_2 then
        L2_2 = L2_2 + 1
      end
    end
  end
  return L2_2
end

L11_1.calk_unit_killings = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "kill_time_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = next
  L3_2 = A0_2.kill_time
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L1_2.visible = false
    return
  end
  L1_2.visible = true
  L2_2 = 14
  L3_2 = A0_2.kill_time
  L4_2 = A0_2.kill_time
  L4_2 = #L4_2
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.t
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "kill_time_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L5_2 = L4_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 - 10
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = A0_2.kill_time
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = math
    L13_2 = L13_2.floor
    L14_2 = L11_2.t
    L14_2 = L14_2 / L3_2
    L14_2 = L14_2 * L5_2
    L13_2 = L13_2(L14_2)
    L14_2 = L10_2 - 1
    L14_2 = L6_2[L14_2]
    if not L14_2 then
      L14_2 = 0
    end
    L14_2 = L14_2 + L2_2
    L12_2 = L12_2(L13_2, L14_2)
    L6_2[L10_2] = L12_2
  end
  L7_2 = 1
  L8_2 = #L6_2
  L8_2 = L6_2[L8_2]
  if L5_2 < L8_2 then
    L7_2 = L5_2 / L8_2
  end
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = L4_2
    L14_2 = L4_2.createWidget
    L16_2 = "ImageWidget"
    L17_2 = "ng_common_image_skin"
    L18_2 = MyGUI
    L18_2 = L18_2.IntCoord
    L19_2 = L13_2 * L7_2
    L20_2 = 20
    L21_2 = 7
    L22_2 = 8
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
    L19_2 = MyGUI
    L19_2 = L19_2.Align
    L19_2 = L19_2()
    L20_2 = ""
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    L15_2 = images
    L15_2 = L15_2.icons
    L15_2 = L15_2.fight_stat
    L15_2 = L15_2.progress_bar_point
    L14_2.image = L15_2
    L15_2 = A0_2.kill_time
    L15_2 = L15_2[L12_2]
    if L15_2 then
      L16_2 = L15_2.u
      if L16_2 then
        L17_2 = A0_2
        L16_2 = A0_2.is_my_unit
        L18_2 = L15_2.u
        L16_2 = L16_2(L17_2, L18_2)
        if L16_2 then
          L16_2 = 1
          if L16_2 then
            goto lbl_99
          end
        end
        L16_2 = 23
        ::lbl_99::
        L17_2 = 2
        L19_2 = L4_2
        L18_2 = L4_2.createWidget
        L20_2 = "ImageWidget"
        L21_2 = "ng_common_image_skin"
        L22_2 = MyGUI
        L22_2 = L22_2.IntCoord
        L23_2 = L13_2 * L7_2
        L23_2 = L23_2 - L17_2
        L24_2 = L16_2 + 6
        L25_2 = 11
        L26_2 = 11
        L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
        L23_2 = MyGUI
        L23_2 = L23_2.Align
        L23_2 = L23_2()
        L24_2 = ""
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
        L19_2 = A0_2.soul_icon
        if not L19_2 then
          L19_2 = images
          L19_2 = L19_2.icons
          L19_2 = L19_2.soul
        end
        L18_2.image = L19_2
        L20_2 = L18_2
        L19_2 = L18_2.eventMouseButtonClick
        
        function L21_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_kill_popup
          L3_3 = A0_3
          L4_3 = L15_2
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L19_2(L20_2, L21_2)
        L20_2 = L14_2
        L19_2 = L14_2.eventMouseButtonClick
        
        function L21_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_kill_popup
          L3_3 = A0_3
          L4_3 = L15_2
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L19_2(L20_2, L21_2)
      end
    end
  end
end

L11_1.setup_killing_panel = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.my_log
  if L2_2 then
    L2_2 = A0_2.hero_units
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = A0_2.opponent_units
  ::lbl_12::
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.unit_id
    if L8_2 then
      L8_2 = L7_2.unit_id
      if L8_2 == A1_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L11_1.is_my_unit = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.opponent_units
  if not L2_2 then
    L2_2 = A0_2.hero_units
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.unit_id
    if L8_2 then
      L8_2 = L7_2.unit_id
      if L8_2 == A1_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L11_1.is_initial_monster = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.units
  L4_2 = A2_2.u
  L3_2 = L3_2[L4_2]
  L4_2 = A2_2.k
  if L4_2 then
    L4_2 = A0_2.units
    L5_2 = A2_2.k
    L4_2 = L4_2[L5_2]
  end
  L5_2 = {}
  L5_2.hero = L3_2
  L5_2.killer = L4_2
  L7_2 = A0_2
  L6_2 = A0_2.is_my_unit
  L8_2 = A2_2.u
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_my = L6_2
  L6_2 = A0_2.soul_icon
  L5_2.soul_icon = L6_2
  L6_2 = A0_2.killing_popup
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L11_1.show_kill_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info_popup
  if L1_2 then
    L1_2 = A0_2.info_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.name
  L4_2.caption = L5_2
  L5_2 = A1_2.team_level
  if not L5_2 then
    L5_2 = A1_2.level
    if not L5_2 then
      L5_2 = A1_2.user_level
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.findSkinWidget
  L8_2 = "_level"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = tostring
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "guild_name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.skip_guild_name
  if L7_2 and L6_2 then
    L6_2.visible = false
    L7_2 = {}
    L8_2 = L4_2.position
    L8_2 = L8_2.left
    L9_2 = L4_2.position
    L9_2 = L9_2.top
    L10_2 = L6_2.height
    L10_2 = L10_2 * 0.5
    L9_2 = L9_2 + L10_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
  else
    L7_2 = L8_1.setup_guild_name
    L8_2 = L6_2
    L9_2 = A1_2.guild_name
    if not L9_2 then
      L9_2 = A1_2.squad_name
    end
    L7_2(L8_2, L9_2)
  end
  L7_2 = A1_2.win
  if not L7_2 then
    A2_2.colour = "#307192"
    L8_2 = A0_2
    L7_2 = A0_2.findWidget
    L9_2 = "win"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  end
  if A3_2 then
    L8_2 = A0_2
    L7_2 = A0_2.findWidget
    L9_2 = "power"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2.icon_power
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = A3_2 + 0.5
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 .. L9_2
    L7_2.caption = L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.updateChilds
  L7_2(L8_2)
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.hero
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "players_place"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/fight_stat/user_player_cell.layout"
    L5_2 = ""
    L6_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L3_2 = A0_2.my_log
    if L3_2 then
      L3_2 = A0_2.log
      L3_2 = L3_2.player_power
      if L3_2 then
        goto lbl_28
      end
    end
    L3_2 = A0_2.log
    L3_2 = L3_2.enemy_power
    ::lbl_28::
    L4_2 = L13_1
    L5_2 = L2_2
    L6_2 = A0_2.hero
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "player_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "player_label_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  end
  L1_2 = A0_2.opponent
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "opponent_place"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/fight_stat/opponent_player_cell.layout"
    L5_2 = ""
    L6_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L3_2 = A0_2.my_log
    if L3_2 then
      L3_2 = A0_2.log
      L3_2 = L3_2.enemy_power
      if L3_2 then
        goto lbl_70
      end
    end
    L3_2 = A0_2.log
    L3_2 = L3_2.player_power
    ::lbl_70::
    L4_2 = L13_1
    L5_2 = L2_2
    L6_2 = A0_2.opponent
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "opponent_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = A0_2.opponent
    L4_2 = L4_2.hide_guild_name
    if L4_2 then
      L5_2 = L2_2
      L4_2 = L2_2.findWidget
      L6_2 = "guild_name"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.visible = false
      L5_2 = L2_2
      L4_2 = L2_2.findWidget
      L6_2 = "hero_name"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = MyGUI
      L5_2 = L5_2.IntSize
      L6_2 = 60
      L7_2 = 20
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.size = L5_2
    end
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "opponent_label_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  end
  L1_2 = A0_2.type
  L1_2 = L12_1[L1_2]
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "replay"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.log
    L2_2 = L2_2 ~= nil
    L1_2.visible = L2_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "share"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "replay"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "share"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  end
end

L11_1.setup_head_and_bnt = L14_1
return L11_1
