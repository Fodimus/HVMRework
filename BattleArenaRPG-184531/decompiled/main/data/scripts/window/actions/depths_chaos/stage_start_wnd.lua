local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.message_box"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "depths_chaos.stage_start_wnd"
L12_1.parent_visible = true
L13_1 = {}
L14_1 = 1
L15_1 = L3_1.depths_chaos_settings
L15_1 = L15_1.golden_battle_mult
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.platinum_battle_mult
L17_1 = L3_1.depths_chaos_settings
L17_1 = L17_1.diamond_battle_mult
L13_1[1] = L14_1
L13_1[2] = L15_1
L13_1[3] = L16_1
L13_1[4] = L17_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2._reskin = A1_2
  A0_2._point_id = A2_2
  A0_2.layout = "ui/actions/depths_chaos/stage_start_window.layout"
  A0_2.coins_mod = 1
  A0_2.scores_mod = 1
  A0_2.exp_mod = 1
  A0_2.max_battle_mod = 1
  A0_2.battle_mod = 1
  A0_2.pass = "none"
end

L12_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_map
  L3_2 = tonumber
  L4_2 = L2_2.state
  L4_2 = L4_2.stage
  L3_2 = L3_2(L4_2)
  A0_2.complexity = L3_2
  L3_2 = A0_2._point_id
  L3_2 = L2_2[L3_2]
  A0_2._point = L3_2
  L3_2 = A0_2._point
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  A0_2._point_data = L3_2
  L4_2 = L3_2.enter_price
  A0_2.battle_price = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wnd_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos.start_point.caption"]
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "point_quality_img"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "gamedata/art/depths_chaos/general/quality_"
  L6_2 = L3_2.quality
  L7_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.image = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.load_battle_data
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_rooms_panel
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_debuffs
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.resize_wnd
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_battle_btn
  L6_2(L7_2)
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.is_developer
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L3_2.goblin
    if L6_2 then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "goblin_lb"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = true
      L7_2 = "goblin "
      L8_2 = L3_2.goblin
      L7_2 = L7_2 .. L8_2
      L8_2 = L3_2.goblin_state
      if L8_2 then
        L8_2 = L7_2
        L9_2 = "\n"
        L10_2 = L3_2.goblin_state
        L7_2 = L8_2 .. L9_2 .. L10_2
      end
      L6_2.caption = L7_2
    end
  end
end

L12_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_battle_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_battle_btn
  L1_2(L2_2)
end

L12_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_battle_def
  L4_2 = A0_2._point_id
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.battle_def = L2_2
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_pass
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.pass
  if L5_2 ~= L4_2 then
    L6_2 = L2_2
    L5_2 = L2_2.get_coins_modifier
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    A0_2.coins_mod = L5_2
    L6_2 = L2_2
    L5_2 = L2_2.get_scores_modifier
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    A0_2.scores_mod = L5_2
    L6_2 = L2_2
    L5_2 = L2_2.get_exp_modifier
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    A0_2.exp_mod = L5_2
    L6_2 = L2_2
    L5_2 = L2_2.get_max_battle_mod
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    A0_2.max_battle_mod = L5_2
    A0_2.pass = L4_2
    L6_2 = A0_2
    L5_2 = A0_2.fill_rewards
    L5_2(L6_2)
  end
end

L12_1.load_battle_data = L14_1
L14_1 = {}
L15_1 = "#43d1ff"
L16_1 = "#ff42ff"
L17_1 = "#ffd700"
L14_1[1] = L15_1
L14_1[2] = L16_1
L14_1[3] = L17_1
L15_1 = {}
L16_1 = {}
L17_1 = -2
L16_1[1] = L17_1
L15_1.buff = L16_1
L16_1 = {}
L17_1 = -4
L16_1[1] = L17_1
L15_1.battle = L16_1
L16_1 = {}
L17_1 = 2
L16_1[1] = L17_1
L15_1.hire = L16_1
L16_1 = {}
L17_1 = -5
L18_1 = -2
L19_1 = -2
L16_1[1] = L17_1
L16_1[2] = L18_1
L16_1[3] = L19_1
L15_1.bonfire = L16_1
L16_1 = {}
L17_1 = -5
L18_1 = -4
L19_1 = -2
L16_1[1] = L17_1
L16_1[2] = L18_1
L16_1[3] = L19_1
L15_1.arena = L16_1
L16_1 = {}
L17_1 = 0
L16_1[1] = L17_1
L15_1.shop = L16_1
L16_1 = {}
L17_1 = 0
L16_1[1] = L17_1
L15_1.boss = L16_1
L16_1 = {}
L17_1 = 0
L16_1[1] = L17_1
L15_1.main_boss = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2._point_data
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rooms_cont"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.quality
  L4_2 = L14_1[L3_2]
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "poi_quality_lb"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["depths_chaos.start_point.room_quality_descr"]
  L9_2 = L4_2
  L10_2 = TRSTR
  L11_2 = "depths_chaos.start_point.room_quality_"
  L12_2 = L3_2
  L11_2 = L11_2 .. L12_2
  L10_2 = L10_2[L11_2]
  L11_2 = "#ffffff"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.complexity = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "rooms"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A0_2._point
  L9_2 = L8_2
  L8_2 = L8_2.dump_current_room
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2.room_id
  L10_2 = 0
  L11_2 = ipairs
  L12_2 = L1_2.rooms
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2
    L17_2 = L1_2.rooms
    L17_2 = L17_2[2]
    if not L17_2 then
      L17_2 = A0_2._point_data
      L16_2 = L17_2.battle_type
    end
    L17_2 = nil
    L18_2 = L15_1[L15_2]
    if not L18_2 then
      L18_2 = {}
      L19_2 = 0
      L18_2[1] = L19_2
    end
    L19_2 = L7_1.create_image_widget
    L20_2 = L6_2
    L21_2 = {}
    L21_2.w = 40
    L21_2.h = 40
    L19_2 = L19_2(L20_2, L21_2)
    L19_2.inheritsPick = false
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L7_2
    L22_2 = L19_2
    L20_2(L21_2, L22_2)
    if L14_2 == L9_2 then
      L20_2 = MyGUI
      L20_2 = L20_2.IntPoint
      L21_2 = 0
      L22_2 = L18_2[L3_2]
      if not L22_2 then
        L22_2 = L18_2[1]
      end
      L20_2 = L20_2(L21_2, L22_2)
      L19_2.position = L20_2
      L20_2 = application
      L20_2 = L20_2.resources
      L21_2 = L20_2
      L20_2 = L20_2.GetDelayedImage
      L22_2 = "gamedata/art/depths_chaos/general/"
      L23_2 = L16_2
      L24_2 = "_"
      L25_2 = L3_2
      L26_2 = ".nxi"
      L22_2 = L22_2 .. L23_2 .. L24_2 .. L25_2 .. L26_2
      L20_2 = L20_2(L21_2, L22_2)
      L19_2.image = L20_2
      L20_2 = TRSTR
      L21_2 = "depths_chaos.start_point.popup_room_"
      L22_2 = L16_2
      L21_2 = L21_2 .. L22_2
      L17_2 = L20_2[L21_2]
    else
      L20_2 = L1_2.complete_rooms_bool
      L20_2 = L20_2[L14_2]
      if L20_2 then
        L20_2 = MyGUI
        L20_2 = L20_2.IntPoint
        L21_2 = 0
        L22_2 = L18_2[L3_2]
        if not L22_2 then
          L22_2 = L18_2[1]
        end
        L20_2 = L20_2(L21_2, L22_2)
        L19_2.position = L20_2
        L20_2 = application
        L20_2 = L20_2.resources
        L21_2 = L20_2
        L20_2 = L20_2.GetDelayedImage
        L22_2 = "gamedata/art/depths_chaos/general/"
        L23_2 = L16_2
        L24_2 = "_"
        L25_2 = L3_2
        L26_2 = ".nxi"
        L22_2 = L22_2 .. L23_2 .. L24_2 .. L25_2 .. L26_2
        L20_2 = L20_2(L21_2, L22_2)
        L19_2.image = L20_2
        L20_2 = TRSTR
        L21_2 = "depths_chaos.start_point.popup_room_"
        L22_2 = L16_2
        L21_2 = L21_2 .. L22_2
        L17_2 = L20_2[L21_2]
        L19_2.colour = "#969696"
        L20_2 = L17_2
        L21_2 = "\n"
        L22_2 = TRSTR
        L22_2 = L22_2["depths_chaos.start_point.popup_room_complete"]
        L17_2 = L20_2 .. L21_2 .. L22_2
      else
        L20_2 = application
        L20_2 = L20_2.resources
        L21_2 = L20_2
        L20_2 = L20_2.GetDelayedImage
        L22_2 = "gamedata/art/depths_chaos/general/unknown_poi.nxi"
        L20_2 = L20_2(L21_2, L22_2)
        L19_2.image = L20_2
        L20_2 = TRSTR
        L17_2 = L20_2["depths_chaos.start_point.popup_room_unknown"]
      end
    end
    L21_2 = L19_2
    L20_2 = L19_2.eventMouseButtonPressed
    
    function L22_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = L17_2
      L2_3 = L2_1.instance
      L3_3 = L2_3
      L2_3 = L2_3.is_developer
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L2_3 = L1_3
        L3_3 = [[


]]
        L4_3 = TRSTR
        L5_3 = "depths_chaos.start_point.popup_room_"
        L6_3 = L15_2
        L5_3 = L5_3 .. L6_3
        L4_3 = L4_3[L5_3]
        L1_3 = L2_3 .. L3_3 .. L4_3
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.show_popup
      L4_3 = A0_3
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L20_2(L21_2, L22_2)
    L20_2 = L19_2.width
    L10_2 = L10_2 + L20_2
    L20_2 = L1_2.rooms
    L21_2 = L14_2 + 1
    L20_2 = L20_2[L21_2]
    if L20_2 then
      L20_2 = L7_1.create_image_widget
      L21_2 = L6_2
      L22_2 = {}
      L22_2.w = 10
      L22_2.h = 10
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = application
      L21_2 = L21_2.resources
      L22_2 = L21_2
      L21_2 = L21_2.GetDelayedImage
      L23_2 = "gamedata/art/depths_chaos/general/arrow.nxi"
      L21_2 = L21_2(L22_2, L23_2)
      L20_2.image = L21_2
      L21_2 = MyGUI
      L21_2 = L21_2.IntPoint
      L22_2 = 0
      L23_2 = 15
      L21_2 = L21_2(L22_2, L23_2)
      L20_2.position = L21_2
      L21_2 = table
      L21_2 = L21_2.insert
      L22_2 = L7_2
      L23_2 = L20_2
      L21_2(L22_2, L23_2)
      L21_2 = L20_2.width
      L21_2 = L10_2 + L21_2
      L10_2 = L21_2 + 8
    end
  end
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = L10_2
  L13_2 = L6_2.height
  L11_2 = L11_2(L12_2, L13_2)
  L6_2.size = L11_2
  L11_2 = L2_2.width
  L11_2 = L11_2 - L10_2
  L11_2 = L11_2 * 0.5
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L11_2
  L14_2 = L6_2.top
  L12_2 = L12_2(L13_2, L14_2)
  L6_2.position = L12_2
  L12_2 = L6_1.center_widgets_in_container_h
  L13_2 = L6_2
  L14_2 = L7_2
  L15_2 = 4
  L12_2(L13_2, L14_2, L15_2)
end

L12_1.fill_rooms_panel = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2._point_data
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "auras_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.debuffs
  if L3_2 then
    L2_2.visible = true
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = "team_auras"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2.width
    L4_2 = L4_2 - 30
    L5_2 = ipairs
    L6_2 = L1_2.debuffs
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L3_2
      L10_2 = L3_2.createWidget
      L12_2 = "Widget"
      L13_2 = "he_cell_relic_38"
      L14_2 = MyGUI
      L14_2 = L14_2.IntCoord
      L15_2 = L4_2
      L16_2 = 0
      L17_2 = 30
      L18_2 = 30
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
      L15_2 = MyGUI
      L15_2 = L15_2.Align
      L15_2 = L15_2()
      L16_2 = ""
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      L10_2.inheritsPick = false
      L12_2 = L10_2
      L11_2 = L10_2.findSkinWidget
      L13_2 = "icon"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = application
      L12_2 = L12_2.resources
      L13_2 = L12_2
      L12_2 = L12_2.GetDelayedImage
      L14_2 = "gamedata/art/"
      L15_2 = L9_2.icon
      L14_2 = L14_2 .. L15_2
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.image = L12_2
      L13_2 = L11_2
      L12_2 = L11_2.findSkinWidget
      L14_2 = "hero_frame"
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.colour = "#ff2400"
      L13_2 = L10_2.width
      L13_2 = L4_2 - L13_2
      L4_2 = L13_2 - 5
      L14_2 = L10_2
      L13_2 = L10_2.eventMouseButtonPressed
      
      function L15_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L1_3 = L9_2.tag
        L2_3 = L9_2.tag
        if L2_3 == "pereodic_hp" then
          L2_3 = L0_1.format
          L3_3 = {}
          L4_3 = TRSTR
          L4_3 = L4_3["depths_chaos.battle_debuff.pereodic_hp"]
          L5_3 = "#ff2400"
          L6_3 = L9_2.value
          L7_3 = "#ffffff"
          L5_3 = L5_3 .. L6_3 .. L7_3
          L3_3.value = L5_3
          L3_3[1] = L4_3
          L2_3 = L2_3(L3_3)
          L1_3 = L2_3
        else
          L2_3 = L9_2.tag
          if L2_3 == "SPEED_MOD" then
            L2_3 = L0_1.format
            L3_3 = {}
            L4_3 = TRSTR
            L4_3 = L4_3["depths_chaos.battle_debuff.speed_mod"]
            L5_3 = "#ff2400"
            L6_3 = L9_2.value
            L7_3 = "%#ffffff"
            L5_3 = L5_3 .. L6_3 .. L7_3
            L3_3.value = L5_3
            L3_3[1] = L4_3
            L2_3 = L2_3(L3_3)
            L1_3 = L2_3
          else
            L2_3 = L0_1.format
            L3_3 = {}
            L4_3 = TRSTR
            L4_3 = L4_3["depths_chaos.battle_debuffs_descr"]
            L5_3 = TRSTR
            L6_3 = "ATTR_"
            L7_3 = L9_2.tag
            L6_3 = L6_3 .. L7_3
            L5_3 = L5_3[L6_3]
            L3_3.attr = L5_3
            L5_3 = "#ff2400"
            L6_3 = L9_2.value
            L7_3 = "#ffffff"
            L5_3 = L5_3 .. L6_3 .. L7_3
            L3_3.value = L5_3
            L3_3[1] = L4_3
            L2_3 = L2_3(L3_3)
            L1_3 = L2_3
          end
        end
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.show_popup
        L4_3 = A0_3
        L5_3 = L1_3
        L2_3(L3_3, L4_3, L5_3)
      end
      
      L13_2(L14_2, L15_2)
    end
  else
    L2_2.visible = false
  end
end

L12_1.fill_debuffs = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2
  L1_2 = A0_2.battle_mod
  L1_2 = L13_1[L1_2]
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.coins_mod
  L2_2 = L2_2 * L1_2
  L3_2 = A0_2.scores_mod
  L3_2 = L3_2 * L1_2
  L4_2 = L2_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league_level
  L8_2 = L4_2
  L7_2 = L4_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "rewards_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "rewards"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0
  L12_2 = 0
  L13_2 = 0
  L14_2 = A0_2.battle_def
  L14_2 = L14_2.team_exp
  L14_2 = L14_2 * L1_2
  L15_2 = A0_2.battle_def
  L15_2 = L15_2.exp
  L16_2 = 0
  L17_2 = 1
  L18_2 = A0_2.battle_def
  L18_2 = L18_2.waves
  L18_2 = L18_2[L17_2]
  while L18_2 do
    L19_2 = ipairs
    L20_2 = L18_2.monster_packs
    if not L20_2 then
      L20_2 = {}
    end
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = L23_2.monsters
      L24_2 = #L24_2
      L16_2 = L16_2 + L24_2
    end
    L19_2 = ipairs
    L20_2 = L18_2.collectables
    if not L20_2 then
      L20_2 = {}
    end
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = L23_2.type
      if L24_2 == "crystal" then
        L24_2 = L23_2.max_hp
        L13_2 = L13_2 + L24_2
      else
        L24_2 = L23_2.type
        if L24_2 == "chest" then
          L24_2 = A0_2._point
          L25_2 = L24_2
          L24_2 = L24_2.get_chest
          L26_2 = L23_2.id
          L24_2 = L24_2(L25_2, L26_2)
          L25_2 = L3_1.chest_types
          L25_2 = L25_2.by_type
          L26_2 = L24_2.tag
          L25_2 = L25_2[L26_2]
          if L25_2 then
            L26_2 = L3_1.get_level
            L27_2 = L25_2.rewards
            L28_2 = L5_2
            L26_2 = L26_2(L27_2, L28_2)
            if L26_2 then
              L27_2 = L26_2.type
              L28_2 = L9_1.reward_type
              L28_2 = L28_2.depths_chaos_coins
              if L27_2 == L28_2 then
                L27_2 = L26_2.amount
                L28_2 = L24_2.count
                L27_2 = L27_2 * L28_2
                L8_2 = L8_2 + L27_2
              end
            end
            L27_2 = L3_1.get_level
            L28_2 = L25_2.levels
            L29_2 = L5_2
            L27_2 = L27_2(L28_2, L29_2)
            if not L27_2 then
              L27_2 = {}
            end
            L28_2 = ipairs
            L29_2 = L27_2.slots
            if not L29_2 then
              L29_2 = {}
            end
            L28_2, L29_2, L30_2 = L28_2(L29_2)
            for L31_2, L32_2 in L28_2, L29_2, L30_2 do
              L33_2 = L3_1.chest_slots
              L33_2 = L33_2.by_id
              L33_2 = L33_2[L32_2]
              L34_2 = L33_2.level_count
              L34_2 = L34_2[L5_2]
              if not L34_2 then
                L34_2 = L33_2.level_count
                L35_2 = L33_2.level_count
                L35_2 = #L35_2
                L34_2 = L34_2[L35_2]
              end
              L35_2 = ipairs
              L36_2 = L33_2.drop
              L36_2 = L36_2.by_drop_id_sorted
              L35_2, L36_2, L37_2 = L35_2(L36_2)
              for L38_2, L39_2 in L35_2, L36_2, L37_2 do
                L40_2 = L39_2.drop_type
                L41_2 = L9_1.drop_type
                L41_2 = L41_2.depths_chaos_coins
                if L40_2 == L41_2 then
                  L40_2 = L24_2.count
                  L40_2 = L34_2 * L40_2
                  L8_2 = L8_2 + L40_2
                end
              end
            end
          end
        end
      end
    end
    L17_2 = L17_2 + 1
    L19_2 = A0_2.battle_def
    L19_2 = L19_2.waves
    L18_2 = L19_2[L17_2]
  end
  L8_2 = L8_2 + L13_2
  L19_2 = A0_2._point_data
  L19_2 = L19_2.top_points
  if not L19_2 then
    L19_2 = 0
  end
  L11_2 = L11_2 + L19_2
  L19_2 = ipairs
  L20_2 = A0_2._point_data
  L20_2 = L20_2.rooms
  L19_2, L20_2, L21_2 = L19_2(L20_2)
  for L22_2, L23_2 in L19_2, L20_2, L21_2 do
    L24_2 = A0_2._point_data
    L24_2 = L24_2.complete_rooms_bool
    L24_2 = L24_2[L22_2]
    if not L24_2 then
      if L23_2 == "arena" then
        L24_2 = A0_2._point_data
        L24_2 = L24_2.quality
        L25_2 = L3_1.depths_chaos_battle_arena
        L25_2 = L25_2.by_id
        L25_2 = L25_2[L24_2]
        if not L25_2 then
          L25_2 = L3_1.depths_chaos_battle_arena
          L25_2 = L25_2.by_id
          L25_2 = L25_2[1]
        end
        L26_2 = L25_2.waves
        L27_2 = L25_2.mobs
        L26_2 = L26_2 * L27_2
        L16_2 = L16_2 + L26_2
        L26_2 = L25_2.chest_type
        if L26_2 then
          L26_2 = L3_1.get_level
          L27_2 = L25_2.chest_type
          L27_2 = L27_2.rewards
          L28_2 = L5_2
          L26_2 = L26_2(L27_2, L28_2)
          if L26_2 then
            L27_2 = L26_2.type
            L28_2 = L9_1.reward_type
            L28_2 = L28_2.depths_chaos_coins
            if L27_2 == L28_2 then
              L27_2 = L26_2.amount
              L8_2 = L8_2 + L27_2
              L27_2 = L26_2.amount
              L12_2 = L12_2 + L27_2
            end
          end
        end
      elseif L23_2 == "battle" then
        L24_2 = nil
        L25_2 = A0_2._point_data
        L25_2 = L25_2.boss_generate_info
        if L25_2 then
          L25_2 = A0_2._point_data
          L25_2 = L25_2.rooms
          L25_2 = #L25_2
          if L22_2 == L25_2 then
            L25_2 = A0_2._point_data
            L25_2 = L25_2.boss_generate_info
            L24_2 = L25_2 or L24_2
            if not L25_2 then
              L25_2 = {}
              L24_2 = L25_2
            end
        end
        else
          L25_2 = A0_2._point_data
          L25_2 = L25_2.generate_info
          L24_2 = L25_2 or L24_2
          if not L25_2 then
            L25_2 = {}
            L24_2 = L25_2
          end
        end
        L25_2 = L24_2.coins
        if not L25_2 then
          L25_2 = 0
        end
        L8_2 = L8_2 + L25_2
        L25_2 = L24_2.coins2
        if not L25_2 then
          L25_2 = 0
        end
        L9_2 = L9_2 + L25_2
        L25_2 = L24_2.top
        if not L25_2 then
          L25_2 = 0
        end
        L11_2 = L11_2 + L25_2
        L25_2 = L24_2.coins
        if not L25_2 then
          L25_2 = 0
        end
        L12_2 = L12_2 + L25_2
      elseif L23_2 == "bonfire" then
        L24_2 = A0_2._point
        L25_2 = L24_2
        L24_2 = L24_2.get_room_bonfire
        L24_2, L25_2 = L24_2(L25_2)
        L26_2 = ipairs
        L27_2 = L25_2 or L27_2
        if not L25_2 then
          L27_2 = {}
        end
        L26_2, L27_2, L28_2 = L26_2(L27_2)
        for L29_2, L30_2 in L26_2, L27_2, L28_2 do
          L31_2 = L30_2.type
          if L31_2 == "coins" then
            L31_2 = L30_2.value
            if not L31_2 then
              L31_2 = 0
            end
            L8_2 = L8_2 + L31_2
            L31_2 = L30_2.value
            if not L31_2 then
              L31_2 = 0
            end
            L12_2 = L12_2 + L31_2
            break
          end
        end
      end
    end
  end
  L19_2 = 0
  L20_2 = A0_2._point
  L20_2 = L20_2.battle_type
  if L20_2 == "main_boss" then
    L20_2 = L4_2.model
    L20_2 = L20_2.depths_chaos
    L21_2 = tonumber
    L22_2 = L20_2.state
    L22_2 = L22_2.map_win
    L21_2 = L21_2(L22_2)
    if L21_2 == 0 then
      L22_2 = ipairs
      L23_2 = L3_1.depths_chaos_first_rewards
      L23_2 = L23_2.by_num_sorted
      L22_2, L23_2, L24_2 = L22_2(L23_2)
      for L25_2, L26_2 in L22_2, L23_2, L24_2 do
        L27_2 = L26_2.type
        L28_2 = L9_1.reward_type
        L28_2 = L28_2.depths_chaos_coins2
        if L27_2 == L28_2 then
          L27_2 = L26_2.amount
          L19_2 = L19_2 + L27_2
        end
      end
    end
  end
  L10_2 = L15_2 * L16_2
  L8_2 = L8_2 * L2_2
  L12_2 = L12_2 * L2_2
  L11_2 = L11_2 * L3_2
  L20_2 = {}
  L21_2 = {}
  L21_2.string_type = "fix_item_icon"
  L21_2.min_amount = 0
  L21_2.amount = L10_2
  L22_2 = A0_2.exp_mod
  if 1 < L22_2 then
    L22_2 = "#24D540"
    if L22_2 then
      goto lbl_318
    end
  end
  L22_2 = "#ffffff"
  ::lbl_318::
  L21_2.color = L22_2
  L21_2.icon = "gamedata/art/coins_heaps/depths_chaos_exp.jpg"
  L22_2 = TRSTR
  L22_2 = L22_2["depths_chaos.exp_description"]
  L21_2.popup = L22_2
  L22_2 = {}
  L22_2.string_type = "fix_item_icon"
  L22_2.min_amount = L12_2
  L22_2.amount = L8_2
  if 1 < L2_2 then
    L23_2 = "#24D540"
    if L23_2 then
      goto lbl_333
    end
  end
  L23_2 = "#ffffff"
  ::lbl_333::
  L22_2.color = L23_2
  L22_2.icon = "gamedata/art/coins_heaps/depths_chaos_coins.jpg"
  L23_2 = TRSTR
  L23_2 = L23_2["depths_chaos.start_point.coins_popup"]
  L22_2.popup = L23_2
  L23_2 = {}
  L23_2.string_type = "fix_item_icon"
  L23_2.amount = L11_2
  if 1 < L3_2 then
    L24_2 = "#24D540"
    if L24_2 then
      goto lbl_347
    end
  end
  L24_2 = "#ffffff"
  ::lbl_347::
  L23_2.color = L24_2
  L23_2.icon = "gamedata/art/coins_heaps/depths_chaos_scores.jpg"
  L24_2 = TRSTR
  L24_2 = L24_2["depths_chaos.start_point.top_points_popup"]
  L23_2.popup = L24_2
  L20_2[1] = L21_2
  L20_2[2] = L22_2
  L20_2[3] = L23_2
  if 0 < L9_2 then
    L21_2 = table
    L21_2 = L21_2.insert
    L22_2 = L20_2
    L23_2 = {}
    L23_2.string_type = "fix_item_icon"
    L23_2.amount = L9_2
    L23_2.icon = "gamedata/art/coins_heaps/depths_chaos_coins2.jpg"
    L23_2.color = "#ffffff"
    L24_2 = TRSTR
    L24_2 = L24_2["depths_chaos.start_point.coins2_popup"]
    L23_2.popup = L24_2
    L21_2(L22_2, L23_2)
  end
  if 0 < L19_2 then
    L21_2 = table
    L21_2 = L21_2.insert
    L22_2 = L20_2
    L23_2 = {}
    L23_2.string_type = "fix_item_icon"
    L23_2.amount = L19_2
    L23_2.icon = "gamedata/art/coins_heaps/depths_chaos_coins2.jpg"
    L23_2.color = "#ffffff"
    L24_2 = TRSTR
    L24_2 = L24_2.boss_depths_chaos_coins2
    L23_2.popup = L24_2
    L21_2(L22_2, L23_2)
  end
  if 0 < L14_2 then
    L21_2 = table
    L21_2 = L21_2.insert
    L22_2 = L20_2
    L23_2 = {}
    L23_2.string_type = "fix_item_icon"
    L23_2.amount = L14_2
    L23_2.icon = "gamedata/art/coins_heaps/exp.jpg"
    if 1 < L1_2 then
      L24_2 = "#24D540"
      if L24_2 then
        goto lbl_396
      end
    end
    L24_2 = "#ffffff"
    ::lbl_396::
    L23_2.color = L24_2
    L24_2 = TRSTR
    L24_2 = L24_2["hero_info.exp_description"]
    L23_2.popup = L24_2
    L21_2(L22_2, L23_2)
  end
  L21_2 = ipairs
  L22_2 = L20_2
  L21_2, L22_2, L23_2 = L21_2(L22_2)
  for L24_2, L25_2 in L21_2, L22_2, L23_2 do
    L26_2 = MyGUI
    L26_2 = L26_2.LayoutManager
    L26_2 = L26_2.getInstancePtr
    L26_2 = L26_2()
    L27_2 = L26_2
    L26_2 = L26_2.loadLayout
    L28_2 = "ui/treasure/reward_empty.layout"
    L29_2 = ""
    L30_2 = L7_2
    L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
    L26_2 = L26_2[1]
    L27_2 = MyGUI
    L27_2 = L27_2.IntPoint
    L28_2 = L7_2.width
    L29_2 = L24_2 * 35
    L28_2 = L28_2 - L29_2
    L29_2 = L26_2.top
    L27_2 = L27_2(L28_2, L29_2)
    L26_2.position = L27_2
    L27_2 = L7_1.fill_event_reward
    L28_2 = L26_2
    L29_2 = L25_2
    L30_2 = {}
    L30_2.is_mini = true
    L27_2 = L27_2(L28_2, L29_2, L30_2)
    L29_2 = L27_2
    L28_2 = L27_2.findWidget
    L30_2 = "x_value"
    L28_2 = L28_2(L29_2, L30_2)
    L30_2 = L28_2
    L29_2 = L28_2.setProperty
    L31_2 = "FontName"
    L32_2 = "ng_main_10_ol"
    L29_2(L30_2, L31_2, L32_2)
    L30_2 = L28_2
    L29_2 = L28_2.setProperty
    L31_2 = "TextAlign"
    L32_2 = "Center"
    L29_2(L30_2, L31_2, L32_2)
    L29_2 = nil
    L30_2 = L25_2.min_amount
    if L30_2 then
      L30_2 = L25_2.min_amount
      L31_2 = L25_2.amount
      if L30_2 < L31_2 then
        L30_2 = L25_2.min_amount
        L31_2 = "-"
        L32_2 = L10_1.int_to_string
        L33_2 = L25_2.amount
        L32_2 = L32_2(L33_2)
        L29_2 = L30_2 .. L31_2 .. L32_2
    end
    else
      L30_2 = L10_1.int_to_string
      L31_2 = L25_2.amount
      L30_2 = L30_2(L31_2)
      L29_2 = L30_2
    end
    L30_2 = L25_2.color
    L31_2 = "x"
    L32_2 = L29_2
    L30_2 = L30_2 .. L31_2 .. L32_2
    L28_2.caption = L30_2
    L28_2.visible = true
    L30_2 = L6_1.setup_button_click
    L31_2 = L26_2
    
    function L32_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L26_2
      L3_3 = L25_2.popup
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L30_2(L31_2, L32_2)
  end
end

L12_1.fill_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.battle_mod
  L1_2 = L13_1[L1_2]
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2._point_data
  L2_2 = L2_2.enter_price
  L2_2 = L2_2 * L1_2
  A0_2.battle_price = L2_2
  L2_2 = A0_2.max_battle_mod
  L2_2 = L1_2 <= L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bottom_cont"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "do_battle"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "dec_raid"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "inc_raid"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L6_2
  L9_2 = L6_2.findWidget
  L11_2 = "do_battle_lb"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L4_2.model
  L10_2 = L10_2.user
  L11_2 = L10_2
  L10_2 = L10_2.get_depths_chaos_attack
  L12_2 = L5_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.battle_price
  L12_2 = L2_2 or L12_2
  L12_2 = L2_2 and L10_2 >= L11_2
  L6_2.stateSelected = L12_2
  if L10_2 >= L11_2 then
    L12_2 = ""
    if L12_2 then
      goto lbl_54
    end
  end
  L12_2 = L5_1.colors
  L12_2 = L12_2.insufficient
  ::lbl_54::
  L13_2 = A0_2.battle_mod
  if 1 < L13_2 then
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L15_2 = L15_2["depths_chaos.multy_battle.start"]
    L14_2.count = L1_2
    L16_2 = L12_2
    L17_2 = L11_2
    L18_2 = "#ffffff"
    L16_2 = L16_2 .. L17_2 .. L18_2
    L14_2.price = L16_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L9_2.caption = L13_2
  else
    L13_2 = L12_2
    L14_2 = L11_2
    L15_2 = "#ffffff"
    L16_2 = TRSTR
    L16_2 = L16_2.icon_depths_chaos_attack
    L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
    L9_2.caption = L13_2
  end
end

L12_1.update_battle_btn = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle_mod
  L2_2 = L2_2 - 1
  if L2_2 <= 0 then
    L3_2 = L13_1
    L2_2 = #L3_2
  end
  A0_2.battle_mod = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.update_battle_btn
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_rewards
  L3_2(L4_2)
end

L12_1.on_dec_raid_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle_mod
  L2_2 = L2_2 + 1
  L3_2 = L13_1
  L3_2 = #L3_2
  if L2_2 > L3_2 then
    L2_2 = 1
  end
  A0_2.battle_mod = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.update_battle_btn
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_rewards
  L3_2(L4_2)
end

L12_1.on_inc_raid_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.update_battle_btn
  L2_2(L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_user_used_squad
  L3_2 = L3_2(L4_2)
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.unit_type
    L11_2 = L9_1.unit_type
    L11_2 = L11_2.pet
    if L10_2 ~= L11_2 then
      L10_2 = L9_2.is_dead
      if not L10_2 then
        L4_2 = L4_2 + 1
      end
    end
  end
  if L4_2 < 1 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = TRSTR
    L8_2 = L8_2["hero_event.team_is_dead"]
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = A1_2.stateSelected
  if not L5_2 then
    L5_2 = A0_2.battle_mod
    L5_2 = L13_1[L5_2]
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = A0_2.max_battle_mod
    if L5_2 > L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.show_pass_window
      L6_2(L7_2)
      return
    end
    L6_2 = L4_1.add_depths_chaos_attack
    L7_2 = {}
    L7_2.parent = A0_2
    L8_2 = A0_2.attack_label
    L7_2.drop_target = L8_2
    L6_2(L7_2)
    return
  end
  if L4_2 < 5 then
    L5_2 = L2_2.depths_chaos
    L6_2 = L5_2
    L5_2 = L5_2.get_user_squad
    L5_2, L6_2 = L5_2(L6_2)
    L7_2 = L2_2.model
    L7_2 = L7_2.depths_chaos_mercenary
    L8_2 = L7_2
    L7_2 = L7_2.dump_all
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = ipairs
    L10_2 = L6_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.is_used
      if not L14_2 then
        L14_2 = L13_2.is_dead
        if not L14_2 then
          L14_2 = L13_2.unit_type
          L15_2 = L9_1.unit_type
          L15_2 = L15_2.hero
          if L14_2 == L15_2 then
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = L8_2
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          end
        end
      end
    end
    L9_2 = ipairs
    L10_2 = L7_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.is_used
      if not L14_2 then
        L14_2 = L13_2.is_dead
        if not L14_2 then
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L8_2
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
        end
      end
    end
    L9_2 = L8_2[1]
    if L9_2 then
      L9_2 = L11_1.show
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["depths_chaos.have_unit_for_battle"]
      L10_2.text = L11_2
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["depths_chaos.add_unit_for_battle"]
      L11_2.text = L12_2
      
      function L12_2()
        local L0_3, L1_3
        A0_2._hire_setup = true
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.close
        L0_3(L1_3)
      end
      
      L11_2.on = L12_2
      L10_2.ok = L11_2
      L11_2 = {}
      L11_2.red = true
      L12_2 = TRSTR
      L12_2 = L12_2.TO_BATTLE
      L11_2.text = L12_2
      
      function L12_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.go_to_battle
        L0_3(L1_3)
      end
      
      L11_2.on = L12_2
      L10_2.cancel = L11_2
      L10_2.outside = "force_close"
      L9_2(L10_2)
      return
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.go_to_battle
  L5_2(L6_2)
end

L12_1.on_do_battle_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle_mod
  L1_2 = L13_1[L1_2]
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.max_battle_mod
  L2_2 = L1_2 or L2_2
  if not (L1_2 <= L2_2) or not L1_2 then
    L2_2 = 1
  end
  A0_2.multy_battle = L2_2
  A0_2.accepted = true
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L12_1.go_to_battle = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.choose_pass.choose_depths_chaos_pass_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L12_1.show_pass_window = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.show_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = "rooms_cont"
  L3_2 = "auras_panel"
  L4_2 = "rewards_panel"
  L5_2 = "bottom_cont"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L2_2 = 0
  L3_2 = 36
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2.visible
    if not L10_2 then
      L10_2 = L9_2.height
      L10_2 = L2_2 + L10_2
      L2_2 = L10_2 + 4
    else
      L10_2 = MyGUI
      L10_2 = L10_2.IntPoint
      L11_2 = L9_2.left
      L12_2 = L3_2
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.position = L10_2
      L10_2 = L9_2.height
      L10_2 = L3_2 + L10_2
      L3_2 = L10_2 + 4
    end
  end
  if 0 < L2_2 then
    L4_2 = A0_2.root
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = A0_2.root
    L6_2 = L6_2.width
    L7_2 = A0_2.root
    L7_2 = L7_2.height
    L7_2 = L7_2 - L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
    L5_2 = A0_2
    L4_2 = A0_2.center_root
    L4_2(L5_2)
  end
end

L12_1.resize_wnd = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._point_data
  L2_2 = L2_2.quality
  L3_2 = L14_1[L2_2]
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["depths_chaos.start_point.quality_descr"]
  L7_2 = L3_2
  L8_2 = TRSTR
  L9_2 = "depths_chaos.start_point.quality_"
  L10_2 = L2_2
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L9_2 = "#ffffff"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2.complexity = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.show_popup
  L7_2 = A1_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L12_1.on_point_quality_img_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L14_1[A0_2]
  if not L1_2 then
    L1_2 = L14_1[1]
  end
  return L1_2
end

L12_1.get_quality_text_color = L16_1
return L12_1
