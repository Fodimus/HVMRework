local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.pvp_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.hero_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.bubble"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.player_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.units_controller"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "client.spaceport"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "spaceport_battle_start"
L16_1.parent_visible = true

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = assert
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.data = L2_2
  L2_2 = assert
  L3_2 = A1_2.opponent
  L2_2 = L2_2(L3_2)
  A0_2.opponent = L2_2
  L2_2 = assert
  L3_2 = A1_2.opponent_idx
  L2_2 = L2_2(L3_2)
  A0_2.opponent_idx = L2_2
  A0_2.layout = "ui/spaceport/enemy_window.layout"
  L2_2 = {}
  A0_2.enemies = L2_2
  L2_2 = 1
  L3_2 = pairs
  L4_2 = A0_2.opponent
  L4_2 = L4_2.enemies
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.enemies
    L8_2[L2_2] = L7_2
    L2_2 = L2_2 + 1
  end
  L3_2 = L2_1.sort_hero_list
  L4_2 = A0_2.enemies
  L3_2(L4_2)
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L2_2 = L2_2.OPPONENT
  L3_2 = " "
  L4_2 = A0_2.data
  L4_2 = L4_2.opponent_position
  L5_2 = "/"
  L6_2 = A0_2.data
  L6_2 = L6_2.opponent_count
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "user_widget"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L12_1.fill_player_cell
  L3_2 = L1_2
  L4_2 = A0_2.opponent
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.opponent
  L3_2 = L3_2.name
  L2_2.caption = L3_2
  L2_2 = L12_1.setup_guild_name
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "guild_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.opponent
  L4_2 = L4_2.squad_name
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_heroes
  L2_2(L3_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_baloon_popup = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L14_1.fill_layout_w_track
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_baloon_popup
    L4_3 = A0_3
    L5_3 = L3_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L16_1.setup_hero = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "enemies_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L14_1.setup_units_panel
  L4_2 = {}
  L4_2.container = L1_2
  L5_2 = A0_2.enemies
  L4_2.units = L5_2
  L4_2.space = 1
  L4_2.hero_layout = "ui/spaceport/hero_cell_battle_start.layout"
  L4_2.pet_layout = "ui/spaceport/pet_cell_battle_start.layout"
  L5_2 = {}
  L5_2.mirror = true
  L4_2.flags = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.setup_hero
    L5_3 = A0_3
    L6_3 = A1_3
    L7_3 = A2_3
    L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_3 = table
    L3_3 = L3_3.insert
    L4_3 = L2_2
    L5_3 = A0_3
    L3_3(L4_3, L5_3)
  end
  
  L4_2.setup_item = L5_2
  L3_2(L4_2)
  return L2_2
end

L16_1.fill_heroes = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L16_1.on_window_close_pressed = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L3_2 = {}
  L3_2.mute = true
  L1_2(L2_2, L3_2)
end

L16_1.on_fight_MouseButtonClick = L17_1
return L16_1
