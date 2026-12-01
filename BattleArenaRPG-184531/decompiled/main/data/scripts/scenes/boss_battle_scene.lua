local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.stage_battle_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.boss_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.boss_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.campaign.boss_battle_end_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "BossBattleScene"

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "stage_boss_battle"
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L7_1.boss_battles
  L2_2 = L2_2.by_id
  L3_2 = A0_2.stage_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.boss_id
  A0_2.boss_id = L3_2
end

L9_1.present = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L9_1.is_autoplay_visible = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L9_1.is_speedup_visible = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  A0_2.heroes_data = L3_2
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = nil
    L10_2 = L8_2.type
    L11_2 = L8_1.unit_type
    L11_2 = L11_2.hero
    if L10_2 ~= L11_2 then
      L10_2 = L8_2.type
      L11_2 = L8_1.unit_type
      L11_2 = L11_2.pet
      if L10_2 ~= L11_2 then
        goto lbl_30
      end
    end
    L10_2 = L4_1.instance
    L10_2 = L10_2.model
    L10_2 = L10_2.boss_heroes
    L11_2 = L8_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2
    L10_2 = L10_2.dump
    L10_2 = L10_2(L11_2)
    L9_2 = L10_2
    goto lbl_42
    ::lbl_30::
    L10_2 = L8_2.type
    L11_2 = L8_1.unit_type
    L11_2 = L11_2.mercenary
    if L10_2 == L11_2 then
      L10_2 = L4_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.mercenaries
      L10_2 = L10_2[A2_2]
      L11_2 = L10_2
      L10_2 = L10_2.dump
      L10_2 = L10_2(L11_2)
      L9_2 = L10_2
    end
    ::lbl_42::
    if L9_2 then
      L10_2 = L8_2.type
      L9_2.type = L10_2
      L9_2.selected_at = L3_2
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.heroes_data
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.boss_stages
  L5_2 = A0_2.stage_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.wave
  A0_2._start_wave = L5_2
  L5_2 = A0_2._start_wave
  if L5_2 == 0 then
    A0_2._start_wave = 1
  end
  L6_2 = L4_2
  L5_2 = L4_2.get_monsters
  L5_2 = L5_2(L6_2)
  A0_2._monsters = L5_2
end

L9_1.load_heroes_data = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L7_1.boss_battles
  L2_2 = L2_2.by_id
  L3_2 = A0_2.stage_id
  L2_2 = L2_2[L3_2]
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.bosses
  L4_2 = L2_2.boss_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_progress
  L4_2 = L4_2(L5_2)
  A1_2.old_boss_progress = L4_2
  L4_2 = L9_1.baseclass
  L4_2 = L4_2.fill_end_battle_prev_data
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L9_1.fill_end_battle_prev_data = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L7_1.boss_battles
  L3_2 = L3_2.by_id
  L4_2 = A0_2.stage_id
  L3_2 = L3_2[L4_2]
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.boss_stages
  L5_2 = A0_2.stage_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.bosses
  L6_2 = L3_2.boss_id
  L5_2 = L5_2[L6_2]
  L6_2 = {}
  L7_2 = L3_2.boss_id
  L6_2.id = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.get_level
  L7_2 = L7_2(L8_2)
  L6_2.level = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.get_progress
  L7_2 = L7_2(L8_2)
  L6_2.progress = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.get_boss_health
  L7_2 = L7_2(L8_2)
  L6_2.max_health = L7_2
  L7_2 = A2_2.boss_damage
  L6_2.damage = L7_2
  A1_2.boss = L6_2
  L6_2 = A1_2.boss
  L7_2 = A1_2.boss
  L7_2 = L7_2.progress
  L8_2 = A1_2.old_boss_progress
  L7_2 = L7_2 - L8_2
  L6_2.add_progress = L7_2
  L6_2 = A1_2.boss
  L7_2 = A1_2.boss
  L9_2 = L5_2
  L8_2 = L5_2.get_level_progress
  L8_2, L9_2 = L8_2(L9_2)
  L7_2.max_try = L9_2
  L6_2.curr_try = L8_2
  L6_2 = A0_2.battle
  L6_2 = L6_2.model
  L7_2 = L6_2
  L6_2 = L6_2.is_win
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = A1_2.boss
    L7_2 = A1_2.boss
    L7_2 = L7_2.level
    L7_2 = L7_2 - 1
    L6_2.level = L7_2
    L6_2 = A1_2.boss
    L6_2.progress = 100
    L6_2 = A1_2.boss
    L7_2 = A1_2.boss
    L7_2 = L7_2.curr_try
    L7_2 = L7_2 - 1
    L6_2.curr_try = L7_2
    A1_2.win = true
  end
  L6_2 = A2_2.chest
  A1_2.chest = L6_2
end

L9_1.fill_end_battle_data = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.send_event
  L7_2 = A0_2.battle
  L7_2 = L7_2.model
  L8_2 = L7_2
  L7_2 = L7_2.get_result_status_for_stats
  L9_2 = false
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.merge
  L9_2 = L9_1.get_stat_data
  L10_2 = A1_2.stage_id
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L11_2 = A0_2.battle
  L11_2 = L11_2.model
  L12_2 = L11_2
  L11_2 = L11_2.get_player_alive_count
  L11_2 = L11_2(L12_2)
  L10_2.count = L11_2
  L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2, L10_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = L6_1
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
  L6_2 = {}
  L7_2 = A0_2.boss_id
  L6_2.boss_id = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.get_drop_resources
  L7_2 = L7_2(L8_2)
  L6_2.drop_resources = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.get_drop_chest
  L7_2 = L7_2(L8_2)
  L6_2.drop_chest = L7_2
  L4_2 = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.pop
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  if L5_2 then
    L6_2 = L5_2.callback
    if L6_2 then
      L6_2 = L5_2.callback
      L6_2()
    end
  end
end

L9_1.show_final_window = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.set_boss_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L9_1.create_command = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.create
  L2_2 = A0_2.stage_id
  L3_2 = L4_1.instance
  L4_2 = {}
  L5_2 = A0_2._start_wave
  L4_2.start_wave = L5_2
  L5_2 = A0_2._monsters
  L4_2.monsters = L5_2
  L5_2 = L7_1.boss_battles
  L5_2 = L5_2.by_id
  L6_2 = A0_2.stage_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.boss_money
  L4_2.boss_hp_damage_to_money = L5_2
  L5_2 = L4_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L4_2.at = L5_2
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.heroes_data
  L2_2(L3_2, L4_2)
  L2_2 = L3_1
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  A0_2.battle = L2_2
end

L9_1.create_battle = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "battle_start"
  L4_2 = L0_1.merge
  L5_2 = L9_1.get_stat_data
  L6_2 = A0_2.args
  L6_2 = L6_2.stage_id
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = A0_2.args
  L7_2 = L7_2.heroes
  L7_2 = #L7_2
  L6_2.count = L7_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = A0_2.spent_energy
  if L1_2 then
    L1_2 = A0_2.spent_energy
    if 0 < L1_2 then
      L1_2 = application
      L1_2 = L1_2.stat
      L2_2 = L1_2
      L1_2 = L1_2.spent
      L3_2 = {}
      L3_2.currency = "energy"
      L4_2 = A0_2.spent_energy
      L3_2.amount = L4_2
      L4_2 = L9_1.get_stat_mechanics
      L5_2 = A0_2.args
      L5_2 = L5_2.stage_id
      L4_2 = L4_2(L5_2)
      L3_2.mechanics = L4_2
      L4_2 = L4_1.instance
      L4_2 = L4_2.model
      L4_2 = L4_2.user
      L4_2 = L4_2.resources
      L4_2 = L4_2.energy
      L3_2.value = L4_2
      L1_2(L2_2, L3_2)
    end
  end
end

L9_1.send_start_stat = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "number" then
    A0_2 = A0_2.stage_id
  end
  L1_2 = assert
  L2_2 = L7_1.boss_battles
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.boss
  L3_2 = {}
  L3_2.mechanics = "bosses"
  L4_2 = L2_2.id
  L3_2.k2 = L4_2
  L4_2 = L1_2.level
  L3_2.k3 = L4_2
  return L3_2
end

L9_1.get_stat_mechanics = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.get_stat_mechanics
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  return L1_2
end

L9_1.get_stat_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.is_autoplay_available
  L2_2 = A0_2
  return L1_2(L2_2)
end

L9_1.is_autoplay_available = L10_1
return L9_1
