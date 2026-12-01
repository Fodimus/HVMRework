local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.pvp_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.unit"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L5_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = L0_1.merge
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = {}
  end
  L8_2 = {}
  L8_2.estimate_rank = false
  L8_2.estimate_skill = false
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.will_cast_manual_skill = false
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.amount
  L3_2 = A1_2.source
  L4_2 = 0
  if L3_2 then
    L5_2 = L3_2.def
    L5_2 = L5_2.unit_type
    L6_2 = L4_1.unit_type
    L6_2 = L6_2.pet
    if L5_2 ~= L6_2 then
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
              L10_2 = A0_2.config
              L10_2 = L10_2.positive_mod
              if not L10_2 then
                L10_2 = 0
              end
              L10_2 = L10_2 / 100
              L4_2 = L4_2 + L10_2
            end
            L10_2 = A0_2.config
            L10_2 = L10_2.negative_tag
            if L9_2 == L10_2 then
              L10_2 = A0_2.config
              L10_2 = L10_2.negative_mod
              if not L10_2 then
                L10_2 = 0
              end
              L10_2 = L10_2 / 100
              L4_2 = L4_2 - L10_2
            end
          end
        end
      end
    end
  end
  L5_2 = L2_2 * L4_2
  L2_2 = L2_2 + L5_2
  L5_2 = L6_1.baseclass
  L5_2 = L5_2.take_damage
  L6_2 = A0_2
  L7_2 = L0_1.wraptable
  L8_2 = A1_2
  L9_2 = {}
  L9_2.amount = L2_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
  return L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L6_1.take_damage = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A3_2 then
    L5_2 = A3_2.def
    L5_2 = L5_2.unit_type
    L6_2 = L4_1.unit_type
    L6_2 = L6_2.pet
    if L5_2 ~= L6_2 and not A4_2 then
      L5_2 = 0
      L6_2 = ipairs
      L7_2 = A3_2.def
      L7_2 = L7_2.tags
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = A0_2.config
        L11_2 = L11_2.positive_tag
        if L10_2 == L11_2 then
          L11_2 = A0_2.config
          L11_2 = L11_2.positive_mod
          if not L11_2 then
            L11_2 = 0
          end
          L11_2 = L11_2 / 100
          L5_2 = L5_2 + L11_2
        end
        L11_2 = A0_2.config
        L11_2 = L11_2.negative_tag
        if L10_2 == L11_2 then
          L11_2 = A0_2.config
          L11_2 = L11_2.negative_mod
          if not L11_2 then
            L11_2 = 0
          end
          L11_2 = L11_2 / 100
          L5_2 = L5_2 - L11_2
        end
      end
      L6_2 = A1_2 * L5_2
      A1_2 = A1_2 + L6_2
    end
  end
  L5_2 = L6_1.baseclass
  L5_2 = L5_2.take_heal
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L6_1.take_heal = L7_1
L7_1 = L0_1.class
L8_1 = L5_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = L0_1.merge
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = {}
  end
  L8_2 = {}
  L8_2.estimate_rank = false
  L8_2.estimate_skill = false
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.will_cast_manual_skill = true
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.amount
  L3_2 = A1_2.source
  L4_2 = 0
  if L3_2 then
    L5_2 = L3_2.def
    L5_2 = L5_2.unit_type
    L6_2 = L4_1.unit_type
    L6_2 = L6_2.pet
    if L5_2 ~= L6_2 then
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
              L10_2 = A0_2.config
              L10_2 = L10_2.positive_mod
              if not L10_2 then
                L10_2 = 0
              end
              L10_2 = L10_2 / 100
              L4_2 = L4_2 + L10_2
            end
            L10_2 = A0_2.config
            L10_2 = L10_2.negative_tag
            if L9_2 == L10_2 then
              L10_2 = A0_2.config
              L10_2 = L10_2.negative_mod
              if not L10_2 then
                L10_2 = 0
              end
              L10_2 = L10_2 / 100
              L4_2 = L4_2 - L10_2
            end
          end
        end
      end
    end
  end
  L5_2 = L2_2 * L4_2
  L2_2 = L2_2 + L5_2
  L5_2 = L7_1.baseclass
  L5_2 = L5_2.take_damage
  L6_2 = A0_2
  L7_2 = L0_1.wraptable
  L8_2 = A1_2
  L9_2 = {}
  L9_2.amount = L2_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
  return L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L7_1.take_damage = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A3_2 then
    L5_2 = A3_2.def
    L5_2 = L5_2.unit_type
    L6_2 = L4_1.unit_type
    L6_2 = L6_2.pet
    if L5_2 ~= L6_2 and not A4_2 then
      L5_2 = 0
      L6_2 = ipairs
      L7_2 = A3_2.def
      L7_2 = L7_2.tags
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = A0_2.config
        L11_2 = L11_2.positive_tag
        if L10_2 == L11_2 then
          L11_2 = A0_2.config
          L11_2 = L11_2.positive_mod
          if not L11_2 then
            L11_2 = 0
          end
          L11_2 = L11_2 / 100
          L5_2 = L5_2 + L11_2
        end
        L11_2 = A0_2.config
        L11_2 = L11_2.negative_tag
        if L10_2 == L11_2 then
          L11_2 = A0_2.config
          L11_2 = L11_2.negative_mod
          if not L11_2 then
            L11_2 = 0
          end
          L11_2 = L11_2 / 100
          L5_2 = L5_2 - L11_2
        end
      end
      L6_2 = A1_2 * L5_2
      A1_2 = A1_2 + L6_2
    end
  end
  L5_2 = L7_1.baseclass
  L5_2 = L5_2.take_heal
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L7_1.take_heal = L8_1
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.pvp_arena_battle"
L9_1 = L9_1(L10_1)
L9_1 = L9_1.on_unit_die
L8_1.on_unit_die = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.seed
  L4_2 = A2_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.started_at
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L8_1
  L6_2 = L3_1
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.random_seed = L3_2
  L6_2 = A1_2.started_at
  L5_2.start_time = L6_2
  L6_2 = tonumber
  L7_2 = A1_2.key
  L6_2 = L6_2(L7_2)
  L5_2.battle_num = L6_2
  L5_2.enemy_souls = 0
  L5_2.player_souls = 0
  L6_2 = A2_2.model
  L6_2 = L6_2.tournament
  L6_2 = L6_2.get_tags_info
  L7_2 = A1_2.started_at
  L6_2 = L6_2(L7_2)
  L5_2.tags_config = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.load_battle_options
  L9_2 = L5_2
  L8_2 = L5_2.load_user_battle_options
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.init_left_camp
  L8_2 = A2_2.model
  L8_2 = L8_2.tournament
  L9_2 = L8_2
  L8_2 = L8_2.get_heroes
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = L5_2
  L6_2 = L5_2.init_right_camp
  L8_2 = A0_2
  L6_2(L7_2, L8_2)
  return L5_2
end

L8_1.create = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L4_1.camp
  L3_2 = L3_2.left
  A0_2.player_camp = L3_2
  L3_2 = L4_1.camp
  L3_2 = L3_2.right
  A0_2.enemy_camp = L3_2
  L3_2 = L2_1.tournament_settings
  L3_2 = L3_2.battle_time
  A0_2.time = L3_2
  A0_2.league = A2_2
  L3_2 = L2_1.pvp_arena_leagues
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L3_2 = L3_2.mp_bonus
  if not L3_2 then
    L3_2 = 1
  end
  A0_2.mp_bonus = L3_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L2_1.tournament_settings
  L3_2 = L3_2.battle_time
  L4_2 = A0_2.time
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L1_2.battle_time = L2_2
  L2_2 = A0_2.player_souls
  L1_2.player_souls = L2_2
  L2_2 = A0_2.league
  L1_2.league = L2_2
  L2_2 = A0_2.tags_config
  L1_2.tags_config = L2_2
  return L1_2
end

L8_1.get_log = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "TournamentBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L1_2 = L8_1
  L2_2 = L3_1
  L3_2 = A0_2.seed
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.league
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.restore_log = A0_2
  L2_2 = A0_2.enemies
  L1_2.enemies = L2_2
  L1_2.enemy_souls = 0
  L1_2.player_souls = 0
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = A0_2.tags_config
  if not L2_2 then
    L2_2 = {}
  end
  L1_2.tags_config = L2_2
  L2_2 = A0_2.heroes_battle_options
  if not L2_2 then
    L2_2 = {}
  end
  L1_2.heroes_battle_options = L2_2
  L2_2 = A0_2.enemies_battle_options
  if not L2_2 then
    L2_2 = {}
  end
  L1_2.enemies_battle_options = L2_2
  L2_2 = L0_1.copy
  L3_2 = A0_2.heroes
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.copy
  L4_2 = A0_2.enemies
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2.hp_percent = nil
    L8_2.mp_percent = nil
    L8_2.is_dead = nil
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2.hp_percent = nil
    L8_2.mp_percent = nil
    L8_2.is_dead = nil
  end
  L5_2 = L1_2
  L4_2 = L1_2.init_left_camp
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.init_right_camp
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.restore_events
  L6_2 = A0_2.events
  L4_2(L5_2, L6_2)
  return L1_2
end

L8_1.from_log = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.pvp_arena_leagues
  L1_2 = L1_2.by_id
  L2_2 = A0_2.league
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.pvp_arena_hp_mod
  if not L1_2 then
    L1_2 = 1
  end
  return L1_2
end

L8_1.get_pvp_hp_mod = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pvp_hp_mod
  L2_2 = L2_2(L3_2)
  L3_2 = L7_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  L6_2 = A0_2.tags_config
  L6_2 = L6_2.positive_tag
  L5_2.positive_tag = L6_2
  L6_2 = A0_2.tags_config
  L6_2 = L6_2.negative_tag
  L5_2.negative_tag = L6_2
  L6_2 = A0_2.tags_config
  L6_2 = L6_2.positive_mod
  L5_2.positive_mod = L6_2
  L6_2 = A0_2.tags_config
  L6_2 = L6_2.negative_mod
  L5_2.negative_mod = L6_2
  return L3_2(L4_2, L5_2)
end

L8_1.create_right_unit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pvp_hp_mod
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  L6_2 = A0_2.tags_config
  L6_2 = L6_2.positive_tag
  L5_2.positive_tag = L6_2
  L6_2 = A0_2.tags_config
  L6_2 = L6_2.negative_tag
  L5_2.negative_tag = L6_2
  L6_2 = A0_2.tags_config
  L6_2 = L6_2.positive_mod
  L5_2.positive_mod = L6_2
  L6_2 = A0_2.tags_config
  L6_2 = L6_2.negative_mod
  L5_2.negative_mod = L6_2
  return L3_2(L4_2, L5_2)
end

L8_1.create_left_unit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.timeout
  if A1_2 == L2_2 then
    L2_2 = A0_2.player_souls
    L3_2 = A0_2.enemy_souls
    if L2_2 > L3_2 then
      L2_2 = L4_1.battle_result_code
      A1_2 = L2_2.win
    else
      L2_2 = A0_2.player_souls
      L3_2 = A0_2.enemy_souls
      if L2_2 < L3_2 then
        L2_2 = L4_1.battle_result_code
        A1_2 = L2_2.lose
      end
    end
  end
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.end_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.end_battle = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_heroes = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.init_left_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.init_left_camp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_enemies = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.init_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.init_right_camp = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.active_relic
  if L1_2 then
    return
  end
  L1_2 = A0_2.alive_camps
  L2_2 = L4_1.camp_mod
  L2_2 = L2_2.both
  L1_2 = L1_2[L2_2]
  L1_2 = #L1_2
  if L1_2 == 0 then
    L2_2 = A0_2
    L1_2 = A0_2.end_battle
    L3_2 = L4_1.battle_result_code
    L3_2 = L3_2.draw
    L1_2(L2_2, L3_2)
  else
    L1_2 = L8_1.baseclass
    L1_2 = L1_2.process_end_conditions
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L8_1.process_end_conditions = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L4_1.battle_state
  L2_2 = L2_2.finish
  if L1_2 ~= L2_2 then
    return
  end
  L1_2 = A0_2.result_code
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.draw
  if L1_2 == L2_2 then
    L1_2 = 0
    return L1_2
  else
    L1_2 = L8_1.baseclass
    L1_2 = L1_2.get_stars
    L2_2 = A0_2
    return L1_2(L2_2)
  end
end

L8_1.get_stars = L9_1
return L8_1
