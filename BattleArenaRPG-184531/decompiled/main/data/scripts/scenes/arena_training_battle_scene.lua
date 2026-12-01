local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "scenes.base_battle_scene"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "scenes.pvp_arena_battle_scene"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.player_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.pvp_arena.pvp_arena_battle_end_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "scenes.battle_emoji"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.mr_stat"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.resource_label"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "platform.social"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.scene_speedup_manager"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L3_1
L16_1 = L16_1(L17_1)
L16_1.name = "PvPArenaTraningBattleScene"
L17_1 = L4_1.on_unit_dead
L16_1.on_unit_dead = L17_1
L17_1 = L4_1.on_speedup
L16_1.on_speedup = L17_1
L17_1 = L4_1.get_profile_field
L16_1.get_profile_field = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2._stat_mechanics = "arena"
  L1_2 = {}
  L2_2 = "arena"
  L1_2[1] = L2_2
  A0_2.mechanics = L1_2
  L1_2 = L15_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.speedup_manager = L1_2
  L1_2 = pairs
  L2_2 = L11_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    A0_2[L4_2] = L5_2
  end
  L1_2 = L1_1.settings
  L1_2 = L1_2.pvp_emoji_count
  if not L1_2 then
    L1_2 = 20
  end
  A0_2._emoji_count = L1_2
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "PvPArenaTraningBattleScene create_battle"
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "model.battle.arena_training_battle"
  L1_2 = L1_2(L2_2)
  L2_2 = L7_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.create
  L4_2 = L7_1.instance
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.init_left_camp
  L6_2 = A0_2.heroes_data
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.init_right_camp
  L6_2 = A0_2.enemies_data
  L4_2(L5_2, L6_2)
  L4_2 = require
  L5_2 = "battle.arena_training_battle"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  A0_2.battle = L5_2
  L5_2 = L7_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L5_2 = L5_2.training_progress
  L5_2 = L5_2 + 1
  L6_2 = 0
  L7_2 = pairs
  L8_2 = A0_2.heroes_data
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L6_2 = L6_2 + 1
  end
  L7_2 = application
  L7_2 = L7_2.stat
  L8_2 = L7_2
  L7_2 = L7_2.send_event
  L9_2 = "battle_start"
  L10_2 = {}
  L11_2 = A0_2._stat_mechanics
  L10_2.mechanics = L11_2
  L10_2.value = 0
  L10_2.count = L6_2
  L11_2 = "traning_"
  L12_2 = L5_2
  L11_2 = L11_2 .. L12_2
  L10_2.k1 = L11_2
  L10_2.k2 = 0
  L7_2(L8_2, L9_2, L10_2)
  if L5_2 == 1 then
    L7_2 = L12_1
    L8_2 = L7_2
    L7_2 = L7_2.stat_arena_started
    L7_2(L8_2)
  end
end

L16_1.create_battle = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.load_heroes_data
  L4_2 = A1_2.heroes
  L5_2 = "pvp_arena"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2.enemies_data = L2_2
  L2_2 = L7_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.training_progress
  L3_2 = L2_2 + 1
  L4_2 = assert
  L5_2 = L1_1.pvp_arena_bots
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L4_2 = L4_2(L5_2)
  A0_2.bot_def = L4_2
  L5_2 = ipairs
  L6_2 = L4_2.heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.enemies_data
    L12_2 = {}
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L13_2 = L9_2.level
    L12_2.level = L13_2
    L13_2 = L9_2.stars
    L12_2.stars = L13_2
    L13_2 = L9_2.rank
    L12_2.rank = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L16_1.baseclass
  L5_2 = L5_2.present
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "_Main"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/battle/pvp_arena_screen.layout"
  L9_2 = ""
  L10_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  A0_2.pvp_gui = L6_2
  L6_2 = A0_2.pvp_gui
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L5_2.width
  L9_2 = L5_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.size = L7_2
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "time"
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.time_label = L6_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pause"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = false
  end
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "player_auras"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.position
  L9_2 = L9_2.left
  L9_2 = L9_2 + 45
  L10_2 = L7_2.position
  L10_2 = L10_2.top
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
  L10_2 = L10_2 - 45
  L11_2 = L8_2.position
  L11_2 = L11_2.top
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.position = L9_2
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "autoplay_block"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L9_2.position
  L11_2 = L11_2.left
  L12_2 = L9_2.position
  L12_2 = L12_2.top
  L12_2 = L12_2 - 20
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.position = L10_2
  L11_2 = A0_2
  L10_2 = A0_2.fill_users
  L10_2(L11_2)
  L10_2 = L13_1
  L11_2 = A0_2.gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "opponent_souls"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L10_2 = L10_2(L11_2, L12_2)
  A0_2.opponent_souls_label = L10_2
  L10_2 = L13_1
  L11_2 = A0_2.gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "player_souls"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L10_2 = L10_2(L11_2, L12_2)
  A0_2.player_souls_label = L10_2
end

L16_1.present = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_emoji_speech
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.update = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L7_1.instance
  L2_2 = {}
  L2_2.is_opponent = false
  L4_2 = L1_2
  L3_2 = L1_2.get_user_name
  L3_2 = L3_2(L4_2)
  L2_2.name = L3_2
  L4_2 = L1_2
  L3_2 = L1_2.get_guild_name
  L3_2 = L3_2(L4_2)
  L2_2.guild_name = L3_2
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level
  L3_2 = L3_2(L4_2)
  L2_2.vip_level = L3_2
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L2_2.level = L3_2
  L3_2 = L1_2.avatar
  L2_2.avatar = L3_2
  L3_2 = L1_2.user_id
  L2_2.uid = L3_2
  A0_2.hero_info = L2_2
  L2_2 = {}
  L2_2.is_opponent = true
  L3_2 = TRSTR
  L4_2 = A0_2.bot_def
  L4_2 = L4_2.name
  L3_2 = L3_2[L4_2]
  L2_2.name = L3_2
  L2_2.guild_name = ""
  L2_2.vip_level = 0
  L3_2 = A0_2.bot_def
  L3_2 = L3_2.level
  L2_2.level = L3_2
  L3_2 = A0_2.bot_def
  L3_2 = L3_2.avatar
  L2_2.avatar = L3_2
  A0_2.opponent_info = L2_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/player_cell/player_cell.layout"
  L5_2 = ""
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero"
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = L2_2[1]
  L3_2 = L9_1.fill_info
  L4_2 = A0_2.hero_info
  L5_2 = L2_2
  L6_2 = false
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/player_cell/opponent_player_cell.layout"
  L6_2 = ""
  L7_2 = A0_2.pvp_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "opponent"
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = L3_2[1]
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.size
  L2_2.size = L3_2
  L3_2 = L9_1.fill_info
  L4_2 = A0_2.opponent_info
  L5_2 = L2_2
  L6_2 = false
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.bind_emoji_btns
  L3_2(L4_2)
end

L16_1.fill_users = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.emmit_cast_manual_skill
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.get_target_position
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_hero_click = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L16_1.is_autoplay_visible = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.settings
  L1_2 = L1_2.auto_start_available
  if not L1_2 then
    L1_2 = L7_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.check_area_unlock
    L3_2 = "pvp_autoplay"
    L1_2 = L1_2(L2_2, L3_2)
  end
  return L1_2
end

L16_1.is_autoplay_available = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L7_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pvp_autoplay"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  L4_2 = A0_2.notification_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "autoplay"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["battle.pvp_autoplay_popup"]
  L8_2.level = L3_2
  L8_2[1] = L9_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L16_1.on_autoplay_block_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L16_1.is_speedup_visible = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.pop
  L1_2(L2_2)
end

L16_1.on_cancel = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = error
  L3_2 = "not needed"
  L2_2(L3_2)
end

L16_1.create_result_command = L17_1

function L17_1(A0_2, A1_2)
  A1_2.type = "pvp_arena_traning"
end

L16_1.fill_specific_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L14_1.send_gameplay_event
  if L1_2 then
    L1_2 = L14_1.send_gameplay_event
    L2_2 = "stop"
    L1_2(L2_2)
  end
  L1_2 = {}
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_log
  L2_2 = L2_2(L3_2)
  L1_2.dead_heroes = 0
  L3_2 = L0_1.copy
  L4_2 = L2_2.heroes
  L3_2 = L3_2(L4_2)
  L1_2.heroes = L3_2
  L1_2.alive_heroes = 0
  L3_2 = ipairs
  L4_2 = L1_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_dead
    if L8_2 then
      L8_2 = L1_2.dead_heroes
      L8_2 = L8_2 + 1
      L1_2.dead_heroes = L8_2
    else
      L8_2 = L1_2.alive_heroes
      L8_2 = L8_2 + 1
      L1_2.alive_heroes = L8_2
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_specific_data
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L1_2.dead_enemies = 0
  L3_2 = L0_1.copy
  L4_2 = L2_2.enemies
  L3_2 = L3_2(L4_2)
  L1_2.enemies = L3_2
  L3_2 = ipairs
  L4_2 = L1_2.enemies
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_dead
    if L8_2 then
      L8_2 = L1_2.dead_enemies
      L8_2 = L8_2 + 1
      L1_2.dead_enemies = L8_2
    end
  end
  L3_2 = {}
  L4_2 = A0_2.bot_def
  L4_2 = L4_2.id
  L3_2.bot_id = L4_2
  L3_2.log = L2_2
  L4_2 = L2_2.result
  L3_2.result_code = L4_2
  L4_2 = A0_2.hero_info
  L1_2.hero_info = L4_2
  L4_2 = A0_2.opponent_info
  L1_2.enemy_info = L4_2
  L4_2 = L2_2.result
  L5_2 = L6_1.battle_result_code
  L5_2 = L5_2.win
  if L4_2 == L5_2 then
    L4_2 = L1_2.hero_info
    L4_2.is_win = true
    L4_2 = L1_2.hero_info
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = 1
    L7_2 = L1_2.dead_heroes
    L7_2 = 3 - L7_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.stars = L5_2
    L4_2 = L1_2.enemy_info
    L4_2.stars = 0
  else
    L4_2 = L2_2.result
    L5_2 = L6_1.battle_result_code
    L5_2 = L5_2.lose
    if L4_2 == L5_2 then
      L4_2 = L1_2.hero_info
      L4_2.stars = 0
      L4_2 = L1_2.enemy_info
      L5_2 = math
      L5_2 = L5_2.max
      L6_2 = 1
      L7_2 = L1_2.dead_enemies
      L7_2 = 3 - L7_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.stars = L5_2
      L4_2 = L1_2.enemy_info
      L4_2.is_win = true
    else
      L4_2 = L1_2.enemy_info
      L4_2.is_win = false
      L4_2 = L1_2.hero_info
      L4_2.is_win = false
      L4_2 = L1_2.enemy_info
      L4_2.stars = 0
      L4_2 = L1_2.hero_info
      L4_2.stars = 0
    end
  end
  L4_2 = L8_1.set_pvp_battle_traning_result
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L7_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L5_2 = L5_2.training_progress
  L5_2 = L5_2 + 1
  L6_2 = L7_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.execute
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = {}
    L7_2 = A0_2._stat_mechanics
    L6_2.mechanics = L7_2
    L6_2.value = 0
    L7_2 = L1_2.alive_heroes
    L6_2.count = L7_2
    L7_2 = "traning_"
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L6_2.k1 = L7_2
    L6_2.k2 = 0
    L7_2 = L2_2.result
    L8_2 = L6_1.battle_result_code
    L8_2 = L8_2.win
    if L7_2 == L8_2 then
      L7_2 = L1_2.hero_info
      L7_2 = L7_2.stars
      L6_2.sub_type = L7_2
    end
    L7_2 = application
    L7_2 = L7_2.stat
    L8_2 = L7_2
    L7_2 = L7_2.send_event
    L9_2 = A0_2.battle
    L9_2 = L9_2.model
    L10_2 = L9_2
    L9_2 = L9_2.get_result_status_for_stats
    L11_2 = false
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = ipairs
    L8_2 = L1_2.heroes
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    end
    L7_2 = L4_2.rewards
    if L7_2 then
      L7_2 = next
      L8_2 = L4_2.rewards
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = L2_1.stat_rewards
        L8_2 = L4_2.rewards
        L9_2 = A0_2.mechanics
        L7_2(L8_2, L9_2)
      end
    end
  else
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "failed set_pvp_battle_result"
    L6_2(L7_2)
  end
  L1_2.log = L2_2
  L6_2 = L4_2.chest_reward_id
  L1_2.chest_id = L6_2
  L6_2 = L4_2.chest_level
  L1_2.chest_level = L6_2
  L6_2 = L4_2.chest_league
  L1_2.chest_league = L6_2
  L1_2.no_replay = true
  L1_2.is_train = true
  L1_2.my_log = true
  L6_2 = application
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L10_1
    L1_3 = L1_2
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = {}
    L2_3 = {}
    L3_3 = L4_2.chest_index
    if L3_3 then
      L3_3 = {}
      L4_3 = L4_2.chest_index
      L3_3.idx = L4_3
      L5_3 = L0_3
      L4_3 = L0_3.get_chest_pos
      L4_3 = L4_3(L5_3)
      L3_3.pos = L4_3
    end
    L2_3.chest = L3_3
    L1_3.pvp_arena_battle_end = L2_3
    L2_3 = L5_1
    L3_3 = L2_3
    L2_3 = L2_3.pop_current
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
  end
  
  L6_2(L7_2, L8_2)
end

L16_1.on_complete = L17_1
L17_1 = L4_1.send_emoji
L16_1.send_emoji = L17_1
L17_1 = L4_1.on_emoji_btn_compliment
L16_1.on_emoji_btn_compliment = L17_1
L17_1 = L4_1.on_emoji_btn_sorrow
L16_1.on_emoji_btn_sorrow = L17_1
L17_1 = L4_1.on_emoji_btn_fury
L16_1.on_emoji_btn_fury = L17_1
L17_1 = L4_1.on_emoji_btn_joy
L16_1.on_emoji_btn_joy = L17_1
L17_1 = L4_1.on_emoji_btn_1
L16_1.on_emoji_btn_1 = L17_1
L17_1 = L4_1.on_emoji_btn_2
L16_1.on_emoji_btn_2 = L17_1
L17_1 = L4_1.on_emoji_btn_3
L16_1.on_emoji_btn_3 = L17_1
L17_1 = L4_1.on_emoji_btn_4
L16_1.on_emoji_btn_4 = L17_1
L17_1 = L4_1.on_emoji_btn_5
L16_1.on_emoji_btn_5 = L17_1
L17_1 = L4_1.on_emoji_btn_6
L16_1.on_emoji_btn_6 = L17_1
L17_1 = L4_1.on_emoji_btn_open
L16_1.on_emoji_btn_open = L17_1
L17_1 = L4_1.on_emoji_btn_disable
L16_1.on_emoji_btn_disable = L17_1
L17_1 = L4_1.close_emoji
L16_1.close_emoji = L17_1
L17_1 = L4_1.on_mouse_down
L16_1.on_mouse_down = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.bind_emoji_speech
  L1_2(L2_2)
  L1_2 = A0_2.pvp_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "emoji_btn_open"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = pairs
  L2_2 = L16_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = type
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    if L6_2 == "function" then
      L6_2 = string
      L6_2 = L6_2.match
      L7_2 = L4_2
      L8_2 = "on_(emoji_btn_.+)"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L7_2 = A0_2.pvp_gui
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        if not L7_2 then
          L8_2 = log
          L8_2 = L8_2.error
          L9_2 = "not found emoji btn"
          L10_2 = L6_2
          L8_2(L9_2, L10_2)
        else
          L9_2 = L7_2
          L8_2 = L7_2.eventMouseButtonPressed
          
          function L10_2(A0_3)
            local L1_3, L2_3, L3_3
            L1_3 = L5_2
            L2_3 = A0_2
            L3_3 = A0_3
            L1_3(L2_3, L3_3)
          end
          
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
end

L16_1.bind_emoji_btns = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = "auto_battle"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_autoplay_available
  L3_2 = L3_2(L4_2)
  if not L3_2 or not L2_2 then
    L2_2 = false
  end
  L3_2 = A0_2.battle
  L3_2.autoplay = L2_2
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "autoplay"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.stateSelected = L2_2
  L4_2 = L1_2
  L3_2 = L1_2.get_user_profile_data
  L5_2 = "speedup_battle"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_speedup_available
  L4_2 = L4_2(L5_2)
  if L4_2 and L3_2 then
    L4_2 = A0_2.speedup_manager
    L5_2 = L4_2
    L4_2 = L4_2.increase_speed
    L4_2(L5_2)
  else
    L4_2 = A0_2.speedup_manager
    L5_2 = L4_2
    L4_2 = L4_2.set_default_speed
    L4_2(L5_2)
  end
end

L16_1.load_profile_settings = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.speedup_manager
  L2_2 = L1_2
  L1_2 = L1_2.save_profile_speedup
  L1_2(L2_2)
end

L16_1.save_profile_speedup = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "autoplay"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L7_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "auto_battle"
  L5_2 = L1_2.stateSelected
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.save_profile_autoplay = L17_1
return L16_1
