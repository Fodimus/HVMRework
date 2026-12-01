local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.clanwar_boss_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.player_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.edge_show"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.resource_label"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "scenes.clanwar_battle_scene"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.money_get"
L11_1 = L11_1(L12_1)
L12_1 = 1
L13_1 = L0_1.class
L14_1 = L10_1
L13_1 = L13_1(L14_1)
L13_1.name = "ClanwarBossBattleScene"

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.battle_model
  L2_2 = A0_2.battle_model
  L2_2 = L2_2.boss_config
  L2_2 = L2_2.background
  A0_2.background = nil
  L3_2 = L1_1
  L4_2 = assert
  L5_2 = L1_2
  L6_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.battle = L3_2
end

L13_1.create_battle = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  L4_2 = "ui/battle/clanwar_boss_screen.layout"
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
  L4_2 = L4_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.get_me
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.battle_model
  L6_2 = L6_2.boss_config
  L6_2 = L6_2.boss_id
  L7_2 = {}
  L7_2.level = 1
  L8_2 = TRSTR
  L9_2 = "hero."
  L10_2 = L6_2
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L7_2.name = L8_2
  L7_2.vip_level = 1
  L8_2 = L7_1.units
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L6_2]
  L8_2 = L8_2.name
  L7_2.avatar = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.LayoutManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = L8_2
  L8_2 = L8_2.loadLayout
  L10_2 = "ui/player_cell/player_cell.layout"
  L11_2 = ""
  L12_2 = A0_2.battle_gui
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "hero"
  L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L8_2 = L8_2[1]
  L9_2 = L3_1.fill_info
  L10_2 = L5_2
  L11_2 = L8_2
  L12_2 = false
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/player_cell/opponent_boss_cell.layout"
  L12_2 = ""
  L13_2 = A0_2.battle_gui
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "opponent"
  L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L8_2 = L9_2[1]
  L9_2 = L3_1.fill_info
  L10_2 = L7_2
  L11_2 = L8_2
  L12_2 = false
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "_frame"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.multistate = 2
  L9_2 = L8_1
  L10_2 = A0_2.battle_gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "player_souls"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L9_2 = L9_2(L10_2, L11_2)
  A0_2.player_souls_label = L9_2
  L9_2 = L5_1.show_drop_down
  L10_2 = A0_2.battle_gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "timer_container"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L12_1
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.show_drop_up
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "heroes"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L12_1
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.show_drop_up
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "heroes_bg"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L12_1
  L9_2(L10_2, L11_2)
  L9_2 = L0_1.copy
  L10_2 = L5_2
  L9_2 = L9_2(L10_2)
  A0_2.player_info = L9_2
  L9_2 = L0_1.copy
  L10_2 = L7_2
  L9_2 = L9_2(L10_2)
  A0_2.opponent_info = L9_2
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "opponent_hp_progress"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.findWidget
  L12_2 = "progress_label"
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.progressRange = 100
  L9_2.progressPosition = 100
  L10_2.caption = "100%"
  L11_2 = {}
  L11_2.progress_w = L9_2
  L11_2.label = L10_2
  L11_2.target = 100
  L11_2.hp_visible_time = 0.5
  A0_2._boss_hp = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.update_scores
  L11_2(L12_2)
end

L13_1.load_battle_gui = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_boss_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.update = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._boss_hp
  if L2_2 then
    L2_2 = A0_2._boss_hp
    L2_2 = L2_2.progress_w
    L2_2 = L2_2.progressPosition
    L3_2 = A0_2._boss_hp
    L3_2 = L3_2.target
    if L2_2 ~= L3_2 then
      L3_2 = A0_2._boss_hp
      L3_2 = L3_2.speed
      if not L3_2 then
        L4_2 = A0_2._boss_hp
        L4_2 = L4_2.hp_visible_time
        L5_2 = A0_2._boss_hp
        L5_2 = L5_2.target
        L5_2 = L5_2 - L2_2
        L3_2 = L5_2 / L4_2
        L5_2 = A0_2._boss_hp
        L5_2.speed = L3_2
      end
      if 0 < L3_2 then
        L4_2 = A0_2._boss_hp
        L4_2 = L4_2.progress_w
        L5_2 = math
        L5_2 = L5_2.min
        L6_2 = L3_2 * A1_2
        L6_2 = L2_2 + L6_2
        L7_2 = A0_2._boss_hp
        L7_2 = L7_2.target
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.progressPosition = L5_2
      else
        L4_2 = A0_2._boss_hp
        L4_2 = L4_2.progress_w
        L5_2 = math
        L5_2 = L5_2.max
        L6_2 = L3_2 * A1_2
        L6_2 = L2_2 + L6_2
        L7_2 = A0_2._boss_hp
        L7_2 = L7_2.target
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.progressPosition = L5_2
      end
      L4_2 = A0_2._boss_hp
      L4_2 = L4_2.progress_w
      L4_2 = L4_2.progressPosition
      L5_2 = A0_2._boss_hp
      L5_2 = L5_2.target
      if L4_2 == L5_2 then
        L4_2 = A0_2._boss_hp
        L4_2.speed = nil
      end
    end
  end
end

L13_1.update_boss_progress = L14_1

function L14_1(A0_2, A1_2)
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
  L4_2 = L4_1.instance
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
  L10_2 = A0_2.stat_mechanics
  L10_2 = L10_2[1]
  L9_2.mechanics = L10_2
  L9_2.k1 = "boss"
  L10_2 = A1_2.battle_result
  L10_2 = L10_2.zone_id
  L9_2.k2 = L10_2
  L9_2.count = L3_2
  L10_2 = L2_2.result
  L11_2 = L9_1.battle_result_code
  L11_2 = L11_2.win
  if L10_2 == L11_2 then
    L10_2 = A0_2.battle
    L10_2 = L10_2.model
    L11_2 = L10_2
    L10_2 = L10_2.get_stars
    L10_2 = L10_2(L11_2)
    if L10_2 then
      goto lbl_47
    end
  end
  L10_2 = nil
  ::lbl_47::
  L9_2.sub_type = L10_2
  L9_2.item = L5_2
  L9_2.uid2 = "boss"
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
    L10_2 = A0_2.stat_mechanics
    L10_2 = L10_2[1]
    L9_2.mechanics = L10_2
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

L13_1.stat_result = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.battle_gui
  L1_2.enabled = false
  L1_2 = L4_1.instance
  L2_2 = L6_1.show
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
    L0_3 = L0_3.create_boss_end_command
    L2_3 = {}
    L3_3 = A0_2.division_id
    L2_3.division_id = L3_3
    L3_3 = A0_2.zone_id
    L2_3.zone_id = L3_3
    L3_3 = A0_2.battle
    L3_3 = L3_3.model
    L2_3.battle = L3_3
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
    L6_3 = "window.guild.clanwar.battle.boss_battle_end_modal"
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

L13_1.on_complete = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L4_1.instance
  L4_2 = L3_2.clanwar
  L4_2 = L4_2._season_id
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.send_event
  L7_2 = "battle_start"
  L8_2 = {}
  L8_2.mechanics = "clanwar"
  L8_2.k1 = "boss"
  L9_2 = A0_2.zone_id
  L8_2.k2 = L9_2
  L8_2.k3 = "boss"
  L8_2.item = L4_2
  L9_2 = #A1_2
  L8_2.count = L9_2
  L8_2.uid2 = "boss"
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

L13_1.send_start_stat = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L13_1.get_stat_data = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.update_oponent_winget
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.on_update_hp_info = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "opponent"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "_level"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.level
    L3_2.caption = L4_2
  end
end

L13_1.update_oponent_winget = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.guild
  L1_2 = L1_2.ds
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.calc_boss_scores
  L3_2 = A0_2.division_id
  L4_2 = A0_2.zone_id
  L5_2 = A0_2.battle
  L5_2 = L5_2.model
  L5_2 = L5_2.boss_soul
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rating"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["clanwar.battle.scores"]
  L4_2.scores = L1_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
end

L13_1.update_scores = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.object_to_ui
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = nil
  L6_2 = nil
  L7_2 = A2_2.model
  L7_2 = L7_2.self_camp
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.player_camp
  if L7_2 == L8_2 then
    return
  else
    L5_2 = A0_2.player_souls_label
    L7_2 = A0_2.battle
    L7_2 = L7_2.model
    L6_2 = L7_2.boss_soul
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_icon_pos
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2[1]
  L8_2 = L8_2 - 6
  L7_2[1] = L8_2
  L8_2 = L7_2[2]
  L8_2 = L8_2 - 6
  L7_2[2] = L8_2
  L8_2 = L11_1.play
  L9_2 = {}
  L9_2.modal = A0_2
  L9_2.count = 1
  L9_2.object = L3_2
  L9_2.start_pos = L4_2
  L9_2.end_pos = L7_2
  L9_2.time = 1
  L9_2.hide_time = 0.1
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.set_value
    L2_3 = L6_2
    L0_3(L1_3, L2_3)
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.animate
    L0_3(L1_3)
    L0_3 = A0_2.update_scores
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_scores
      L0_3(L1_3)
    end
  end
  
  L9_2.on_end = L10_2
  L8_2(L9_2)
end

L13_1.on_unit_dead = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._boss_hp
  if L2_2 then
    L2_2 = A0_2._boss_hp
    L2_2 = L2_2.label
    L3_2 = A1_2
    L4_2 = "%"
    L3_2 = L3_2 .. L4_2
    L2_2.caption = L3_2
    L2_2 = A0_2._boss_hp
    L2_2 = L2_2.target
    if L2_2 ~= A1_2 then
      L2_2 = A0_2._boss_hp
      L2_2.speed = nil
    end
    L2_2 = A0_2._boss_hp
    L2_2.target = A1_2
  end
end

L13_1.update_hp_progress = L14_1
return L13_1
