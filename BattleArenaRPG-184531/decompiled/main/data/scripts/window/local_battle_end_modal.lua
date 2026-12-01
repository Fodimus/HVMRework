local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.scene_manager"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.counter"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.icon"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.chest"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.hire_hero.hire_hero_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.replays_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.notification_popup"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.time"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.units_controller"
L18_1 = L18_1(L19_1)
L19_1 = L0_1.class
L20_1 = L1_1
L19_1 = L19_1(L20_1)
L19_1.name = "local_battle_end"
L20_1 = require
L21_1 = "window.battle_end_modal"
L20_1 = L20_1(L21_1)
L21_1 = L20_1.show_stars
L19_1.show_stars = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2.log
  L2_2 = L2_2.result
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.win
  L2_2 = L2_2 == L3_2
  A0_2.win = L2_2
  L2_2 = A1_2.log
  A0_2.log = L2_2
  A0_2.data = A1_2
  L2_2 = A1_2.log
  L2_2 = L2_2.result
  A0_2.result_code = L2_2
  A0_2.layout = "ui/battle_end/spaceport_window.layout"
  L2_2 = {}
  A0_2.hero_units = L2_2
  L2_2 = {}
  A0_2.opponent_units = L2_2
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = A0_2.log
  L4_2 = L4_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L18_1.set_full_fields
    L9_2 = L7_2
    L10_2 = A1_2.player_data
    L11_2 = {}
    L11_2.need_gs = true
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.hero_units
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.max_gs
    L2_2 = L2_2 + L10_2
  end
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A0_2.log
  L5_2 = L5_2.enemies
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L18_1.set_full_fields
    L10_2 = L8_2
    L11_2 = A1_2.opponent_data
    L12_2 = {}
    L12_2.need_gs = true
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.opponent_units
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
    L11_2 = L10_2.max_gs
    L3_2 = L3_2 + L11_2
  end
  L4_2 = A1_2.player_data
  if L4_2 then
    L4_2 = {}
    L4_2.is_opponent = false
    L5_2 = A1_2.log
    L5_2 = L5_2.result
    L6_2 = L3_1.battle_result_code
    L6_2 = L6_2.win
    L5_2 = L5_2 == L6_2
    L4_2.win = L5_2
    L5_2 = A1_2.player_data
    L5_2 = L5_2.name
    L4_2.name = L5_2
    L5_2 = A1_2.player_data
    L5_2 = L5_2.squad_name
    if not L5_2 then
      L5_2 = ""
    end
    L4_2.guild_name = L5_2
    L5_2 = A1_2.player_data
    L5_2 = L5_2.league
    L4_2.league = L5_2
    L5_2 = A1_2.player_data
    L5_2 = L5_2.vip_level
    if not L5_2 then
      L5_2 = 0
    end
    L4_2.vip_level = L5_2
    L5_2 = A1_2.player_data
    L5_2 = L5_2.level
    L4_2.level = L5_2
    L5_2 = A1_2.player_data
    L5_2 = L5_2.avatar
    L4_2.avatar = L5_2
    L4_2.max_gs = L2_2
    L5_2 = A1_2.player_data
    L5_2 = L5_2.uid
    L4_2.uid = L5_2
    A0_2.hero = L4_2
  end
  L4_2 = A1_2.opponent_data
  if L4_2 then
    L4_2 = {}
    L4_2.is_opponent = true
    L5_2 = A1_2.log
    L5_2 = L5_2.result
    L6_2 = L3_1.battle_result_code
    L6_2 = L6_2.lose
    L5_2 = L5_2 == L6_2
    L4_2.win = L5_2
    L5_2 = A1_2.opponent_data
    L5_2 = L5_2.name
    L4_2.name = L5_2
    L5_2 = A1_2.opponent_data
    L5_2 = L5_2.squad_name
    if not L5_2 then
      L5_2 = ""
    end
    L4_2.guild_name = L5_2
    L5_2 = A1_2.opponent_data
    L5_2 = L5_2.league
    L4_2.league = L5_2
    L5_2 = A1_2.opponent_data
    L5_2 = L5_2.vip_level
    if not L5_2 then
      L5_2 = 0
    end
    L4_2.vip_level = L5_2
    L5_2 = A1_2.opponent_data
    L5_2 = L5_2.level
    L4_2.level = L5_2
    L5_2 = A1_2.opponent_data
    L5_2 = L5_2.avatar
    L4_2.avatar = L5_2
    L4_2.max_gs = L3_2
    L5_2 = A1_2.opponent_data
    L5_2 = L5_2.uid
    L4_2.uid = L5_2
    A0_2.opponent = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.collect_stars
  L4_2(L5_2)
end

L19_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = L0_1.copy
  L3_2 = A0_2.log
  L3_2 = L3_2.heroes
  L2_2 = L2_2(L3_2)
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if L9_2 then
      L1_2 = L1_2 + 1
    else
      L3_2 = L3_2 + 1
    end
  end
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 1
  L6_2 = 3 - L1_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.hero_stars = L4_2
  L4_2 = A0_2.hero_stars
  L4_2 = 3 - L4_2
  A0_2.opponent_stars = L4_2
end

L19_1.collect_stars = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L19_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "player_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "versus"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L1_2.position
  L6_2 = L6_2.left
  L7_2 = L1_2.position
  L7_2 = L7_2.top
  L7_2 = L7_2 + 20
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L3_2.position
  L6_2 = L6_2.left
  L7_2 = L3_2.position
  L7_2 = L7_2.top
  L7_2 = L7_2 + 20
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2.position
  L6_2 = L6_2.left
  L7_2 = L4_2.position
  L7_2 = L7_2.top
  L7_2 = L7_2 + 20
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
end

L19_1.move_down = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.move_down
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = {}
  A0_2._stars = L2_2
  L2_2 = A0_2.hero_stars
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
    L1_2[L6_2] = L7_2
    L7_2 = L1_2[L6_2]
    L7_2.visible = false
    L7_2 = L1_2[L6_2]
    L8_2 = L6_2 <= L2_2
    L7_2.enabled = L8_2
    L7_2 = L1_2[L6_2]
    L7_2 = L7_2.enabled
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._stars
      L9_2 = L1_2[L6_2]
      L7_2(L8_2, L9_2)
    end
  end
  A0_2.stars_amount = L2_2
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = L0_1.pause
    L1_3 = 0.2
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_stars
    L2_3 = L1_2
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L19_1.setup_win_window = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.move_down
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2.log
  L2_2 = L2_2.result
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.timeout
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.log
    L2_2 = L2_2.result
    L3_2 = L3_1.battle_result_code
    L3_2 = L3_2.draw
    if L2_2 ~= L3_2 then
      goto lbl_38
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_green"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = "ng_header_green_label"
  L3_2(L4_2, L5_2)
  L3_2 = TRSTR
  L3_2 = L3_2.DRAW
  L2_2.caption = L3_2
  goto lbl_55
  ::lbl_38::
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_font"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = "ng_battle_end_header_blue"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_label"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = "ng_header_blue_label"
  L3_2(L4_2, L5_2)
  L3_2 = TRSTR
  L3_2 = L3_2.FAILED
  L2_2.caption = L3_2
  ::lbl_55::
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "star_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
  end
end

L19_1.setup_lose_window = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.log
  if L1_2 then
    L1_2 = A0_2.log
    L1_2 = L1_2.result
    if L1_2 then
      L1_2 = A0_2.log
      L1_2 = L1_2.result
      L2_2 = L3_1.battle_result_code
      L2_2 = L2_2.timeout
      L1_2 = L1_2 ~= L2_2
    end
  end
  L2_2 = A0_2.hero
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "player_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/player_cell/player_cell.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L4_2 = {}
    L5_2 = 6
    L6_2 = 4
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.position = L4_2
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "flag"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = L6_1.fill_info
    L5_2 = A0_2.hero
    L6_2 = L2_2
    L7_2 = L1_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2.data
    L4_2 = L4_2.player_power
    if L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "player_power"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = math
      L5_2 = L5_2.floor
      L6_2 = A0_2.data
      L6_2 = L6_2.player_power
      L6_2 = L6_2 + 0.5
      L5_2 = L5_2(L6_2)
      L6_2 = TRSTR
      L6_2 = L6_2.icon_power
      L5_2 = L5_2 .. L6_2
      L4_2.caption = L5_2
      L4_2 = L9_1.setup_power_percent
      L5_2 = {}
      L6_2 = A0_2.data
      L6_2 = L6_2.player_power
      L5_2.gs = L6_2
      L6_2 = A0_2.hero
      L6_2 = L6_2.max_gs
      L5_2.max_gs = L6_2
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "player_panel"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "power_percent"
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.label = L6_2
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "player_panel"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "power_progress"
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.progress_w = L6_2
      L4_2(L5_2)
    end
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "souls_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "souls_label"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.log
    L5_2 = L5_2.player_souls
    if not L5_2 then
      L5_2 = 0
    end
    L4_2.caption = L5_2
    L4_2 = L19_1.setup_bonus_atk_info
    L5_2 = L2_2
    L6_2 = A0_2.log
    L7_2 = nil
    L4_2(L5_2, L6_2, L7_2)
  end
  L2_2 = A0_2.opponent
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "opponent_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/player_cell/opponent_player_cell.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "flag"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = {}
    L5_2 = L2_2.width
    L6_2 = L3_2.width
    L5_2 = L5_2 - L6_2
    L5_2 = L5_2 - 6
    L6_2 = 4
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.position = L4_2
    L4_2 = L6_1.fill_info
    L5_2 = A0_2.opponent
    L6_2 = L2_2
    L7_2 = L1_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = true
    L5_2 = false
    L6_2 = A0_2.data
    L6_2 = L6_2.type
    L6_2 = L6_2 == "local"
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "offline_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2 or L8_2
    L8_2 = L4_2 or L8_2
    if L6_2 and not L4_2 then
      L8_2 = L5_2
    end
    L7_2.visible = L8_2
    if L5_2 then
      L8_2 = L2_2
      L7_2 = L2_2.findWidget
      L9_2 = "offline_icon"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = images
      L8_2 = L8_2.icons
      L8_2 = L8_2.online
      L7_2.image = L8_2
    elseif L4_2 then
      L8_2 = L2_2
      L7_2 = L2_2.findWidget
      L9_2 = "offline_icon"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = images
      L8_2 = L8_2.icons
      L8_2 = L8_2.offline
      L7_2.image = L8_2
    end
    L7_2 = A0_2.data
    L7_2 = L7_2.enemy_power
    if L7_2 then
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "opponent_power"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = TRSTR
      L8_2 = L8_2.icon_power
      L9_2 = math
      L9_2 = L9_2.floor
      L10_2 = A0_2.data
      L10_2 = L10_2.enemy_power
      L10_2 = L10_2 + 0.5
      L9_2 = L9_2(L10_2)
      L8_2 = L8_2 .. L9_2
      L7_2.caption = L8_2
      L7_2 = L9_1.setup_power_percent
      L8_2 = {}
      L9_2 = A0_2.data
      L9_2 = L9_2.enemy_power
      L8_2.gs = L9_2
      L9_2 = A0_2.opponent
      L9_2 = L9_2.max_gs
      L8_2.max_gs = L9_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "opponent_panel"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "power_percent"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.label = L9_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "opponent_panel"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "power_progress"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.progress_w = L9_2
      L7_2(L8_2)
    end
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "souls_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "souls_label"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.log
    L8_2 = L8_2.enemy_souls
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.caption = L8_2
    L7_2 = L19_1.setup_bonus_atk_info
    L8_2 = L2_2
    L9_2 = A0_2.log
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "units_block"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L2_2.position
  L4_2 = L4_2.left
  L5_2 = L2_2.position
  L5_2 = L5_2.top
  L5_2 = L5_2 - 4
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "units_block"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2
  L3_2 = {}
  L4_2 = L2_2.position
  L4_2 = L4_2.left
  L5_2 = L2_2.position
  L5_2 = L5_2.top
  L5_2 = L5_2 - 4
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L3_2 = L18_1.filter_heroes
  L4_2 = A0_2.hero_units
  L3_2 = L3_2(L4_2)
  L4_2 = L5_1.setup_units_panel
  L5_2 = {}
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "player_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_container"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.container = L6_2
  L5_2.units = L3_2
  L5_2.layout = "ui/battle_end/unit_cell.layout"
  L6_2 = L19_1.setup_unit
  L5_2.setup_item = L6_2
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
  end
  
  L5_2.on_unit_click = L6_2
  L4_2(L5_2)
  L4_2 = L18_1.filter_heroes
  L5_2 = A0_2.opponent_units
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.setup_units_panel
  L6_2 = {}
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "opponent_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.container = L7_2
  L6_2.units = L4_2
  L7_2 = {}
  L7_2.mirror = true
  L6_2.flags = L7_2
  L6_2.layout = "ui/battle_end/unit_cell.layout"
  L7_2 = L19_1.setup_unit
  L6_2.setup_item = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
  end
  
  L6_2.on_unit_click = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.win
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.setup_win_window
    L6_2(L7_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.setup_lose_window
    L6_2(L7_2)
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "statistic"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A0_2.data
    L7_2 = L7_2.no_replay
    L7_2 = not L7_2
    L6_2.visible = L7_2
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "share"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2.visible = false
  end
end

L19_1.setup_window = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.is_dead
  if L3_2 then
    L3_2 = L5_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "hero_cell"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L19_1.setup_unit = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2.log
  L1_2.log = L2_2
  L1_2.my_log = true
  L1_2.type = "local_battle"
  L2_2 = A0_2.log
  L2_2 = L2_2.heroes
  L1_2.heroes = L2_2
  L2_2 = A0_2.log
  L2_2 = L2_2.enemies
  L1_2.enemies = L2_2
  L2_2 = A0_2.hero
  L1_2.hero_info = L2_2
  L2_2 = A0_2.opponent
  L1_2.enemy_info = L2_2
  L2_2 = require
  L3_2 = "window.fight_stat.fight_stat_controller"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.show_stat_wnd
  L4_2 = L1_2
  L3_2(L4_2)
end

L19_1.on_statistic_MouseButtonClick = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L19_1.on_next_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = require
  L4_2 = "model.battle.unit"
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "bonus_atk_block"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  if not L4_2 or not A1_2 then
    return
  end
  if A2_2 then
    L5_2 = "enemies_battle_options"
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = "heroes_battle_options"
  ::lbl_19::
  L6_2 = A1_2[L5_2]
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L6_2.team
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L7_2.potential
  if not L8_2 then
    L8_2 = 0
  end
  if 0 < L8_2 then
    L4_2.visible = true
    L9_2 = L3_2.calc_potential_proc
    L10_2 = L8_2
    L9_2, L10_2 = L9_2(L10_2)
    L9_2 = L9_2 * 100
    L12_2 = L4_2
    L11_2 = L4_2.findWidget
    L13_2 = "bonus_atk_label"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = TRSTR
    L12_2 = L12_2.icon_bonus_atk
    L13_2 = "#ffe21d "
    L14_2 = L8_1.float_to_string2
    L15_2 = L9_2
    L14_2 = L14_2(L15_2)
    L15_2 = "%"
    L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
    L11_2.caption = L12_2
  end
end

L19_1.setup_bonus_atk_info = L21_1
return L19_1
