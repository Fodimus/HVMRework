local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.clanwar_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.player_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "scenes.base_battle_scene"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.edge_show"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.resource_label"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.item_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "battle.titan_button"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "battle.hero_button"
L14_1 = L14_1(L15_1)
L15_1 = 1
L16_1 = L0_1.class
L17_1 = L4_1
L16_1 = L16_1(L17_1)
L16_1.name = "ClanwarBattleScene"
L17_1 = require
L18_1 = "scenes.pvp_arena_battle_scene"
L17_1 = L17_1(L18_1)
L17_1 = L17_1.on_unit_dead
L16_1.on_unit_dead = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "clanwar_battle"
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_1
  L3_2 = assert
  L4_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.battle = L2_2
end

L16_1.create_battle = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.opponent
  if not L2_2 then
    L2_2 = A1_2.opponent
  end
  A0_2.opponent = L2_2
  L2_2 = {}
  L3_2 = "clanwar"
  L2_2[1] = L3_2
  A0_2.stat_mechanics = L2_2
  L2_2 = A0_2.battle_model
  if not L2_2 then
    L2_2 = A1_2.battle
  end
  A0_2.battle_model = L2_2
  L2_2 = A0_2.battle_at
  if not L2_2 then
    L2_2 = A1_2.battle_at
  end
  A0_2.battle_at = L2_2
  L2_2 = A0_2.zone_id
  if not L2_2 then
    L2_2 = A1_2.zone_id
  end
  A0_2.zone_id = L2_2
  L2_2 = A0_2.division_id
  if not L2_2 then
    L2_2 = A1_2.division_id
  end
  A0_2.division_id = L2_2
  L2_2 = A0_2.opponent_team_id
  if not L2_2 then
    L2_2 = A1_2.opponent_team_id
  end
  A0_2.opponent_team_id = L2_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_battle_gui
  L2_2(L3_2)
end

L16_1.present = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/battle/clanwar_screen.layout"
  L5_2 = ""
  L6_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.battle_gui = L2_2
  L2_2 = A0_2.battle_gui
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = L1_2.width
  L5_2 = L1_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
  L2_2 = A0_2.battle_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "time"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.time_label = L2_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_auras"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L2_2.position
  L4_2 = L4_2.left
  L4_2 = L4_2 + 45
  L5_2 = L2_2.position
  L5_2 = L5_2.top
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L3_2.position
  L5_2 = L5_2.left
  L5_2 = L5_2 - 45
  L6_2 = L3_2.position
  L6_2 = L6_2.top
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L4_2 = L9_1
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "opponent_souls"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.opponent_souls_label = L4_2
  L4_2 = L9_1
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "player_souls"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.player_souls_label = L4_2
  L4_2 = L6_1.show_drop_up
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "heroes"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
  L4_2 = L6_1.show_drop_up
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "heroes_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L15_1
  L4_2(L5_2, L6_2)
  L4_2 = L5_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.get_me
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.opponent
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/player_cell/player_cell.layout"
  L10_2 = ""
  L11_2 = A0_2.battle_gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "hero"
  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = L7_2[1]
  L8_2 = L3_1.fill_info
  L9_2 = L5_2
  L10_2 = L7_2
  L11_2 = false
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.LayoutManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = L8_2
  L8_2 = L8_2.loadLayout
  L10_2 = "ui/player_cell/opponent_player_cell.layout"
  L11_2 = ""
  L12_2 = A0_2.battle_gui
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "opponent"
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = L8_2[1]
  L8_2 = L3_1.fill_info
  L9_2 = L6_2
  L10_2 = L7_2
  L11_2 = false
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L0_1.copy
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  A0_2.player_info = L8_2
  L8_2 = L0_1.copy
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  A0_2.opponent_info = L8_2
  L8_2 = A0_2.battle_model
  L8_2 = L8_2.is_hi
  A0_2.is_hi = L8_2
end

L16_1.load_battle_gui = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L16_1.is_autoplay_visible = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L16_1.is_speedup_visible = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L8_1.clanwar_settings
  L2_2 = L2_2.battle_time
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L3_2 = L3_2.time
  L2_2 = L2_2 - L3_2
  L3_2 = L5_1.instance
  L3_2 = L3_2.guild
  L3_2 = L3_2.ds
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.calc_scores
  L5_2 = A0_2.zone_id
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rating"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["clanwar.battle.scores"]
  L6_2.scores = L3_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L16_1.update = L17_1

function L17_1(A0_2, A1_2)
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

L16_1.on_hero_click = L17_1

function L17_1(A0_2, A1_2)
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
  L4_2 = L5_1.instance
  L5_2 = L4_2.clanwar
  L5_2 = L5_2._season_id
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L9_2 = L8_2
  L8_2 = L8_2.get_result_status_for_stats
  L10_2 = true
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L9_2.mechanics = "clanwar"
  L9_2.k1 = nil
  L10_2 = A1_2.battle_result
  L10_2 = L10_2.zone_id
  L9_2.k2 = L10_2
  L9_2.count = L3_2
  L10_2 = L2_2.result
  L11_2 = L10_1.battle_result_code
  L11_2 = L11_2.win
  if L10_2 == L11_2 then
    L10_2 = A0_2.battle
    L10_2 = L10_2.model
    L11_2 = L10_2
    L10_2 = L10_2.get_stars
    L10_2 = L10_2(L11_2)
    if L10_2 then
      goto lbl_45
    end
  end
  L10_2 = nil
  ::lbl_45::
  L9_2.sub_type = L10_2
  L9_2.item = L5_2
  L10_2 = A1_2.battle_result
  L10_2 = L10_2.opponent_uid
  L9_2.uid2 = L10_2
  L10_2 = L4_2.guild
  L10_2 = L10_2.id
  L9_2.gid = L10_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.battle_scores
  if 0 < L6_2 then
    L6_2 = application
    L6_2 = L6_2.stat
    L7_2 = L6_2
    L6_2 = L6_2.send_event
    L8_2 = "gain"
    L9_2 = {}
    L9_2.mechanics = "clanwar"
    L9_2.type = "clanwar_points"
    L9_2.k3 = L5_2
    L10_2 = L4_2.guild
    L10_2 = L10_2.id
    L9_2.gid = L10_2
    L10_2 = A1_2.battle_scores
    L9_2.count = L10_2
    L10_2 = L4_2.model
    L10_2 = L10_2.clanwar_road
    L11_2 = L10_2
    L10_2 = L10_2.get_current_progress
    L10_2 = L10_2(L11_2)
    L9_2.value = L10_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L16_1.stat_result = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.battle_gui
  L1_2.enabled = false
  L1_2 = L5_1.instance
  L2_2 = L7_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild_expedition.finishing"]
  L3_2.text = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = L1_2.clanwar
    L1_3 = L0_3
    L0_3 = L0_3.create_end_command
    L2_3 = {}
    L3_3 = A0_2.division_id
    L2_3.division_id = L3_3
    L3_3 = A0_2.zone_id
    L2_3.zone_id = L3_3
    L3_3 = A0_2.battle
    L3_3 = L3_3.model
    L2_3.battle = L3_3
    L3_3 = {}
    L4_3 = A0_2.opponent
    L4_3 = L4_3.uid
    L3_3.uid = L4_3
    L4_3 = A0_2.opponent_team_id
    L3_3.team_id = L4_3
    L2_3.opponent = L3_3
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L0_3.args
    L1_3 = L1_3.log
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.exec_drop_sync_command
    L4_3 = L0_3
    
    function L5_3(A0_4)
      local L1_4, L2_4, L3_4
      if A0_4 then
        L1_4 = L1_2.clanwar
        L2_4 = L1_4
        L1_4 = L1_4.process_end_command
        L3_4 = L0_3
        L1_4(L2_4, L3_4)
      end
    end
    
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3)
    L4_3 = L2_2
    L5_3 = L4_3
    L4_3 = L4_3.close
    L4_3(L5_3)
    if not L2_3 then
      L4_3 = L2_1.show
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3.ERROR
      L5_3.title = L6_3
      L6_3 = L1_2.guild
      L6_3 = L6_3.format_error_message
      L7_3 = L3_3
      L8_3 = "guild_expedition.failed_finish"
      L6_3 = L6_3(L7_3, L8_3)
      L5_3.text = L6_3
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.pop_delayed
      L4_3(L5_3)
      return
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.stat_result
    L6_3 = L0_3
    L4_3(L5_3, L6_3)
    L4_3 = {}
    L4_3.log = L1_3
    L5_3 = {}
    L4_3.result = L5_3
    L5_3 = L4_3.result
    L6_3 = L1_3.result
    L5_3.code = L6_3
    L5_3 = L4_3.result
    L6_3 = A0_2.battle
    L6_3 = L6_3.model
    L7_3 = L6_3
    L6_3 = L6_3.get_stars
    L6_3 = L6_3(L7_3)
    L5_3.stars = L6_3
    L5_3 = A0_2.player_info
    L4_3.player_data = L5_3
    L5_3 = L4_3.player_data
    L6_3 = L1_3.heroes
    L5_3.units = L6_3
    L5_3 = A0_2.opponent_info
    L4_3.opponent_data = L5_3
    L5_3 = L4_3.opponent_data
    L6_3 = L1_3.enemies
    L5_3.units = L6_3
    L4_3.drop = L2_3
    L5_3 = L0_3.battle_result
    L5_3 = L5_3.scores
    L4_3.scores = L5_3
    L5_3 = require
    L6_3 = "window.guild.clanwar.battle.battle_end_modal"
    L5_3 = L5_3(L6_3)
    L6_3 = L5_3
    L7_3 = L4_3
    L6_3 = L6_3(L7_3)
    L8_3 = L6_3
    L7_3 = L6_3.show
    L7_3(L8_3)
    L8_3 = L6_3
    L7_3 = L6_3.wait_close
    L7_3(L8_3)
    L8_3 = L6_3
    L7_3 = L6_3.get_drop_resources
    L7_3 = L7_3(L8_3)
    L8_3 = next
    L9_3 = L7_3
    L8_3 = L8_3(L9_3)
    if not L8_3 then
      L7_3 = nil
    end
    L8_3 = require
    L9_3 = "ui.scene_manager"
    L8_3 = L8_3(L9_3)
    L10_3 = L8_3
    L9_3 = L8_3.pop_current
    L11_3 = {}
    L11_3.drop_resources = L7_3
    L9_3(L10_3, L11_3)
  end
  
  L3_2(L4_2, L5_2)
end

L16_1.on_complete = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L5_1.instance
  L4_2 = L3_2.clanwar
  L4_2 = L4_2._season_id
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.send_event
  L7_2 = "battle_start"
  L8_2 = {}
  L8_2.mechanics = "clanwar"
  L8_2.k1 = nil
  L9_2 = A0_2.zone_id
  L8_2.k2 = L9_2
  L8_2.item = L4_2
  L9_2 = #A1_2
  L8_2.count = L9_2
  L9_2 = A0_2.defender
  L8_2.uid2 = L9_2
  L9_2 = L3_2.guild
  L9_2 = L9_2.id
  L8_2.gid = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = ipairs
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = application
    L10_2 = L10_2.stat
    L11_2 = L10_2
    L10_2 = L10_2.send_event
    L12_2 = "spent"
    L13_2 = {}
    L13_2.mechanics = "clanwar"
    L13_2.type = "clanwar_perk"
    L14_2 = L3_2.guild
    L14_2 = L14_2.id
    L13_2.gid = L14_2
    L14_2 = L9_2.id
    L13_2.item = L14_2
    L14_2 = L9_2.l
    L13_2.count = L14_2
    L14_2 = L3_2.model
    L14_2 = L14_2.inventory
    L15_2 = L14_2
    L14_2 = L14_2.get_clanwar_buff_count
    L16_2 = L9_2.id
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.value = L14_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L16_1.send_start_stat = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L16_1.get_stat_data = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.perks_panel
  if not L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.createWidget
    L4_2 = "Widget"
    L5_2 = "PanelEmpty"
    L6_2 = MyGUI
    L6_2 = L6_2.IntCoord
    L7_2 = 0
    L8_2 = 0
    L9_2 = 150
    L10_2 = 32
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = MyGUI
    L7_2 = L7_2.Align
    L8_2 = "Top Left"
    L7_2 = L7_2(L8_2)
    L8_2 = ""
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    A0_2.perks_panel = L2_2
    L2_2 = A0_2.perks_panel
    L2_2.inheritsPick = true
    L2_2 = 0
    L3_2 = ipairs
    L4_2 = A0_2.battle_model
    L4_2 = L4_2.left_perks
    if not L4_2 then
      L4_2 = {}
    end
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2.perks_panel
      L9_2 = L8_2
      L8_2 = L8_2.createWidget
      L10_2 = "Widget"
      L11_2 = "nx_clanwar_perk_32"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = L2_2
      L14_2 = 0
      L15_2 = 32
      L16_2 = 32
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L14_2 = "Top Left"
      L13_2 = L13_2(L14_2)
      L14_2 = ""
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L9_2 = L11_1.fill_clanwar_perk
      L10_2 = L8_2
      L11_2 = {}
      L12_2 = L7_2.perk_def
      L12_2 = L12_2.id
      L11_2.id = L12_2
      L12_2 = {}
      L9_2(L10_2, L11_2, L12_2)
      L2_2 = L2_2 + 36
      L8_2.inheritsPick = false
      L8_2.needMouse = true
      L9_2 = L12_1.setup_button_click
      L10_2 = L8_2
      
      function L11_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
        L1_3 = L7_2.perk_def
        L2_3 = L1_3.arg
        L3_3 = TRSTR
        L4_3 = L1_3.skill
        L5_3 = ".name"
        L4_3 = L4_3 .. L5_3
        L3_3 = L3_3[L4_3]
        L4_3 = L0_1.format
        L5_3 = {}
        L6_3 = TRSTR
        L7_3 = L1_3.skill
        L8_3 = ".desc"
        L7_3 = L7_3 .. L8_3
        L6_3 = L6_3[L7_3]
        L5_3.arg = L2_3
        L5_3[1] = L6_3
        L4_3 = L4_3(L5_3)
        L5_3 = A0_2.skill_popup
        L6_3 = L5_3
        L5_3 = L5_3.show_on_widget
        L7_3 = A0_3
        L8_3 = {}
        L8_3.name = L3_3
        L8_3.description = L4_3
        L5_3(L6_3, L7_3, L8_3)
      end
      
      L9_2(L10_2, L11_2)
    end
  end
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_auras"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 30
  L4_2 = L2_2.left
  L5_2 = L2_2.top
  if A1_2 then
    L6_2 = A1_2.positive
    L6_2 = #L6_2
    if 0 < L6_2 then
      L5_2 = L5_2 + L3_2
    end
    L6_2 = A1_2.negative
    L6_2 = #L6_2
    if 0 < L6_2 then
      L5_2 = L5_2 + L3_2
    end
    if L3_2 < L5_2 then
      L4_2 = 5
    end
  end
  L6_2 = A0_2.perks_panel
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L4_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
end

L16_1.update_perks_widget = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update_auras
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_perks_widget
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  return L2_2
end

L16_1.update_auras = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.model
  L2_2 = L2_2.def
  L3_2 = L2_2.unit_type
  L4_2 = L10_1.unit_type
  L4_2 = L4_2.titan
  if L3_2 == L4_2 then
    L3_2 = L13_1
    return L3_2
  else
    L3_2 = L14_1
    return L3_2
  end
end

L16_1.find_hero_bnt_class = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_autoplay_visible
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L1_2.size
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.w
    L2_2.width = L3_2
    L1_2.size = L2_2
  end
  L2_2 = "ui/hero_cell/battle_hero.layout"
  L3_2 = L8_1.clanwar_map_configs
  L3_2 = L3_2.by_id
  L4_2 = A0_2.zone_id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.is_titan
    if L4_2 then
      L2_2 = "ui/hero_cell/battle_titan.layout"
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_heroes_buttons_impl
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_sorted_heroes
  L9_2 = A0_2.battle
  L9_2 = L9_2.model
  L9_2 = L9_2.player_camp
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.heroes = L7_2
  L6_2.container = L1_2
  L7_2 = tonumber
  L9_2 = L1_2
  L8_2 = L1_2.getUserString
  L10_2 = "HeroSpace"
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.hero_space = L7_2
  L6_2.button_layout = L2_2
  L7_2 = A0_2._start_heroes_align
  L6_2.start_align = L7_2
  L7_2 = A0_2._next_heroes_align
  L6_2.next_align = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.heroes_buttons = L4_2
end

L16_1.setup_heroes_buttons = L17_1
return L16_1
