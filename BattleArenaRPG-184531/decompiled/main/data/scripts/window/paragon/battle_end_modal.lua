local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.icon"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.counter"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.player_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.units_controller"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.pet_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.battle_end_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.item_cell"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.modifiers"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "paragon.battle_end"
L16_1 = L12_1.show_stars
L15_1.show_stars = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L15_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/battle_end/paragon_window.layout"
  L3_2 = A1_2.log
  A0_2.log = L3_2
  L3_2 = A1_2.opponent_id
  A0_2.opponent_id = L3_2
  L3_2 = A1_2.result
  A0_2.result = L3_2
  A0_2.drop = A2_2
  L3_2 = {}
  A0_2.drop_resources = L3_2
  L3_2 = {}
  L4_2 = L0_1.copy
  L5_2 = A1_2.player_data
  L4_2 = L4_2(L5_2)
  L3_2.player_data = L4_2
  L4_2 = L0_1.copy
  L5_2 = A1_2.opponent_data
  L4_2 = L4_2(L5_2)
  L3_2.opponent_data = L4_2
  A0_2.stat_info = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.prepare_player_data
  L5_2 = A1_2.player_data
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.player_data = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.prepare_player_data
  L5_2 = A1_2.opponent_data
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.opponent_data = L3_2
  A0_2.data = A1_2
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L15_1.get_drop_resources = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L10_1.set_full_fields
    L9_2 = L7_2
    L10_2 = A1_2
    L11_2 = {}
    L11_2.reused = true
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  A1_2.units = L2_2
  return A1_2
end

L15_1.prepare_player_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_player
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "ui/player_cell/player_cell.layout"
  L5_2 = A0_2.player_data
  L6_2 = A0_2.result
  L6_2 = L6_2.code
  L7_2 = L3_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.result
  L7_2 = L7_2.code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.win
  L7_2 = L7_2 == L8_2
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_player
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "ui/player_cell/opponent_player_cell.layout"
  L5_2 = A0_2.opponent_data
  L6_2 = A0_2.result
  L6_2 = L6_2.code
  L7_2 = L3_1.battle_result_code
  L7_2 = L7_2.timeout
  L6_2 = L6_2 ~= L7_2
  L7_2 = A0_2.result
  L7_2 = L7_2.code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.lose
  L7_2 = L7_2 == L8_2
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.win
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_win_window
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.setup_lose_window
    L1_2(L2_2)
  end
end

L15_1.setup_window = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_gold"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_gold_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.VICTORY
  L1_2.caption = L2_2
  L2_2 = {}
  L3_2 = {}
  A0_2._stars = L3_2
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "star_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L2_2[L6_2] = L7_2
    L7_2 = L2_2[L6_2]
    L7_2.visible = false
    L7_2 = L2_2[L6_2]
    L8_2 = A0_2.result
    L8_2 = L8_2.stars
    L8_2 = L6_2 <= L8_2
    L7_2.enabled = L8_2
    L7_2 = L2_2[L6_2]
    L7_2 = L7_2.enabled
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._stars
      L9_2 = L2_2[L6_2]
      L7_2(L8_2, L9_2)
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rewards_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "trophies_lb"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L5_2 = A0_2
  L4_2 = A0_2.reward_animation
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
end

L15_1.setup_win_window = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.timeout
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.result
    L1_2 = L1_2.code
    L2_2 = L3_1.battle_result_code
    L2_2 = L2_2.draw
    if L1_2 ~= L2_2 then
      goto lbl_31
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_font"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.changeWidgetSkin
  L3_2 = "ng_battle_end_header_green"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_green_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.DRAW
  L1_2.caption = L2_2
  goto lbl_48
  ::lbl_31::
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_font"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.changeWidgetSkin
  L3_2 = "ng_battle_end_header_blue"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "ng_header_blue_label"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.FAILED
  L1_2.caption = L2_2
  ::lbl_48::
  L1_2 = 1
  L2_2 = 3
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "star_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "trophies_lb"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "btn_cont"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.height
  L3_2 = L3_2 + 14
  L3_2 = L3_2 + 4
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L2_2.left
  L6_2 = L2_2.top
  L6_2 = L6_2 - L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.position = L4_2
  L4_2 = A0_2.root
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = A0_2.root
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L7_2 = A0_2.root
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L7_2 = L7_2 - L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.center_root
  L4_2(L5_2)
end

L15_1.setup_lose_window = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rewards_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.paragon
  L7_2 = L5_2
  L6_2 = L5_2.get_opponent_rewards
  L8_2 = A0_2.opponent_id
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L14_1.has_modifier
  L9_2 = L4_2
  L10_2 = "paragon_mana_drop"
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = ""
  if L8_2 then
    L9_2 = "#00ff00"
  end
  L10_2 = 0
  L11_2 = 4
  L12_2 = L3_2.size
  L12_2 = L12_2.width
  L13_2 = #L6_2
  L14_2 = {}
  L15_2 = L3_2.size
  L15_2 = L15_2.width
  L15_2 = L11_2 + L15_2
  L15_2 = L13_2 * L15_2
  L16_2 = L3_2.size
  L16_2 = L16_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L3_2.size = L14_2
  L14_2 = L2_2.size
  L14_2 = L14_2.width
  L15_2 = L13_2 * L12_2
  L14_2 = L14_2 - L15_2
  L15_2 = L13_2 - 1
  L15_2 = L15_2 * L11_2
  L14_2 = L14_2 - L15_2
  L14_2 = L14_2 / 2
  L15_2 = {}
  L16_2 = L14_2
  L17_2 = L3_2.position
  L17_2 = L17_2.top
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L3_2.position = L15_2
  L15_2 = 1
  L16_2 = #L6_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = L6_2[L18_2]
    L21_2 = L3_2
    L20_2 = L3_2.findWidget
    L22_2 = "coins_container_"
    L23_2 = L18_2
    L22_2 = L22_2 .. L23_2
    L20_2 = L20_2(L21_2, L22_2)
    L21_2 = L3_1.reward_type
    L21_2 = L21_2._tostring
    L22_2 = L19_2.type
    L21_2 = L21_2[L22_2]
    L22_2 = L13_1.resource_cell
    L23_2 = L20_2
    L24_2 = {}
    L24_2.resource_name = L21_2
    L22_2(L23_2, L24_2)
    L22_2 = {}
    L23_2 = L10_2
    L24_2 = 0
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L20_2.position = L22_2
    L22_2 = L20_2.size
    L22_2 = L22_2.width
    L22_2 = L10_2 + L22_2
    L10_2 = L22_2 + L11_2
  end
  L15_2 = A0_2.thread
  L16_2 = L15_2
  L15_2 = L15_2.AddThread
  
  function L17_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = L0_1.pause
    L1_3 = 0.2
    L0_3(L1_3)
    L0_3 = A1_2
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_stars
      L2_3 = A1_2
      L0_3 = L0_3(L1_3, L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait
      L1_3(L2_3)
    end
    L0_3 = 1
    L1_3 = L6_2
    L1_3 = #L1_3
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = A0_2.drop
      if L4_3 then
        L4_3 = A0_2.drop
        L4_3 = L4_3.get_locker
        if L4_3 then
          L4_3 = A0_2.drop
          L5_3 = L4_3
          L4_3 = L4_3.get_locker
          L6_3 = L3_1.reward_type
          L6_3 = L6_3._tostring
          L7_3 = L6_2[L3_3]
          L7_3 = L7_3.type
          L6_3 = L6_3[L7_3]
          L4_3 = L4_3(L5_3, L6_3)
        end
      end
      if L4_3 then
        L6_3 = L4_3
        L5_3 = L4_3.get_diff
        L5_3 = L5_3(L6_3)
        if L5_3 then
          goto lbl_40
        end
      end
      L5_3 = 0
      ::lbl_40::
      L6_3 = L3_2
      L7_3 = L6_3
      L6_3 = L6_3.findWidget
      L8_3 = "coins_container_"
      L9_3 = L3_3
      L8_3 = L8_3 .. L9_3
      L6_3 = L6_3(L7_3, L8_3)
      if 0 < L5_3 then
        L6_3.visible = true
        L7_3 = L6_1.animate_widget
        L8_3 = L6_3
        L7_3(L8_3)
        L8_3 = L6_3
        L7_3 = L6_3.findWidget
        L9_3 = "x_value"
        L7_3 = L7_3(L8_3, L9_3)
        L8_3 = L8_1
        L9_3 = {}
        L10_3 = A0_2
        L9_3.window = L10_3
        L9_3.object = L7_3
        
        function L10_3(A0_4)
          local L1_4, L2_4, L3_4, L4_4
          L1_4 = L9_2
          L2_4 = "x"
          L3_4 = L7_1.int_to_string
          L4_4 = A0_4
          L3_4 = L3_4(L4_4)
          L1_4 = L1_4 .. L2_4 .. L3_4
          return L1_4
        end
        
        L9_3.format = L10_3
        L8_3 = L8_3(L9_3)
        L9_3 = L8_3
        L8_3 = L8_3.set_target
        L10_3 = L5_3
        L8_3(L9_3, L10_3)
        L8_3 = table
        L8_3 = L8_3.insert
        L9_3 = A0_2.drop_resources
        L10_3 = {}
        L10_3.locker = L4_3
        L11_3 = L5_1.absolute_center
        L12_3 = L7_3
        L11_3 = L11_3(L12_3)
        L10_3.start_pos = L11_3
        L10_3.count = L5_3
        L8_3(L9_3, L10_3)
        if L4_3 then
          L8_3 = A0_2.drop
          L9_3 = L8_3
          L8_3 = L8_3.remove_locker
          L10_3 = L4_3
          L8_3(L9_3, L10_3)
        end
      end
    end
  end
  
  L15_2(L16_2, L17_2)
end

L15_1.reward_animation = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = A2_2
  L9_2 = ""
  L10_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "flag"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L8_2 = L6_2
  L7_2 = L6_2.getUserString
  L9_2 = "mirror"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2 == "true"
  if L7_2 then
    L8_2 = {}
    L9_2 = A1_2.width
    L10_2 = L6_2.width
    L9_2 = L9_2 - L10_2
    L9_2 = L9_2 - 6
    L10_2 = 6
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L6_2.position = L8_2
  else
    L8_2 = {}
    L9_2 = 6
    L10_2 = 6
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L6_2.position = L8_2
  end
  L8_2 = L9_1.fill_info
  L9_2 = A3_2
  L10_2 = A1_2
  L11_2 = A5_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L15_1.setup_units
  L9_2 = A1_2
  L10_2 = A3_2.units
  L11_2 = L7_2
  L12_2 = A3_2.is_opponent
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L15_1.setup_player = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L10_1.filter_heroes
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L10_1.setup_units_panel
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.container = L7_2
  L6_2.units = L4_2
  if A3_2 then
    L7_2 = "ui/spaceport/opp_hero_cell_battle_end.layout"
    if L7_2 then
      goto lbl_17
    end
  end
  L7_2 = "ui/spaceport/hero_cell_battle_end.layout"
  ::lbl_17::
  L6_2.hero_layout = L7_2
  if A3_2 then
    L7_2 = "ui/spaceport/opp_hero_cell_battle_end.layout"
    if L7_2 then
      goto lbl_24
    end
  end
  L7_2 = "ui/spaceport/hero_cell_battle_end.layout"
  ::lbl_24::
  L6_2.pet_layout = L7_2
  L7_2 = {}
  L7_2.mirror = A2_2
  L6_2.flags = L7_2
  L7_2 = L15_1.setup_unit
  L6_2.setup_item = L7_2
  L6_2.on_unit_click = "default"
  L5_2(L6_2)
end

L15_1.setup_units = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  L3_2 = L3_2 ~= L4_2
  if L3_2 then
    L4_2 = L4_1
    if L4_2 then
      goto lbl_14
    end
  end
  L4_2 = L11_1
  ::lbl_14::
  L5_2 = L4_2.fill_layout
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "hero_cell"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A1_2.hp_percent
  if 0 < L5_2 then
    L5_2 = L4_2.set_alive
    L6_2 = A0_2
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.findWidget
    L7_2 = "hp_progress"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A1_2.hp_percent
    L5_2.progressPosition = L6_2
    L6_2 = A0_2
    L5_2 = A0_2.findWidget
    L7_2 = "mp_progress"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A1_2.mp_percent
      L5_2.progressPosition = L6_2
    end
  else
    L5_2 = L4_2.set_dead
    L7_2 = A0_2
    L6_2 = A0_2.findWidget
    L8_2 = "container"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L5_2(L6_2, L7_2, L8_2)
  end
end

L15_1.setup_unit = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = {}
  L3_2 = L0_1.copy
  L4_2 = A0_2.log
  L4_2 = L4_2.heroes
  L3_2 = L3_2(L4_2)
  L2_2.heroes = L3_2
  L3_2 = L0_1.copy
  L4_2 = A0_2.log
  L4_2 = L4_2.enemies
  L3_2 = L3_2(L4_2)
  L2_2.enemies = L3_2
  L3_2 = L0_1.copy
  L4_2 = A0_2.stat_info
  L4_2 = L4_2.player_data
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.copy
  L5_2 = A0_2.stat_info
  L5_2 = L5_2.opponent_data
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.result
  L5_2 = L5_2.stars
  L3_2.stars = L5_2
  L5_2 = A0_2.result
  L5_2 = L5_2.stars
  L4_2.stars = L5_2
  L2_2.hero_info = L3_2
  L2_2.enemy_info = L4_2
  L2_2.type = "paragon"
  L5_2 = A0_2.log
  L2_2.log = L5_2
  L2_2.my_log = true
  L5_2 = require
  L6_2 = "window.fight_stat.fight_stat_controller"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.show_stat_wnd
  L7_2 = L2_2
  L6_2(L7_2)
end

L15_1.on_statistic_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_next_MouseButtonClick = L16_1
return L15_1
