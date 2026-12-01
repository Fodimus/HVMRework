local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L11_1 = "ui.anim.chest"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.units_controller"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.pet_cell"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "spaceport_battle_end"

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L13_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/battle_end/spaceport_window.layout"
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "reward_container"
  L4_2.layout = "ui/battle_end/arena_rewards.layout"
  L3_2[1] = L4_2
  A0_2.layout_subitems = L3_2
  L3_2 = A1_2.log
  A0_2.log = L3_2
  L3_2 = A1_2.battle_bg
  A0_2.battle_bg = L3_2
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
  L3_2 = A1_2.chest
  L3_2 = L3_2.type
  A0_2.chest_type = L3_2
  L3_2 = A1_2.chest
  L3_2 = L3_2.level
  A0_2.chest_level = L3_2
  A0_2.data = A1_2
  L3_2 = require
  L4_2 = "window.battle_end_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.show_stars
  A0_2.show_stars = L4_2
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L13_1.get_drop_resources = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L11_1.set_full_fields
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

L13_1.prepare_player_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L13_1.baseclass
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
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.win
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "reward_container"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2 = L1_2.height
    L1_2 = L1_2 / 2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "reward_container"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "player_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L3_2 = L2_2.top
    L3_2 = L3_2 + L1_2
    L2_2.top = L3_2
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "player_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.position = L2_2
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "opponent_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = L3_2.position
    L4_2 = L3_2.top
    L4_2 = L4_2 + L1_2
    L3_2.top = L4_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "opponent_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.position = L3_2
  end
end

L13_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.result
  L1_2 = L1_2.code
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = false
  L4_2 = L3_1.battle_result_code
  L4_2 = L4_2.win
  if L1_2 == L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "header_font"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.changeWidgetSkin
    L6_2 = "ng_battle_end_header_gold"
    L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L4_2 = L2_2.changeWidgetSkin
    L6_2 = "ng_header_gold_label"
    L4_2(L5_2, L6_2)
    L4_2 = TRSTR
    L4_2 = L4_2.VICTORY
    L2_2.caption = L4_2
    L4_2 = A0_2.chest_type
    L5_2 = A0_2.chest_level
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "league_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["pvp_arena.chest_descr"]
    L10_2 = TRSTR
    L11_2 = "chest."
    L12_2 = L4_2
    L13_2 = ".name"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L10_2 = L10_2[L11_2]
    L8_2.chest_type = L10_2
    L8_2.chest_level = L5_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "chest"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2.absolutePosition
    L8_2 = {}
    L9_2 = L6_2.width
    L9_2 = L9_2 / 2
    L10_2 = L6_2.height
    L10_2 = L10_2 * 0.75
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L9_2 = 0.6
    L10_2 = {}
    L11_2 = L7_2.left
    L12_2 = L8_2[1]
    L11_2 = L11_2 + L12_2
    L12_2 = L7_2.top
    L13_2 = L8_2[2]
    L12_2 = L12_2 + L13_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L11_2 = L10_1
    L11_2 = L11_2()
    L13_2 = L11_2
    L12_2 = L11_2.load
    L14_2 = {}
    L14_2.type = L4_2
    L14_2.widget = L6_2
    L14_2.pos = L8_2
    L14_2.scale = L9_2
    L15_2 = A0_2.thread
    L14_2.thread = L15_2
    L12_2(L13_2, L14_2)
    L13_2 = L11_2
    L12_2 = L11_2.play
    L14_2 = "static"
    L15_2 = true
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = {}
    L12_2.type = L4_2
    L12_2.scale = L9_2
    L12_2.pos = L10_2
    A0_2._chest_info = L12_2
    L3_2 = true
  else
    L4_2 = L3_1.battle_result_code
    L4_2 = L4_2.timeout
    if L1_2 ~= L4_2 then
      L4_2 = L3_1.battle_result_code
      L4_2 = L4_2.draw
      if L1_2 ~= L4_2 then
        goto lbl_110
      end
    end
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "header_font"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.changeWidgetSkin
    L6_2 = "ng_battle_end_header_green"
    L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L4_2 = L2_2.changeWidgetSkin
    L6_2 = "ng_header_green_label"
    L4_2(L5_2, L6_2)
    L4_2 = TRSTR
    L4_2 = L4_2.DRAW
    L2_2.caption = L4_2
    goto lbl_127
    ::lbl_110::
    L4_2 = L3_1.battle_result_code
    L4_2 = L4_2.lose
    if L1_2 == L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "header_font"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L4_2
      L4_2 = L4_2.changeWidgetSkin
      L6_2 = "ng_battle_end_header_blue"
      L4_2(L5_2, L6_2)
      L5_2 = L2_2
      L4_2 = L2_2.changeWidgetSkin
      L6_2 = "ng_header_blue_label"
      L4_2(L5_2, L6_2)
      L4_2 = TRSTR
      L4_2 = L4_2.FAILED
      L2_2.caption = L4_2
    end
  end
  ::lbl_127::
  L4_2 = {}
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "star_"
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L4_2[L8_2] = L9_2
    L10_2 = A0_2.result
    L10_2 = L10_2.stars
    L10_2 = L8_2 <= L10_2
    L9_2.enabled = L10_2
    L9_2.visible = false
  end
  L5_2 = A0_2.drop
  if L5_2 then
    L5_2 = A0_2.drop
    L5_2 = L5_2.get_locker
    if L5_2 then
      L5_2 = A0_2.drop
      L6_2 = L5_2
      L5_2 = L5_2.get_locker
      L7_2 = "exp"
      L5_2 = L5_2(L6_2, L7_2)
    end
  end
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.get_diff
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_166
    end
  end
  L6_2 = 0
  ::lbl_166::
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "exp_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.data
  L8_2 = L8_2.exp_modifiers
  if L3_2 then
    L9_2 = A0_2.thread
    L10_2 = L9_2
    L9_2 = L9_2.AddThread
    
    function L11_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = L0_1.pause
      L1_3 = 0.2
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_stars
      L2_3 = L4_2
      L0_3 = L0_3(L1_3, L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait
      L1_3(L2_3)
      L1_3 = L6_2
      if 0 < L1_3 then
        L7_2.visible = true
        L1_3 = L5_1.setup_exp_color
        L2_3 = A0_2.root
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "exp_label"
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = L8_2
        L1_3(L2_3, L3_3)
        L1_3 = L6_1.animate_widget
        L2_3 = L7_2
        L1_3(L2_3)
        L1_3 = L8_1
        L2_3 = {}
        L3_3 = A0_2
        L2_3.window = L3_3
        L3_3 = A0_2.root
        L4_3 = L3_3
        L3_3 = L3_3.findWidget
        L5_3 = "exp_label"
        L3_3 = L3_3(L4_3, L5_3)
        L2_3.object = L3_3
        
        function L3_3(A0_4)
          local L1_4, L2_4
          L1_4 = L7_1.int_to_string_plus
          L2_4 = A0_4
          return L1_4(L2_4)
        end
        
        L2_3.format = L3_3
        L1_3 = L1_3(L2_3)
        L2_3 = L1_3
        L1_3 = L1_3.set_target
        L3_3 = L6_2
        L1_3(L2_3, L3_3)
        L1_3 = table
        L1_3 = L1_3.insert
        L2_3 = A0_2.drop_resources
        L3_3 = {}
        L4_3 = L5_2
        L3_3.locker = L4_3
        L4_3 = L5_1.absolute_center
        L5_3 = A0_2.root
        L6_3 = L5_3
        L5_3 = L5_3.findWidget
        L7_3 = "exp_label"
        L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
        L4_3 = L4_3(L5_3, L6_3, L7_3)
        L3_3.start_pos = L4_3
        L4_3 = L6_2
        L3_3.count = L4_3
        L1_3(L2_3, L3_3)
        L1_3 = L5_2
        if L1_3 then
          L1_3 = A0_2.drop
          L2_3 = L1_3
          L1_3 = L1_3.remove_locker
          L3_3 = L5_2
          L1_3(L2_3, L3_3)
        end
      end
    end
    
    L9_2(L10_2, L11_2)
  end
end

L13_1.setup_window = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2._chest_info
  return L1_2
end

L13_1.get_chest = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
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
  L8_2 = L13_1.setup_units
  L9_2 = A1_2
  L10_2 = A3_2.units
  L11_2 = L7_2
  L12_2 = A3_2.is_opponent
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L13_1.setup_player = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L11_1.filter_heroes
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L11_1.setup_units_panel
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
  L7_2 = L13_1.setup_unit
  L6_2.setup_item = L7_2
  L6_2.on_unit_click = "default"
  L5_2(L6_2)
end

L13_1.setup_units = L14_1

function L14_1(A0_2, A1_2, A2_2)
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
  L4_2 = L12_1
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

L13_1.setup_unit = L14_1

function L14_1(A0_2)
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
  L2_2.type = "spaceport"
  L5_2 = A0_2.log
  L2_2.log = L5_2
  L2_2.my_log = true
  L5_2 = A0_2.battle_bg
  L2_2.battle_bg = L5_2
  L5_2 = require
  L6_2 = "window.fight_stat.fight_stat_controller"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.show_stat_wnd
  L7_2 = L2_2
  L6_2(L7_2)
end

L13_1.on_statistic_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_next_MouseButtonClick = L14_1
return L13_1
