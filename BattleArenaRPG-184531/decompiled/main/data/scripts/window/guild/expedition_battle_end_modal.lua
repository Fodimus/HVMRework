local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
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
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.counter"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.units_controller"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "guild_expedition_battle_end"

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/battle_end/guild_expedition_window.layout"
  L3_2 = {}
  A0_2.layout_subitems = L3_2
  L3_2 = A1_2.log
  A0_2.log = L3_2
  A0_2.data = A1_2
  L3_2 = A1_2.opponent_id
  A0_2.opponent_id = L3_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.guild
  A0_2.guild = L3_2
  L4_2 = L3_2.model
  L4_2 = L4_2.expedition
  L5_2 = L4_2
  L4_2 = L4_2.get_level_def
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.opponents
  L4_2 = #L4_2
  A0_2.opponent_count = L4_2
  L4_2 = L3_2.model
  L4_2 = L4_2.expedition_opponent
  L5_2 = A1_2.opponent_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2
  L4_2 = L4_2.dump
  L4_2 = L4_2(L5_2)
  A0_2.opponent = L4_2
  L5_2 = A1_2.result
  A0_2.result = L5_2
  A0_2.drop = A2_2
  L5_2 = {}
  A0_2.drop_resources = L5_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L9_1.get_drop_resources = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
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
    L3_2 = true
  else
    L4_2 = L3_1.battle_result_code
    L4_2 = L4_2.timeout
    if L1_2 ~= L4_2 then
      L4_2 = L3_1.battle_result_code
      L4_2 = L4_2.draw
      if L1_2 ~= L4_2 then
        goto lbl_49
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
    goto lbl_66
    ::lbl_49::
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
  ::lbl_66::
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "player_panel"
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 then
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "name"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["guild_expedition.defender_squad"]
    L5_2.caption = L6_2
  else
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "name"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["guild_expedition.my_squad"]
    L5_2.caption = L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.setup_player
  L7_2 = L4_2
  L8_2 = A0_2.log
  L8_2 = L8_2.heroes
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "opponent_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L7_2 = L7_2.OPPONENT
  L8_2 = " "
  L9_2 = A0_2.opponent_id
  L10_2 = "/"
  L11_2 = A0_2.opponent_count
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  L6_2.caption = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.setup_player
  L8_2 = L5_2
  L9_2 = A0_2.log
  L9_2 = L9_2.enemies
  L10_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = A0_2.drop
  if L6_2 then
    L6_2 = A0_2.drop
    L6_2 = L6_2.get_locker
    if L6_2 then
      L6_2 = A0_2.drop
      L7_2 = L6_2
      L6_2 = L6_2.get_locker
      L8_2 = "expedition_coins"
      L6_2 = L6_2(L7_2, L8_2)
    end
  end
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.get_diff
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_129
    end
  end
  L7_2 = 0
  ::lbl_129::
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "coins_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "empty_coins_label"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L7_2 ~= 0
  L8_2.visible = L10_2
  L10_2 = A0_2.guild
  L10_2 = L10_2.model
  L10_2 = L10_2.expedition_opponent
  L11_2 = A0_2.opponent_id
  L10_2 = L10_2[L11_2]
  L12_2 = L10_2
  L11_2 = L10_2.get_collected_coins
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.opponent
  L12_2 = L12_2.def
  L12_2 = L12_2.expedition_coins
  L13_2 = math
  L13_2 = L13_2.max
  L14_2 = 0
  L15_2 = L12_2 - L11_2
  L15_2 = L15_2 + L7_2
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L13_2 == 0
  L9_2.visible = L14_2
  L14_2 = A0_2.data
  L14_2 = L14_2.curr_health
  if not L14_2 then
    L14_2 = 100
  end
  L15_2 = A0_2.data
  L15_2 = L15_2.max_health
  if not L15_2 then
    L15_2 = 100
  end
  L16_2 = A0_2.data
  L16_2 = L16_2.dmg_dealt
  if not L16_2 then
    L16_2 = 0
  end
  L17_2 = math
  L17_2 = L17_2.floor
  L18_2 = L15_2 - L14_2
  L18_2 = L18_2 * 100
  L18_2 = L18_2 / L15_2
  L18_2 = L18_2 + 0.5
  L17_2 = L17_2(L18_2)
  L18_2 = A0_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "progress_bg"
  L18_2 = L18_2(L19_2, L20_2)
  L20_2 = L18_2
  L19_2 = L18_2.findWidget
  L21_2 = "progress_label"
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = L17_2
  L21_2 = "%"
  L20_2 = L20_2 .. L21_2
  L19_2.caption = L20_2
  L19_2 = L14_2 + L16_2
  if L19_2 < 0 then
    L19_2 = 0
  end
  L20_2 = math
  L20_2 = L20_2.ceil
  L21_2 = L15_2 - L19_2
  L21_2 = L21_2 * 100
  L21_2 = L21_2 / L15_2
  L20_2 = L20_2(L21_2)
  L21_2 = math
  L21_2 = L21_2.max
  L22_2 = math
  L22_2 = L22_2.floor
  L23_2 = L18_2.width
  L23_2 = L23_2 * L17_2
  L23_2 = L23_2 / 100
  L22_2 = L22_2(L23_2)
  L23_2 = 16
  L21_2 = L21_2(L22_2, L23_2)
  L23_2 = L18_2
  L22_2 = L18_2.findWidget
  L24_2 = "full_progress"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = MyGUI
  L23_2 = L23_2.IntSize
  L24_2 = L21_2
  L25_2 = L18_2.height
  L23_2 = L23_2(L24_2, L25_2)
  L22_2.size = L23_2
  L23_2 = L18_2
  L22_2 = L18_2.findWidget
  L24_2 = "boss_progress_overlay"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = MyGUI
  L23_2 = L23_2.IntSize
  L24_2 = L21_2
  L25_2 = L18_2.height
  L23_2 = L23_2(L24_2, L25_2)
  L22_2.size = L23_2
  L22_2 = log
  L22_2 = L22_2.debug
  L23_2 = "curr_health:"
  L24_2 = L14_2
  L22_2(L23_2, L24_2)
  L22_2 = log
  L22_2 = L22_2.debug
  L23_2 = "max_health:"
  L24_2 = L15_2
  L22_2(L23_2, L24_2)
  L22_2 = log
  L22_2 = L22_2.debug
  L23_2 = "dmg_dealt:"
  L24_2 = L16_2
  L22_2(L23_2, L24_2)
  L22_2 = log
  L22_2 = L22_2.debug
  L23_2 = "total_progress:"
  L24_2 = L17_2
  L22_2(L23_2, L24_2)
  L22_2 = log
  L22_2 = L22_2.debug
  L23_2 = "old_progress:"
  L24_2 = L20_2
  L22_2(L23_2, L24_2)
  if 0 < L16_2 then
    if L20_2 == 0 then
      L23_2 = L18_2
      L22_2 = L18_2.findWidget
      L24_2 = "additional_progress"
      L22_2 = L22_2(L23_2, L24_2)
      L22_2.visible = false
      L23_2 = L18_2
      L22_2 = L18_2.findWidget
      L24_2 = "full_progress"
      L22_2 = L22_2(L23_2, L24_2)
      L22_2.colour = "#F8F477"
    else
      L22_2 = math
      L22_2 = L22_2.max
      L23_2 = math
      L23_2 = L23_2.floor
      L24_2 = L18_2.width
      L24_2 = L24_2 * L20_2
      L24_2 = L24_2 / 100
      L23_2 = L23_2(L24_2)
      L24_2 = 8
      L22_2 = L22_2(L23_2, L24_2)
      L23_2 = L21_2 - L22_2
      L25_2 = L18_2
      L24_2 = L18_2.findWidget
      L26_2 = "additional_progress"
      L24_2 = L24_2(L25_2, L26_2)
      L25_2 = MyGUI
      L25_2 = L25_2.IntSize
      L26_2 = L23_2
      L27_2 = L18_2.height
      L25_2 = L25_2(L26_2, L27_2)
      L24_2.size = L25_2
      L25_2 = L18_2
      L24_2 = L18_2.findWidget
      L26_2 = "additional_progress"
      L24_2 = L24_2(L25_2, L26_2)
      L25_2 = MyGUI
      L25_2 = L25_2.IntPoint
      L26_2 = L22_2
      L27_2 = 0
      L25_2 = L25_2(L26_2, L27_2)
      L24_2.position = L25_2
    end
  else
    L22_2 = A0_2.root
    L23_2 = L22_2
    L22_2 = L22_2.findWidget
    L24_2 = "additional_progress"
    L22_2 = L22_2(L23_2, L24_2)
    L22_2.visible = false
  end
  L22_2 = A0_2.thread
  L23_2 = L22_2
  L22_2 = L22_2.AddThread
  
  function L24_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L0_1.pause
    L1_3 = 0.2
    L0_3(L1_3)
    L0_3 = L7_2
    if 0 < L0_3 then
      L8_2.visible = true
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.setup_coins_panel
      L2_3 = L7_2
      L3_3 = L13_2
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = L7_1
      L1_3 = {}
      L2_3 = A0_2
      L1_3.window = L2_3
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "coins_label"
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.object = L2_3
      
      function L2_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = "+"
        L2_4 = L6_1.int_to_string
        L3_4 = A0_4
        L2_4 = L2_4(L3_4)
        L1_4 = L1_4 .. L2_4
        return L1_4
      end
      
      L1_3.format = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.set_target
      L2_3 = L7_2
      L0_3(L1_3, L2_3)
      L0_3 = table
      L0_3 = L0_3.insert
      L1_3 = A0_2.drop_resources
      L2_3 = {}
      L3_3 = L6_2
      L2_3.locker = L3_3
      L3_3 = L5_1.absolute_center
      L4_3 = A0_2.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "coins_label"
      L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L2_3.start_pos = L3_3
      L3_3 = L7_2
      L2_3.count = L3_3
      L0_3(L1_3, L2_3)
      L0_3 = L6_2
      if L0_3 then
        L0_3 = A0_2.drop
        L1_3 = L0_3
        L0_3 = L0_3.remove_locker
        L2_3 = L6_2
        L0_3(L1_3, L2_3)
      end
    end
  end
  
  L22_2(L23_2, L24_2)
end

L9_1.setup_window = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "coins_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "got_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["guild_expedition.coins_got"]
  L4_2.caption = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "coins_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L6_1.int_to_string
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "max_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 4
  L8_2 = A0_2.guild
  L8_2 = L8_2.model
  L8_2 = L8_2.expedition
  L9_2 = L8_2
  L8_2 = L8_2.need_coins_limit
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["guild_expedition.coins_got_from"]
    L11_2 = L6_1.int_to_string
    L12_2 = A2_2
    L11_2 = L11_2(L12_2)
    L9_2.amount = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L6_2.caption = L8_2
  else
    L8_2 = TRSTR
    L8_2 = L8_2.icon_expedition_coins
    L6_2.caption = L8_2
  end
  L8_2 = L4_2.textSize
  L8_2 = L8_2.width
  L8_2 = L8_2 + L7_2
  L9_2 = L5_2.textSize
  L9_2 = L9_2.width
  L8_2 = L8_2 + L9_2
  L8_2 = L8_2 + L7_2
  L9_2 = L6_2.textSize
  L9_2 = L9_2.width
  L8_2 = L8_2 + L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L8_2
  L11_2 = L3_2.height
  L9_2 = L9_2(L10_2, L11_2)
  L3_2.size = L9_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "rewards_panel"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = 0
  L12_2 = L9_2.width
  L12_2 = L12_2 - L8_2
  L12_2 = L12_2 / 2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = L10_2
  L13_2 = L3_2.position
  L13_2 = L13_2.top
  L11_2 = L11_2(L12_2, L13_2)
  L3_2.position = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = L4_2.textSize
  L12_2 = L12_2.width
  L12_2 = L12_2 + L7_2
  L13_2 = L5_2.position
  L13_2 = L13_2.top
  L11_2 = L11_2(L12_2, L13_2)
  L5_2.position = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = L4_2.textSize
  L12_2 = L12_2.width
  L13_2 = L5_2.textSize
  L13_2 = L13_2.width
  L12_2 = L12_2 + L13_2
  L13_2 = 3 * L7_2
  L12_2 = L12_2 + L13_2
  L13_2 = L6_2.position
  L13_2 = L13_2.top
  L11_2 = L11_2(L12_2, L13_2)
  L6_2.position = L11_2
end

L9_1.setup_coins_panel = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.hp_percent
  if 0 < L3_2 then
    L3_2 = L4_1.set_alive
    L4_2 = A0_2
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.findWidget
    L5_2 = "hp_progress"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A1_2.hp_percent
    L3_2.progressPosition = L4_2
  else
    L3_2 = L4_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "container"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L9_1.setup_unit = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L8_1.filter_by_unit_type
  L5_2 = A2_2
  L6_2 = {}
  L7_2 = L3_1.unit_type
  L7_2 = L7_2.hero
  L8_2 = L3_1.unit_type
  L8_2 = L8_2.mercenary
  L9_2 = L3_1.unit_type
  L9_2 = L9_2.monster
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.setup_units_panel
  L6_2 = {}
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.container = L7_2
  L6_2.units = L4_2
  L6_2.layout = "ui/spaceport/opp_hero_cell_battle_end.layout"
  L7_2 = {}
  L7_2.mirror = A3_2
  L6_2.flags = L7_2
  L7_2 = L9_1.setup_unit
  L6_2.setup_item = L7_2
  L6_2.on_unit_click = nil
  L5_2(L6_2)
end

L9_1.setup_player = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._chest_info
  return L1_2
end

L9_1.get_chest = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L9_1.on_next_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.data
  L1_2 = L1_2.log
  if L1_2 then
    L1_2 = require
    L2_2 = "window.battle_end_modal"
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2.create_fight_info_data
    L3_2 = "expedition"
    L4_2 = A0_2.data
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.my_log = true
    L3_2 = require
    L4_2 = "window.fight_stat.fight_stat_controller"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.show_stat_wnd
    L5_2 = L2_2
    L4_2(L5_2)
  end
end

L9_1.on_stats_button_MouseButtonClick = L10_1
return L9_1
