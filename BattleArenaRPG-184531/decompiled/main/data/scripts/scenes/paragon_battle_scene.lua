local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "scenes.base_battle_scene"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.edge_show"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.player_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "battle.boss_hero_button"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.paragon"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.paragon_battle"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "battle.paragon_battle"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.random"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "platform.social"
L15_1 = L15_1(L16_1)
L16_1 = 1
L17_1 = L0_1.class
L18_1 = L3_1
L17_1 = L17_1(L18_1)
L17_1.name = "ParagonBattleScene"

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "paragon_battle"
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "ParagonBattleScene create_battle"
  L1_2(L2_2)
  L1_2 = L10_1.create
  L2_2 = A0_2.opponent_id
  L3_2 = A0_2.opponent_config
  L3_2 = L3_2.seed
  L4_2 = L5_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.opponent_config
  L6_2 = L5_1.instance
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.heroes_data
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_right_camp
  L4_2 = A0_2.enemies_data
  L2_2(L3_2, L4_2)
  L2_2 = L11_1
  L3_2 = L1_2
  L4_2 = nil
  L5_2 = A0_2.background
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.battle = L2_2
end

L17_1.create_battle = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = assert
  L3_2 = A1_2.opponent_uid
  L2_2 = L2_2(L3_2)
  A0_2.opponent_id = L2_2
  L2_2 = {}
  L3_2 = "paragon"
  L2_2[1] = L3_2
  A0_2.stat_mechanics = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_heroes_data
  L4_2 = A1_2.heroes
  L5_2 = "paragon"
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_enemies_data
  L4_2 = A0_2.opponent_id
  L2_2(L3_2, L4_2)
  L2_2 = L1_1.paragon_settings
  L2_2 = L2_2.battle_bg
  A0_2.background = L2_2
  L2_2 = L17_1.baseclass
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
  L5_2 = "ui/battle/spaceport_screen.layout"
  L6_2 = ""
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.battle_gui = L3_2
  L3_2 = A0_2.battle_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2.battle_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.time_label = L3_2
  L3_2 = A0_2.battle_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pause"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = true
    L5_2 = L3_2
    L4_2 = L3_2.eventMouseButtonClick
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_pause
      L0_3(L1_3)
    end
    
    L4_2(L5_2, L6_2)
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
  L6_2 = L5_1.instance
  L8_2 = L6_2
  L7_2 = L6_2.get_me
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = A0_2.opponent_config
  L9_2 = L9_2.level
  L8_2.level = L9_2
  L9_2 = TRSTR
  L9_2 = L9_2["paragon.opponent_name"]
  L8_2.name = L9_2
  L8_2.vip_level = 1
  L9_2 = A0_2.opponent_config
  L9_2 = L9_2.avatar
  L8_2.avatar = L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/player_cell/player_cell.layout"
  L12_2 = ""
  L13_2 = A0_2.battle_gui
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "hero"
  L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L9_2[1]
  L10_2 = L7_1.fill_info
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
  L14_2 = A0_2.battle_gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "opponent"
  L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L10_2[1]
  L10_2 = L7_1.fill_info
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
  L10_2 = L6_1.show_drop_down
  L11_2 = A0_2.battle_gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "hero"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L16_1
  L10_2(L11_2, L12_2)
  L10_2 = L6_1.show_drop_down
  L11_2 = A0_2.battle_gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "opponent"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L16_1
  L10_2(L11_2, L12_2)
  L10_2 = L6_1.show_drop_down
  L11_2 = A0_2.battle_gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "timer_container"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L16_1
  L10_2(L11_2, L12_2)
  L10_2 = L6_1.show_drop_up
  L11_2 = A0_2.gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "heroes"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L16_1
  L10_2(L11_2, L12_2)
  L10_2 = L6_1.show_drop_up
  L11_2 = A0_2.gui
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "heroes_bg"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L16_1
  L10_2(L11_2, L12_2)
end

L17_1.present = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = L5_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = nil
    L11_2 = L9_2.type
    L12_2 = L4_1.unit_type
    L12_2 = L12_2.hero
    if L11_2 ~= L12_2 then
      L11_2 = L9_2.type
      L12_2 = L4_1.unit_type
      L12_2 = L12_2.pet
      if L11_2 ~= L12_2 then
        goto lbl_27
      end
    end
    L11_2 = L3_2.model
    L11_2 = L11_2.paragon_heroes
    L12_2 = L9_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2
    L11_2 = L11_2.dump
    L11_2 = L11_2(L12_2)
    L10_2 = L11_2
    ::lbl_27::
    if L10_2 then
      L11_2 = L9_2.type
      L10_2.type = L11_2
      L10_2.selected_at = L4_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  A0_2.heroes_data = L2_2
end

L17_1.load_heroes_data = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L5_1.instance
  L3_2 = L9_1.get_opponent
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = {}
  A0_2.enemies_data = L5_2
  L5_2 = 1
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L4_2.enemies
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.level
    if L5_2 < L12_2 then
      L5_2 = L11_2.level
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L6_2
    L14_2 = L1_1
    L15_2 = L14_2
    L14_2 = L14_2.get_unit_icon
    L16_2 = L11_2.id
    L18_2 = L2_2
    L17_2 = L2_2.server_time
    L17_2, L18_2 = L17_2(L18_2)
    L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L12_2 = L11_2.active_skin
    if L12_2 then
      L12_2 = L1_1.skins
      L12_2 = L12_2.by_id
      L13_2 = L11_2.active_skin
      L12_2 = L12_2[L13_2]
      if L12_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L6_2
        L15_2 = L12_2.icon
        L13_2(L14_2, L15_2)
      end
    end
    L12_2 = L11_2.is_dead
    if not L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.enemies_data
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = L13_1
  L8_2 = L2_2.rand
  L8_2 = L8_2.seed
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = L4_2.negative_mod
  L8_2.negative_tag = L9_2
  L9_2 = L4_2.positive_mod
  L8_2.positive_tag = L9_2
  L9_2 = L4_2.start_id
  L8_2.seed = L9_2
  L8_2.level = L5_2
  L10_2 = L7_2
  L9_2 = L7_2.random_element
  L11_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.avatar = L9_2
  A0_2.opponent_config = L8_2
end

L17_1.load_enemies_data = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L17_1.is_autoplay_visible = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L17_1.is_speedup_visible = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level
  L1_2 = L1_2(L2_2)
  L2_2 = L14_1.get_vip_unlock_level
  L3_2 = "paragon_auto"
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2 >= L2_2
  return L3_2
end

L17_1.is_autoplay_available = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = require
  L2_2 = "ui.utils"
  L1_2 = L1_2(L2_2)
  L2_2 = L14_1.get_vip_unlock_level
  L3_2 = "paragon_auto"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "autoplay"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["paragon_battle.autoplay_popup"]
  L9_2 = L1_2.format_vip
  L10_2 = L2_2
  L9_2 = L9_2(L10_2)
  L7_2.vip_level = L9_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end

L17_1.on_autoplay_block_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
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

L17_1.on_hero_click = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.battle_gui
  L1_2.enabled = false
  L1_2 = L5_1.instance
  L2_2 = L15_1.send_gameplay_event
  if L2_2 then
    L2_2 = L15_1.send_gameplay_event
    L3_2 = "stop"
    L2_2(L3_2)
  end
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    L0_3 = A0_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3
    L0_3 = L0_3.get_log
    L0_3 = L0_3(L1_3)
    L1_3 = L12_1.set_paragon_battle_result
    L2_3 = {}
    L3_3 = L0_3.result
    L2_3.result_code = L3_3
    L2_3.log = L0_3
    L3_3 = A0_2.opponent_id
    L2_3.opponent_uid = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.execute_drop
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    if not L2_3 then
      L3_3 = L2_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3.ERROR
      L4_3.title = L5_3
      L5_3 = L1_2.guild
      L5_3 = L5_3.format_error_message
      L6_3 = state
      L7_3 = "guild_expedition.failed_finish"
      L5_3 = L5_3(L6_3, L7_3)
      L4_3.text = L5_3
      L3_3(L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.pop_delayed
      L3_3(L4_3)
      return
    end
    L3_3 = L9_1.get_opponent
    L4_3 = L1_2
    L5_3 = A0_2.opponent_id
    L3_3, L4_3 = L3_3(L4_3, L5_3)
    L5_3 = A0_2.battle
    L5_3 = L5_3.model
    L6_3 = L5_3
    L5_3 = L5_3.is_win
    L5_3 = L5_3(L6_3)
    if L5_3 then
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.send_event
      L7_3 = "battle_win"
      L8_3 = {}
      L9_3 = "paragon"
      L10_3 = tostring
      L11_3 = L4_3.opponent_type
      L10_3 = L10_3(L11_3)
      L8_3.k1 = L10_3
      L10_3 = A0_2.battle
      L10_3 = L10_3.model
      L11_3 = L10_3
      L10_3 = L10_3.get_player_alive_count
      L10_3 = L10_3(L11_3)
      L8_3.count = L10_3
      L8_3[1] = L9_3
      L5_3(L6_3, L7_3, L8_3)
    else
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.send_event
      L7_3 = A0_2.battle
      L7_3 = L7_3.model
      L8_3 = L7_3
      L7_3 = L7_3.get_result_status_for_stats
      L9_3 = true
      L7_3 = L7_3(L8_3, L9_3)
      L8_3 = {}
      L9_3 = "paragon"
      L10_3 = tostring
      L11_3 = L4_3.opponent_type
      L10_3 = L10_3(L11_3)
      L8_3.k1 = L10_3
      L10_3 = A0_2.battle
      L10_3 = L10_3.model
      L11_3 = L10_3
      L10_3 = L10_3.get_player_alive_count
      L10_3 = L10_3(L11_3)
      L8_3.count = L10_3
      L8_3[1] = L9_3
      L5_3(L6_3, L7_3, L8_3)
    end
    L5_3 = {}
    L6_3 = "paragon_mana"
    L7_3 = "paragon_mana2"
    L5_3[1] = L6_3
    L5_3[2] = L7_3
    L6_3 = L2_3.get_locker
    if L6_3 then
      L6_3 = ipairs
      L7_3 = L5_3
      L6_3, L7_3, L8_3 = L6_3(L7_3)
      for L9_3, L10_3 in L6_3, L7_3, L8_3 do
        L12_3 = L2_3
        L11_3 = L2_3.get_locker
        L13_3 = L10_3
        L11_3 = L11_3(L12_3, L13_3)
        if not L11_3 then
          L11_3 = nil
        end
        if L11_3 then
          L13_3 = L11_3
          L12_3 = L11_3.get_diff
          L12_3 = L12_3(L13_3)
          if L12_3 then
            goto lbl_108
          end
        end
        L12_3 = 0
        ::lbl_108::
        if 0 < L12_3 then
          L13_3 = {}
          L14_3 = "paragon"
          L13_3.k1 = "battle"
          L13_3.type = L10_3
          L13_3.count = L12_3
          L15_3 = L1_2.model
          L15_3 = L15_3.user
          L15_3 = L15_3.resources
          L15_3 = L15_3[L10_3]
          L13_3.value = L15_3
          L13_3[1] = L14_3
          L14_3 = application
          L14_3 = L14_3.stat
          L15_3 = L14_3
          L14_3 = L14_3.send_event
          L16_3 = "gain"
          L17_3 = L13_3
          L14_3(L15_3, L16_3, L17_3)
        end
      end
    end
    L6_3 = A0_2.battle
    L6_3 = L6_3.model
    L7_3 = L6_3
    L6_3 = L6_3.is_canceled
    L6_3 = L6_3(L7_3)
    if L6_3 then
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.pop_delayed
      L6_3(L7_3)
      return
    end
    L6_3 = {}
    L7_3 = A0_2.player_info
    L6_3.player_data = L7_3
    L7_3 = L6_3.player_data
    L8_3 = L0_3.heroes
    L7_3.units = L8_3
    L7_3 = A0_2.opponent_info
    L6_3.opponent_data = L7_3
    L7_3 = L6_3.opponent_data
    L8_3 = L0_3.enemies
    L7_3.units = L8_3
    L7_3 = A0_2.opponent_id
    L6_3.opponent_id = L7_3
    L6_3.log = L0_3
    L7_3 = {}
    L6_3.result = L7_3
    L7_3 = L6_3.result
    L8_3 = L0_3.result
    L7_3.code = L8_3
    L7_3 = L6_3.result
    L8_3 = A0_2.battle
    L8_3 = L8_3.model
    L9_3 = L8_3
    L8_3 = L8_3.get_stars
    L8_3 = L8_3(L9_3)
    L7_3.stars = L8_3
    L7_3 = require
    L8_3 = "window.paragon.battle_end_modal"
    L7_3 = L7_3(L8_3)
    L8_3 = L7_3
    L9_3 = L6_3
    L10_3 = L2_3
    L8_3 = L8_3(L9_3, L10_3)
    L10_3 = L8_3
    L9_3 = L8_3.show
    L9_3(L10_3)
    L10_3 = L8_3
    L9_3 = L8_3.wait_close
    L9_3(L10_3)
    L10_3 = L2_3
    L9_3 = L2_3.free
    L9_3(L10_3)
    L10_3 = L8_3
    L9_3 = L8_3.get_drop_resources
    L9_3 = L9_3(L10_3)
    L10_3 = next
    L11_3 = L9_3
    L10_3 = L10_3(L11_3)
    if not L10_3 then
      L9_3 = nil
    end
    L10_3 = require
    L11_3 = "ui.scene_manager"
    L10_3 = L10_3(L11_3)
    L12_3 = L10_3
    L11_3 = L10_3.pop_current
    L13_3 = {}
    L13_3.drop_resources = L9_3
    L11_3(L12_3, L13_3)
  end
  
  L2_2(L3_2, L4_2)
end

L17_1.on_complete = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1.instance
  L2_2 = L9_1.get_opponent
  L3_2 = L1_2
  L4_2 = A0_2.args
  L4_2 = L4_2.opponent_uid
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "battle_start"
  L7_2 = L0_1.merge
  L8_2 = L17_1.get_stat_data
  L8_2 = L8_2()
  L9_2 = {}
  L10_2 = A0_2.args
  L10_2 = L10_2.heroes
  L10_2 = #L10_2
  L9_2.count = L10_2
  L10_2 = tostring
  L11_2 = L3_2.opponent_type
  L10_2 = L10_2(L11_2)
  L9_2.k1 = L10_2
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
end

L17_1.send_start_stat = L18_1

function L18_1()
  local L0_2, L1_2
  L0_2 = {}
  L0_2.mechanics = "paragon"
  return L0_2
end

L17_1.get_stat_mechanics = L18_1

function L18_1()
  local L0_2, L1_2
  L0_2 = L17_1.get_stat_mechanics
  L0_2 = L0_2()
  return L0_2
end

L17_1.get_stat_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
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
  L3_2 = A0_2
  L2_2 = A0_2.setup_heroes_buttons_impl
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_sorted_heroes
  L7_2 = A0_2.battle
  L7_2 = L7_2.model
  L7_2 = L7_2.player_camp
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.heroes = L5_2
  L4_2.container = L1_2
  L5_2 = tonumber
  L7_2 = L1_2
  L6_2 = L1_2.getUserString
  L8_2 = "HeroSpace"
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.hero_space = L5_2
  L4_2.button_layout = "ui/guild/guild_boss_battle_hero.layout"
  L5_2 = A0_2._start_heroes_align
  L4_2.start_align = L5_2
  L5_2 = A0_2._next_heroes_align
  L4_2.next_align = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.heroes_buttons = L2_2
end

L17_1.setup_heroes_buttons = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L17_1.baseclass
  L3_2 = L3_2.update_hero_widget
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "arrow"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
    L4_2 = ipairs
    L5_2 = A2_2.model
    L5_2 = L5_2.def
    L5_2 = L5_2.tags
    if not L5_2 then
      L5_2 = {}
    end
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.opponent_config
      L9_2 = L9_2.negative_tag
      if L8_2 == L9_2 then
        L3_2.visible = true
        L9_2 = images
        L9_2 = L9_2.icons
        L9_2 = L9_2.arrow_down
        L3_2.image = L9_2
        break
      else
        L9_2 = A0_2.opponent_config
        L9_2 = L9_2.positive_tag
        if L8_2 == L9_2 then
          L3_2.visible = true
          L9_2 = images
          L9_2 = L9_2.icons
          L9_2 = L9_2.arrow_up_new
          L3_2.image = L9_2
          break
        end
      end
    end
  end
end

L17_1.update_hero_widget = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = L8_1
  return L1_2
end

L17_1.find_hero_bnt_class = L18_1
return L17_1
