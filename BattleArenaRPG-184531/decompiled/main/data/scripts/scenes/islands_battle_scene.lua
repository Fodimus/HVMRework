local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.unit_utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.islands_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.player_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "scenes.base_battle_scene"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.edge_show"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "platform.social"
L12_1 = L12_1(L13_1)
L13_1 = 1
L14_1 = L0_1.class
L15_1 = L6_1
L14_1 = L14_1(L15_1)
L14_1.name = "IslandsBattleScene"

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "islands_battle"
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle_model
  L2_2 = L2_1
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  A0_2.battle = L2_2
end

L14_1.create_battle = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = A1_2.seed
  L2_2.seed = L3_2
  L3_2 = L7_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.at = L3_2
  A0_2.battle_start_data = L2_2
  L2_2 = {}
  L3_2 = "islands"
  L2_2[1] = L3_2
  A0_2.stat_mechanics = L2_2
  L2_2 = A1_2.battle
  A0_2.battle_model = L2_2
  L2_2 = A1_2.battle_at
  A0_2.battle_at = L2_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/battle/islands_screen.layout"
  L6_2 = ""
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.islands_gui = L3_2
  L3_2 = A0_2.islands_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2.islands_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.time_label = L3_2
  L3_2 = A0_2.islands_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pause"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
  end
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "player_auras"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2.left
  L6_2 = L6_2 + 45
  L7_2 = L4_2.position
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "opponent_auras"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L5_2.position
  L7_2 = L7_2.left
  L7_2 = L7_2 - 45
  L8_2 = L5_2.position
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L6_2 = L9_1.show_drop_up
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "heroes"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L13_1
  L6_2(L7_2, L8_2)
  L6_2 = L9_1.show_drop_up
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "heroes_bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L13_1
  L6_2(L7_2, L8_2)
  L6_2 = L7_1.instance
  L8_2 = L6_2
  L7_2 = L6_2.get_me
  L7_2 = L7_2(L8_2)
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "hero_info"
  L10_2 = L0_1.tostringf
  L11_2 = L7_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L8_2 = L6_2.islands
  L9_2 = L8_2
  L8_2 = L8_2.get_current_user
  L8_2 = L8_2(L9_2)
  L9_2 = L11_1.get_name_or_banned_name
  L10_2 = L8_2.name
  L11_2 = false
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.name = L9_2
  L9_2 = L11_1.get_guild_name_or_banned_name
  L10_2 = L8_2.squad_name
  L11_2 = false
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.squad_name = L9_2
  L9_2 = log
  L9_2 = L9_2.info
  L10_2 = "opponent_info"
  L11_2 = L0_1.tostringf
  L12_2 = L8_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L11_2(L12_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/player_cell/player_cell.layout"
  L12_2 = ""
  L13_2 = A0_2.islands_gui
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "hero"
  L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L9_2[1]
  L10_2 = L5_1.fill_info
  L11_2 = L7_2
  L12_2 = L9_2
  L13_2 = false
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.LayoutManager
  L10_2 = L10_2.getInstancePtr
  L10_2 = L10_2()
  L11_2 = L10_2
  L10_2 = L10_2.loadLayout
  L12_2 = "ui/player_cell/opponent_player_cell.layout"
  L13_2 = ""
  L14_2 = A0_2.islands_gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "opponent"
  L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L10_2[1]
  L10_2 = L5_1.fill_info
  L11_2 = L8_2
  L12_2 = L9_2
  L13_2 = false
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L0_1.copy
  L11_2 = L7_2
  L10_2 = L10_2(L11_2)
  A0_2.player_info = L10_2
  L10_2 = L0_1.copy
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  A0_2.opponent_info = L10_2
end

L14_1.present = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.instance
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_mine
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.level
  return L1_2
end

L14_1.get_attacked_mine_level = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L14_1.is_autoplay_visible = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L14_1.is_speedup_visible = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L14_1.update = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.autoplay
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.emmit_cast_manual_skill
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.get_target_position
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
  end
end

L14_1.on_hero_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.set_islands_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L14_1.create_end_command = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.rewards
  if L2_2 then
    L2_2 = next
    L3_2 = A1_2.rewards
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = {}
      L4_2 = A0_2
      L3_2 = A0_2.get_stat_mechanics_robbery
      L3_2 = L3_2(L4_2)
      L2_2.mechanics = L3_2
      L4_2 = A0_2
      L3_2 = A0_2.get_attacked_mine_level
      L3_2 = L3_2(L4_2)
      L2_2.k1 = L3_2
      L4_2 = A0_2
      L3_2 = A0_2.get_enemy_stat_uid
      L3_2 = L3_2(L4_2)
      L2_2.k2 = L3_2
      L3_2 = L7_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.islands
      L4_2 = L3_2
      L3_2 = L3_2.get_level
      L3_2 = L3_2(L4_2)
      L2_2.k3 = L3_2
      L3_2 = L3_1.stat_rewards
      L4_2 = A1_2.rewards
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
  L2_2 = A1_2.chest
  if L2_2 then
    L2_2 = {}
    L4_2 = A0_2
    L3_2 = A0_2.get_stat_mechanics_robbery
    L3_2 = L3_2(L4_2)
    L2_2.mechanics = L3_2
    L3_2 = A1_2.chest
    L3_2 = L3_2.type
    L2_2.k1 = L3_2
    L3_2 = A1_2.chest
    L3_2 = L3_2.level
    L2_2.k2 = L3_2
    L3_2 = A1_2.chest
    L3_2 = L3_2.count
    if not L3_2 then
      L3_2 = 1
    end
    L2_2.k3 = L3_2
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.send_event
    L5_2 = "chest_open"
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L14_1.stat_rewards = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.args
  L2_2 = L2_2.log
  L3_2 = L2_2.heroes
  L3_2 = #L3_2
  L4_2 = ipairs
  L5_2 = L2_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if L9_2 then
      L3_2 = L3_2 - 1
    end
  end
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = A0_2.battle
  L6_2 = L6_2.model
  L7_2 = L6_2
  L6_2 = L6_2.get_result_status_for_stats
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.merge
  L9_2 = A0_2
  L8_2 = A0_2.get_stat_data
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L10_2 = L7_1.instance
  L10_2 = L10_2.model
  L10_2 = L10_2.user
  L10_2 = L10_2.pvp_arena
  L10_2 = L10_2.rating
  if not L10_2 then
    L10_2 = 0
  end
  L9_2.value = L10_2
  L9_2.count = L3_2
  L10_2 = L1_1.get_team_power
  L11_2 = A1_2.args
  L11_2 = L11_2.log
  L11_2 = L11_2.enemies
  L10_2 = L10_2(L11_2)
  L9_2.type = L10_2
  L10_2 = L1_1.get_team_power
  L11_2 = A1_2.args
  L11_2 = L11_2.log
  L11_2 = L11_2.heroes
  L10_2 = L10_2(L11_2)
  L9_2.sub_type = L10_2
  L10_2 = A1_2.args
  L10_2 = L10_2.mine_place_id
  L9_2.item = L10_2
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
end

L14_1.stat_result = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.islands_gui
  L1_2.enabled = false
  L1_2 = L7_1.instance
  L2_2 = L10_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild_expedition.finishing"]
  L3_2.text = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L12_1.send_gameplay_event
  if L3_2 then
    L3_2 = L12_1.send_gameplay_event
    L4_2 = "stop"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = L7_1.instance
    L0_3 = L0_3.islands
    L1_3 = L0_3
    L0_3 = L0_3.process_battle_result
    L2_3 = A0_2.battle
    L2_3 = L2_3.model
    L3_3 = A0_2.battle_at
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.create_end_command
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L0_3.log
    L3_3 = L7_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.exec_drop_sync_command
    L5_3 = L1_3
    L3_3, L4_3 = L3_3(L4_3, L5_3)
    L5_3 = L2_2
    L6_3 = L5_3
    L5_3 = L5_3.close
    L5_3(L6_3)
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.stat_result
    L7_3 = L1_3
    L5_3(L6_3, L7_3)
    if not L3_3 then
      L5_3 = L4_1.show
      L6_3 = {}
      L7_3 = TRSTR
      L7_3 = L7_3.ERROR
      L6_3.title = L7_3
      L7_3 = L7_1.instance
      L7_3 = L7_3.guild
      L7_3 = L7_3.format_error_message
      L8_3 = L4_3
      L9_3 = "guild_expedition.failed_finish"
      L7_3 = L7_3(L8_3, L9_3)
      L6_3.text = L7_3
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.pop_delayed
      L5_3(L6_3)
      return
    else
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.stat_rewards
      L7_3 = L1_3
      L5_3(L6_3, L7_3)
    end
    L5_3 = {}
    L5_3.log = L2_3
    L6_3 = {}
    L5_3.result = L6_3
    L6_3 = L5_3.result
    L7_3 = L2_3.result
    L6_3.code = L7_3
    L6_3 = L5_3.result
    L7_3 = A0_2.battle
    L7_3 = L7_3.model
    L8_3 = L7_3
    L7_3 = L7_3.get_stars
    L7_3 = L7_3(L8_3)
    L6_3.stars = L7_3
    L6_3 = A0_2.player_info
    L5_3.player_data = L6_3
    L6_3 = L5_3.player_data
    L7_3 = L2_3.heroes
    L6_3.units = L7_3
    L6_3 = A0_2.opponent_info
    L5_3.opponent_data = L6_3
    L6_3 = L5_3.opponent_data
    L7_3 = L2_3.enemies
    L6_3.units = L7_3
    L6_3 = L0_3.looted_mine
    L5_3.looted_mine = L6_3
    L6_3 = L1_3.loot
    if not L6_3 then
      L6_3 = 0
    end
    L5_3.loot = L6_3
    L5_3.drop = L3_3
    L6_3 = L1_3.chest_drop
    L5_3.chest_drop = L6_3
    L6_3 = L1_3.chest
    L5_3.chest = L6_3
    L6_3 = require
    L7_3 = "window.islands.battle_end_modal"
    L6_3 = L6_3(L7_3)
    L7_3 = L6_3
    L8_3 = L5_3
    L7_3 = L7_3(L8_3)
    L9_3 = L7_3
    L8_3 = L7_3.show
    L8_3(L9_3)
    L9_3 = L7_3
    L8_3 = L7_3.wait_close
    L8_3(L9_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.pop_delayed
    L10_3 = L5_3
    L8_3(L9_3, L10_3)
  end
  
  L3_2(L4_2, L5_2)
end

L14_1.on_complete = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.instance
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_mine
  return L1_2(L2_2)
end

L14_1.get_attacked_mine = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A1_2.args
  L6_2 = L6_2.heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L7_1.instance
    L10_2 = L10_2.model
    L10_2 = L10_2.heroes
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2
    L10_2 = L10_2.dump
    L10_2 = L10_2(L11_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L5_2 = L1_1.get_team_power
  L7_2 = A0_2
  L6_2 = A0_2.get_attacked_mine
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.get_units
  L8_2 = A2_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2 = L1_1.get_team_power
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L14_1.get_gs_stat_data = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.get_gs_stat_data
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = "battle_start"
  L9_2 = L0_1.merge
  L11_2 = A0_2
  L10_2 = A0_2.get_stat_data
  L10_2 = L10_2(L11_2)
  L11_2 = {}
  L12_2 = L7_1.instance
  L12_2 = L12_2.model
  L12_2 = L12_2.user
  L12_2 = L12_2.pvp_arena
  L12_2 = L12_2.rating
  if not L12_2 then
    L12_2 = 0
  end
  L11_2.value = L12_2
  L12_2 = A1_2.args
  L12_2 = L12_2.heroes
  L12_2 = #L12_2
  L11_2.count = L12_2
  L11_2.type = L4_2
  L11_2.sub_type = L5_2
  L12_2 = A1_2.args
  L12_2 = L12_2.mine_place_id
  L11_2.item = L12_2
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

L14_1.send_start_stat = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = {}
  L3_2.mechanics = A2_2
  L5_2 = A0_2
  L4_2 = A0_2.get_enemy_user_uid
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.k1 = L4_2
  L4_2 = A1_2 or L4_2
  if A1_2 then
    L4_2 = tostring
    L5_2 = A1_2.level
    L4_2 = L4_2(L5_2)
  end
  L3_2.k2 = L4_2
  L4_2 = A1_2 or L4_2
  if A1_2 then
    L4_2 = tostring
    L5_2 = A1_2.fame
    L4_2 = L4_2(L5_2)
  end
  L3_2.k3 = L4_2
  return L3_2
end

L14_1.get_stat_mechanics = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.instance
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_current_user
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_stat_mechanics
  L4_2 = L1_2
  L5_2 = "mine_attack"
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  return L2_2
end

L14_1.get_stat_data = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = "mine_robbery"
  return L1_2
end

L14_1.get_stat_mechanics_robbery = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = L7_1.instance
    L2_2 = L2_2.islands
    L3_2 = L2_2
    L2_2 = L2_2.get_current_user
    L2_2 = L2_2(L3_2)
    A1_2 = L2_2
  end
  if A1_2 then
    L2_2 = A1_2.uid
    if L2_2 then
      goto lbl_15
    end
  end
  L2_2 = "unknown"
  do return L2_2 end
  ::lbl_15::
  L2_2 = A1_2.uid
  L3_2 = L7_1.is_bot
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = "bot"
    return L3_2
  end
  return L2_2
end

L14_1.get_enemy_user_uid = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.instance
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_current_user_id
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L7_1.is_bot
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      goto lbl_14
    end
  end
  L2_2 = "bot"
  do return L2_2 end
  ::lbl_14::
  return L1_2
end

L14_1.get_enemy_stat_uid = L15_1
return L14_1
