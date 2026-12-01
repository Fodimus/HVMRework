local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.pvp_battle"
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
L6_1 = require
L7_1 = "model.battle.buff"
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 0
  if A1_2 then
    L3_2 = ipairs
    L4_2 = A1_2.def
    L4_2 = L4_2.tags
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2.positive_tag
      if L7_2 == L8_2 then
        L8_2 = L1_1.paragon_settings
        L8_2 = L8_2.tag_positive_mod
        L8_2 = L8_2 / 100
        L2_2 = L2_2 + L8_2
      end
      L8_2 = A0_2.negative_tag
      if L7_2 == L8_2 then
        L8_2 = L1_1.paragon_settings
        L8_2 = L8_2.tag_negative_mod
        L8_2 = L8_2 / 100
        L2_2 = L2_2 - L8_2
      end
    end
  end
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.state
  L4_2 = L4_1.unit_state
  L4_2 = L4_2.dead
  if L3_2 == L4_2 then
    return
  end
  L3_2 = A1_2
  L4_2 = L3_2.is_a
  if L4_2 then
    L4_2 = L3_2.is_a
    L5_2 = L6_1
    L4_2 = L4_2[L5_2]
    if L4_2 then
      goto lbl_22
    end
  end
  L4_2 = L6_1
  L5_2 = A1_2
  L6_2 = A0_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2 = L4_2
  ::lbl_22::
  L4_2 = L3_2.def
  L4_2 = L4_2.HEALTH_SUPPLY
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.caster
  if L4_2 < 0 and L5_2 then
    L6_2 = L3_2.paragon_damage_modified
    if not L6_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.unit_type
      L7_2 = L4_1.unit_type
      L7_2 = L7_2.pet
      if L6_2 ~= L7_2 then
        L6_2 = math
        L6_2 = L6_2.max
        L7_2 = 0
        L8_2 = L7_1
        L9_2 = A0_2.config
        L10_2 = L5_2
        L8_2 = L8_2(L9_2, L10_2)
        L8_2 = 1 + L8_2
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = L0_1.wraptable
        L8_2 = L3_2.def
        L9_2 = {}
        L10_2 = L4_2 * L6_2
        L9_2.HEALTH_SUPPLY = L10_2
        L7_2 = L7_2(L8_2, L9_2)
        L3_2.def = L7_2
        L3_2.paragon_damage_modified = true
      end
    end
  end
  L6_2 = L5_1.add_buff
  L7_2 = A0_2
  L8_2 = L3_2
  L9_2 = A2_2
  return L6_2(L7_2, L8_2, L9_2)
end

L9_1 = L0_1.class
L10_1 = L5_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L9_1.baseclass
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

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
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
      L5_2 = L7_1
      L6_2 = A0_2.config
      L7_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2 = L5_2
    end
  end
  L5_2 = L9_1.baseclass
  L5_2 = L5_2.take_damage
  L6_2 = A0_2
  L7_2 = L0_1.wraptable
  L8_2 = A1_2
  L9_2 = {}
  L10_2 = L2_2 * L4_2
  L10_2 = L2_2 + L10_2
  L9_2.amount = L10_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
  return L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L9_1.take_damage = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L9_1.add_buff = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A3_2 then
    L4_2 = A3_2.def
    L4_2 = L4_2.unit_type
    L5_2 = L4_1.unit_type
    L5_2 = L5_2.pet
    if L4_2 ~= L5_2 then
      L4_2 = 0
      L5_2 = ipairs
      L6_2 = A3_2.def
      L6_2 = L6_2.tags
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = A0_2.config
        L10_2 = L10_2.positive_tag
        if L9_2 == L10_2 then
          L10_2 = L1_1.paragon_settings
          L10_2 = L10_2.tag_positive_mod
          L10_2 = L10_2 / 100
          L4_2 = L4_2 + L10_2
        end
        L10_2 = A0_2.config
        L10_2 = L10_2.negative_tag
        if L9_2 == L10_2 then
          L10_2 = L1_1.paragon_settings
          L10_2 = L10_2.tag_negative_mod
          L10_2 = L10_2 / 100
          L4_2 = L4_2 - L10_2
        end
      end
      L5_2 = A1_2 * L4_2
      A1_2 = A1_2 + L5_2
    end
  end
  L4_2 = L9_1.baseclass
  L4_2 = L4_2.take_heal
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L9_1.take_heal = L10_1
L10_1 = L0_1.class
L11_1 = L5_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L10_1.baseclass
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

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.amount
  L3_2 = L7_1
  L4_2 = A0_2.config
  L5_2 = A1_2.source
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L10_1.baseclass
  L4_2 = L4_2.take_damage
  L5_2 = A0_2
  L6_2 = L0_1.wraptable
  L7_2 = A1_2
  L8_2 = {}
  L9_2 = L2_2 * L3_2
  L9_2 = L2_2 + L9_2
  L8_2.amount = L9_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2)
  return L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L10_1.take_damage = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L10_1.add_buff = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A3_2 then
    L4_2 = A3_2.def
    L4_2 = L4_2.unit_type
    L5_2 = L4_1.unit_type
    L5_2 = L5_2.pet
    if L4_2 ~= L5_2 then
      L4_2 = 0
      L5_2 = ipairs
      L6_2 = A3_2.def
      L6_2 = L6_2.tags
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = A0_2.config
        L10_2 = L10_2.positive_tag
        if L9_2 == L10_2 then
          L10_2 = L1_1.paragon_settings
          L10_2 = L10_2.tag_positive_mod
          L10_2 = L10_2 / 100
          L4_2 = L4_2 + L10_2
        end
        L10_2 = A0_2.config
        L10_2 = L10_2.negative_tag
        if L9_2 == L10_2 then
          L10_2 = L1_1.paragon_settings
          L10_2 = L10_2.tag_negative_mod
          L10_2 = L10_2 / 100
          L4_2 = L4_2 - L10_2
        end
      end
      L5_2 = A1_2 * L4_2
      A1_2 = A1_2 + L5_2
    end
  end
  L4_2 = L10_1.baseclass
  L4_2 = L4_2.take_heal
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L10_1.take_heal = L11_1
L11_1 = L0_1.class
L12_1 = L2_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L11_1
  L6_2 = A0_2
  L7_2 = L3_1
  L8_2 = A1_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2.random_seed = A1_2
  L5_2.start_time = A2_2
  L5_2.opponent_config = A3_2
  L7_2 = L5_2
  L6_2 = L5_2.load_battle_options
  L9_2 = L5_2
  L8_2 = L5_2.load_user_battle_options
  L10_2 = A4_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L6_2(L7_2, L8_2, L9_2)
  return L5_2
end

L11_1.create = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = assert
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  A0_2.opponent_id = L3_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = L4_1.camp
  L3_2 = L3_2.left
  A0_2.player_camp = L3_2
  L3_2 = L4_1.camp
  L3_2 = L3_2.right
  A0_2.enemy_camp = L3_2
  L3_2 = L1_1.paragon_settings
  L3_2 = L3_2.battle_time
  A0_2.time = L3_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = A0_2.opponent_id
  L1_2.opponent_id = L2_2
  L2_2 = A0_2.opponent_config
  L1_2.opponent_config = L2_2
  L2_2 = L1_2.result
  L3_2 = L4_1.battle_result_code
  L3_2 = L3_2.cancel
  if L2_2 == L3_2 then
    L2_2 = true
    L3_2 = ipairs
    L4_2 = L1_2.enemies
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.is_dead
      if not L8_2 then
        L2_2 = false
        break
      end
    end
    if L2_2 then
      L3_2 = L4_1.battle_result_code
      L3_2 = L3_2.win
      L1_2.result = L3_2
    end
  end
  return L1_2
end

L11_1.get_log = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "ParagonBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L11_1
  L2_2 = A0_2.opponent_id
  L3_2 = L3_1
  L4_2 = A0_2.seed
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L1_2.restore_log = A0_2
  L2_2 = A0_2.enemies
  L1_2.enemies = L2_2
  L2_2 = A0_2.seed
  L1_2.random_seed = L2_2
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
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
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.start_heroes
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_right_camp
  L4_2 = A0_2.start_enemies
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.restore_events
  L4_2 = A0_2.events
  L2_2(L3_2, L4_2)
  return L1_2
end

L11_1.from_log = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.paragon_settings
  L2_2 = L2_2.hero_hp_mod
  L3_2 = L10_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  L6_2 = A0_2.opponent_config
  L6_2 = L6_2.positive_tag
  L5_2.positive_tag = L6_2
  L6_2 = A0_2.opponent_config
  L6_2 = L6_2.negative_tag
  L5_2.negative_tag = L6_2
  return L3_2(L4_2, L5_2)
end

L11_1.create_right_unit = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.paragon_settings
  L2_2 = L2_2.hero_hp_mod
  L3_2 = L9_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  L6_2 = A0_2.opponent_config
  L6_2 = L6_2.positive_tag
  L5_2.positive_tag = L6_2
  L6_2 = A0_2.opponent_config
  L6_2 = L6_2.negative_tag
  L5_2.negative_tag = L6_2
  return L3_2(L4_2, L5_2)
end

L11_1.create_left_unit = L12_1

function L12_1(A0_2)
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
    L1_2 = L11_1.baseclass
    L1_2 = L1_2.process_end_conditions
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L11_1.process_end_conditions = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_heroes = L2_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.init_left_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.init_left_camp = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_enemies = L2_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.init_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.init_right_camp = L12_1
return L11_1
