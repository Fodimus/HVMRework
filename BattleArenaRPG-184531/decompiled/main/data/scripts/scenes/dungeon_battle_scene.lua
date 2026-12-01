local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.dungeon_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.dungeon_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "scenes.base_battle_scene"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.edge_show"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.scene_manager"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "platform.social"
L11_1 = L11_1(L12_1)
L12_1 = 1
L13_1 = L0_1.class
L14_1 = L4_1
L13_1 = L13_1(L14_1)
L13_1.name = "DungeonBattleScene"

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "dungeon_battle"
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "DungeonBattleScene create_battle"
  L1_2(L2_2)
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.create
  L3_2 = L5_1.instance
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.setup_battle
  L5_2 = A0_2.level_def
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_left_camp
  L5_2 = A0_2.heroes_data
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_right_camp
  L5_2 = A0_2.enemies_data
  L3_2(L4_2, L5_2)
  L3_2 = L2_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.battle = L3_2
end

L13_1.create_battle = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.is_boss_battle
  L3_2 = L3_2(L4_2)
  A0_2.is_boss_battle = L3_2
  L3_2 = {}
  L4_2 = "dungeon"
  L3_2[1] = L4_2
  A0_2.stat_mechanics = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.get_level_def
  L3_2 = L3_2(L4_2)
  A0_2.level_def = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.load_heroes_data
  L5_2 = A1_2.heroes
  L6_2 = "dungeon"
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_opponent_def
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L3_2.mobs
  L6_2 = L6_2.by_id
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = {}
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L13_2 = L9_2.is_boss
    L12_2.is_boss = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L1_1
  L6_2 = L5_2
  L5_2 = L5_2.get_bot_list
  L7_2 = L4_2
  L8_2 = L5_1.instance
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  A0_2.enemies_data = L6_2
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.is_dead
    if not L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.enemies_data
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = L13_1.baseclass
  L6_2 = L6_2.present
  L7_2 = A0_2
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "_Main"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/battle/dungeon_screen.layout"
  L10_2 = ""
  L11_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  A0_2.dungeon_gui = L7_2
  L7_2 = A0_2.dungeon_gui
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L6_2.width
  L10_2 = L6_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  L7_2 = A0_2.dungeon_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "time"
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.time_label = L7_2
  L7_2 = A0_2.dungeon_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pause"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_pause
    L0_3(L1_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "player_auras"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.position
  L9_2 = L9_2.left
  L10_2 = L7_2.position
  L10_2 = L10_2.top
  L10_2 = L10_2 - 25
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "opponent_auras"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = L8_2.position
  L10_2 = L10_2.left
  L11_2 = L8_2.position
  L11_2 = L11_2.top
  L11_2 = L11_2 - 25
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.position = L9_2
  L9_2 = L7_1.show_drop_up
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "heroes"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L12_1
  L9_2(L10_2, L11_2)
  L9_2 = L7_1.show_drop_up
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "heroes_bg"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L12_1
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.instance
  L11_2 = L9_2
  L10_2 = L9_2.get_me
  L10_2 = L10_2(L11_2)
  L11_2 = L0_1.copy
  L12_2 = L10_2
  L11_2 = L11_2(L12_2)
  A0_2.player_info = L11_2
end

L13_1.present = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L13_1.allow_cancel_battle = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L13_1.is_autoplay_visible = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L13_1.is_speedup_visible = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.update = L14_1

function L14_1(A0_2, A1_2)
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

L13_1.on_hero_click = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1.set_dungeon_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L13_1.create_end_command = L14_1

function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = L5_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.dungeon
  L2_2 = L0_2
  L1_2 = L0_2.is_boss_battle
  L1_2 = L1_2(L2_2)
  L3_2 = L0_2
  L2_2 = L0_2.get_opponent_def
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2.mobs
  L5_2 = L5_2.by_id
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = {}
    L12_2 = L8_2.id
    L11_2.id = L12_2
    L12_2 = L8_2.is_boss
    L11_2.is_boss = L12_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_bot_list
  L6_2 = L3_2
  L7_2 = L5_1.instance
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L4_2 or L7_2
  if not L4_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = math
    L11_2 = L11_2.max
    L12_2 = L5_2
    L13_2 = L10_2.level
    L11_2 = L11_2(L12_2, L13_2)
    L5_2 = L11_2
  end
  L6_2 = {}
  L6_2.mechanics = "dungeon"
  L7_2 = L2_2.number
  L6_2.k1 = L7_2
  if L1_2 then
    L7_2 = "boss"
    if L7_2 then
      goto lbl_55
    end
  end
  L7_2 = "common"
  ::lbl_55::
  L6_2.k2 = L7_2
  L8_2 = L0_2
  L7_2 = L0_2.get_level
  L7_2 = L7_2(L8_2)
  L6_2.k3 = L7_2
  L6_2.type = L5_2
  return L6_2
end

L13_1.get_stat_data = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L8_2 = L13_1.get_stat_data
  L8_2 = L8_2()
  L9_2 = {}
  L9_2.count = L3_2
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L13_1.stat_result = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A0_2 then
    return
  end
  L1_2 = L13_1.get_stat_data
  L1_2 = L1_2()
  L2_2 = pairs
  L3_2 = A0_2._lockers
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = L1_2.mechanics
    L9_2 = L1_2.k3
    L7_2.k1 = L9_2
    L7_2.type = L5_2
    L10_2 = L6_2
    L9_2 = L6_2.get_diff
    L9_2 = L9_2(L10_2)
    L7_2.count = L9_2
    L7_2[1] = L8_2
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.send_event
    L10_2 = "gain"
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L13_1.stat_ressources = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.dungeon_gui
  L1_2.enabled = false
  L1_2 = L5_1.instance
  L2_2 = L8_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild_expedition.finishing"]
  L3_2.text = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L11_1.send_gameplay_event
  if L3_2 then
    L3_2 = L11_1.send_gameplay_event
    L4_2 = "stop"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = A0_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3
    L0_3 = L0_3.get_log
    L0_3 = L0_3(L1_3)
    L1_3 = {}
    L1_3.log = L0_3
    L2_3 = L0_3.result
    L1_3.result_code = L2_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.create_end_command
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = L1_2
    L4_3 = L3_3
    L3_3 = L3_3.execute_drop
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L2_2
    L5_3 = L4_3
    L4_3 = L4_3.close
    L4_3(L5_3)
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.stat_result
    L6_3 = L2_3
    L4_3(L5_3, L6_3)
    if not L3_3 then
      L4_3 = log
      L4_3 = L4_3.error
      L5_3 = "failed set_dungeon_battle_result"
      L4_3(L5_3)
      L4_3 = L3_1.show
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3.ERROR
      L5_3.title = L6_3
      L6_3 = TRSTR
      L6_3 = L6_3["server.report_error"]
      L5_3.text = L6_3
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.pop_delayed
      L4_3(L5_3)
      return
    else
      L4_3 = L13_1.stat_ressources
      L5_3 = L3_3
      L4_3(L5_3)
    end
    L4_3 = {}
    L4_3.log = L0_3
    L5_3 = {}
    L4_3.result = L5_3
    L5_3 = L4_3.result
    L6_3 = L0_3.result
    L5_3.code = L6_3
    L5_3 = A0_2.player_info
    L4_3.player_data = L5_3
    L5_3 = L4_3.player_data
    L6_3 = L0_3.heroes
    L5_3.units = L6_3
    L4_3.drop = L3_3
    L5_3 = L2_3.full_hp
    L4_3.full_hp = L5_3
    L5_3 = L2_3.old_hp
    L4_3.old_hp = L5_3
    L5_3 = L2_3.new_hp
    L4_3.new_hp = L5_3
    L5_3 = require
    L6_3 = "window.dungeon.battle_end_modal"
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
    L8_3 = L4_3.result
    L8_3 = L8_3.code
    if L8_3 then
      L8_3 = L4_3.result
      L8_3 = L8_3.code
      L9_3 = L9_1.battle_result_code
      L9_3 = L9_3.win
      if L8_3 == L9_3 then
        L8_3 = L10_1
        L9_3 = L8_3
        L8_3 = L8_3.pop_current
        L8_3(L9_3)
        L8_3 = L10_1
        L9_3 = L8_3
        L8_3 = L8_3.present
        L10_3 = "DungeonRewardScene"
        L11_3 = {}
        L11_3.is_win = true
        L11_3.drop_resources = L7_3
        L8_3(L9_3, L10_3, L11_3)
    end
    else
      L8_3 = L10_1
      L9_3 = L8_3
      L8_3 = L8_3.pop_current
      L10_3 = {}
      L10_3.drop_resources = L7_3
      L8_3(L9_3, L10_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L13_1.on_complete = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  A0_2.heroes_data = L2_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = nil
    L9_2 = L7_2.type
    L10_2 = L9_1.unit_type
    L10_2 = L10_2.hero
    if L9_2 ~= L10_2 then
      L9_2 = L7_2.type
      L10_2 = L9_1.unit_type
      L10_2 = L10_2.pet
      if L9_2 ~= L10_2 then
        goto lbl_29
      end
    end
    L9_2 = L5_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.dungeon_heroes
    L10_2 = L7_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2
    L9_2 = L9_2.dump
    L9_2 = L9_2(L10_2)
    L8_2 = L9_2
    ::lbl_29::
    if L8_2 then
      L9_2 = L7_2.type
      L8_2.type = L9_2
      L8_2.selected_at = L2_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.heroes_data
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

L13_1.load_heroes_data = L14_1
return L13_1
