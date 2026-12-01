local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.local_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.player_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "scenes.base_battle_scene"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.resource_label"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "scenes.battle_emoji"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "scenes.pvp_arena_battle_scene"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_manager"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L3_1
L11_1 = L11_1(L12_1)
L11_1.name = "LocalBattleScene"
L12_1 = L8_1.on_unit_dead
L11_1.on_unit_dead = L12_1
L12_1 = L8_1.send_emoji
L11_1.send_emoji = L12_1
L12_1 = L8_1.on_emoji_btn_compliment
L11_1.on_emoji_btn_compliment = L12_1
L12_1 = L8_1.on_emoji_btn_sorrow
L11_1.on_emoji_btn_sorrow = L12_1
L12_1 = L8_1.on_emoji_btn_fury
L11_1.on_emoji_btn_fury = L12_1
L12_1 = L8_1.on_emoji_btn_joy
L11_1.on_emoji_btn_joy = L12_1
L12_1 = L8_1.on_emoji_btn_1
L11_1.on_emoji_btn_1 = L12_1
L12_1 = L8_1.on_emoji_btn_2
L11_1.on_emoji_btn_2 = L12_1
L12_1 = L8_1.on_emoji_btn_3
L11_1.on_emoji_btn_3 = L12_1
L12_1 = L8_1.on_emoji_btn_4
L11_1.on_emoji_btn_4 = L12_1
L12_1 = L8_1.on_emoji_btn_5
L11_1.on_emoji_btn_5 = L12_1
L12_1 = L8_1.on_emoji_btn_6
L11_1.on_emoji_btn_6 = L12_1
L12_1 = L8_1.on_emoji_btn_open
L11_1.on_emoji_btn_open = L12_1
L12_1 = L8_1.on_emoji_btn_disable
L11_1.on_emoji_btn_disable = L12_1
L12_1 = L8_1.close_emoji
L11_1.close_emoji = L12_1
L12_1 = L8_1.on_mouse_down
L11_1.on_mouse_down = L12_1
L12_1 = L8_1.is_autoplay_available
L11_1.is_autoplay_available = L12_1
L12_1 = L8_1.on_autoplay_block_MouseButtonClick
L11_1.on_autoplay_block_MouseButtonClick = L12_1
L12_1 = L8_1.is_speedup_unlocked
L11_1.is_speedup_unlocked = L12_1
L12_1 = L8_1.on_speedup_block_MouseButtonClick
L11_1.on_speedup_block_MouseButtonClick = L12_1
L12_1 = L8_1.save_profile_autoplay
L11_1.save_profile_autoplay = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.profile_field = "local_battle"
  L1_2 = pairs
  L2_2 = L7_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    A0_2[L4_2] = L5_2
  end
  L1_2 = L5_1.settings
  L1_2 = L1_2.pvp_emoji_count
  if not L1_2 then
    L1_2 = 20
  end
  A0_2._emoji_count = L1_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle_model
  L2_2 = L1_1
  L3_2 = assert
  L4_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.battle = L2_2
end

L11_1.create_battle = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2
  L3_2 = L2_2.battle
  A0_2.battle_model = L3_2
  L3_2 = L2_2.battle_at
  A0_2.battle_at = L3_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.present
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "_Main"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/battle/pvp_arena_screen.layout"
  L7_2 = ""
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  A0_2.pvp_gui = L4_2
  L4_2 = A0_2.pvp_gui
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L3_2.width
  L7_2 = L3_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "time"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.time_label = L4_2
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pause"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
  end
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "player_auras"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L5_2.position
  L7_2 = L7_2.left
  L7_2 = L7_2 + 45
  L8_2 = L5_2.position
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "opponent_auras"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.position
  L8_2 = L8_2.left
  L8_2 = L8_2 - 45
  L9_2 = L6_2.position
  L9_2 = L9_2.top
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L7_2 = L6_1
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "opponent_souls"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.opponent_souls_label = L7_2
  L7_2 = L6_1
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "player_souls"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.player_souls_label = L7_2
  L7_2 = L2_2.player_info
  L8_2 = L2_2.opponent_info
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/player_cell/player_cell.layout"
  L12_2 = ""
  L13_2 = A0_2.pvp_gui
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "hero"
  L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L9_2[1]
  L10_2 = L2_1.fill_info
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
  L14_2 = A0_2.pvp_gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "opponent"
  L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L10_2[1]
  L10_2 = L2_1.fill_info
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
  L11_2 = A0_2
  L10_2 = A0_2.bind_emoji_btns
  L10_2(L11_2)
  L10_2 = L4_1.instance
  L12_2 = L10_2
  L11_2 = L10_2.get_user_profile_data
  L13_2 = "auto_battle"
  L11_2 = L11_2(L12_2, L13_2)
  if not L11_2 then
    L11_2 = false
  end
  A0_2.autoplay_select = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.is_speedup_unlocked
  L11_2 = L11_2(L12_2)
  if L11_2 then
    L12_2 = L10_2
    L11_2 = L10_2.get_user_profile_data
    L13_2 = "speedup_battle"
    L11_2 = L11_2(L12_2, L13_2)
    if not L11_2 then
      L11_2 = false
    end
    A0_2.speedup_select = L11_2
    L11_2 = A0_2.gui
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "speedup"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.enabled = true
  end
  L11_2 = L0_1.iif
  L12_2 = A0_2.battle
  L12_2 = L12_2.model
  L12_2 = L12_2.player_camp
  L13_2 = L10_1.camp
  L13_2 = L13_2.left
  L12_2 = L12_2 == L13_2
  L13_2 = A0_2.battle
  L13_2 = L13_2.model
  L13_2 = L13_2.left_camp_power
  L14_2 = A0_2.battle
  L14_2 = L14_2.model
  L14_2 = L14_2.right_camp_power
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  A0_2.player_power = L11_2
  L11_2 = L0_1.iif
  L12_2 = A0_2.battle
  L12_2 = L12_2.model
  L12_2 = L12_2.player_camp
  L13_2 = L10_1.camp
  L13_2 = L13_2.right
  L12_2 = L12_2 == L13_2
  L13_2 = A0_2.battle
  L13_2 = L13_2.model
  L13_2 = L13_2.left_camp_power
  L14_2 = A0_2.battle
  L14_2 = L14_2.model
  L14_2 = L14_2.right_camp_power
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  A0_2.enemy_power = L11_2
  L11_2 = A0_2.autoplay_select
  if L11_2 then
    L12_2 = A0_2
    L11_2 = A0_2.on_autoplay
    L11_2(L12_2)
  end
  L11_2 = A0_2.speedup_select
  if L11_2 then
    L12_2 = A0_2
    L11_2 = A0_2.on_speedup
    L11_2(L12_2)
  end
end

L11_1.present = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.load_profile_settings = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L11_1.is_autoplay_visible = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L11_1.is_speedup_visible = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle
  if L2_2 then
    L2_2 = A0_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.update_background
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_emoji_speech
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.update = L12_1

function L12_1(A0_2, A1_2)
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

L11_1.on_hero_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.pvp_gui
  L1_2.enabled = false
  L1_2 = L4_1.instance
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = {}
    L1_3 = A0_2.battle_model
    L2_3 = L1_3
    L1_3 = L1_3.get_log
    L1_3 = L1_3(L2_3)
    L0_3.log = L1_3
    L1_3 = A0_2.player_info
    L0_3.player_data = L1_3
    L1_3 = A0_2.opponent_info
    L0_3.opponent_data = L1_3
    L1_3 = A0_2.player_power
    L0_3.player_power = L1_3
    L1_3 = A0_2.enemy_power
    L0_3.enemy_power = L1_3
    L1_3 = require
    L2_3 = "window.local_battle_end_modal"
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3
    L3_3 = L0_3
    L2_3 = L2_3(L3_3)
    L4_3 = L2_3
    L3_3 = L2_3.show
    L3_3(L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.wait_close
    L3_3(L4_3)
    L3_3 = L9_1
    L4_3 = L3_3
    L3_3 = L3_3.pop_current
    L5_3 = {}
    L3_3(L4_3, L5_3)
  end
  
  L2_2(L3_2, L4_2)
end

L11_1.on_complete = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.bind_emoji_speech
  L1_2(L2_2)
  L1_2 = pairs
  L2_2 = L11_1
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
  L1_2 = A0_2.pvp_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "emoji_btn_open"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2.visible = false
  end
end

L11_1.bind_emoji_btns = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "speedup"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "speedup_battle"
    L5_2 = L1_2.stateSelected
    L2_2(L3_2, L4_2, L5_2)
  end
end

L11_1.save_profile_speedup = L12_1
return L11_1
