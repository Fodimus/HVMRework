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
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1.name = "depths_chaos_battle_pause"

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.model = A1_2
  A0_2.allow_cancel = A2_2
  A0_2.layout = "ui/actions/depths_chaos/battle_pause.layout"
end

L6_1._init = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1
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
  A0_2.notification_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_pause_window
  L1_2(L2_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A0_2.model
  L3_2 = L3_2.point_id
  L3_2 = L2_2[L3_2]
  L5_2 = L3_2
  L4_2 = L3_2.dump
  L4_2 = L4_2(L5_2)
  A0_2._point_data = L4_2
  L4_2 = A0_2._point_data
  L4_2 = L4_2.is_completed
  if L4_2 then
    A0_2.allow_cancel = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "retire"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.stateSelected = false
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "point_quality_img"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "wnd_caption"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["depths_chaos.pause_window.caption"]
  L9_2 = L2_2.state
  L9_2 = L9_2.stage
  L7_2.stage = L9_2
  L9_2 = A0_2._point_data
  L9_2 = L9_2.id
  L7_2.point = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = "gamedata/art/depths_chaos/general/quality_"
  L6_2 = A0_2._point_data
  L6_2 = L6_2.quality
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
  L6_2 = A0_2.fill_buffs_info
  L6_2(L7_2)
end

L6_1.setup_pause_window = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "debuffs_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.inheritsPick = true
  L2_2 = A0_2._point_data
  L2_2 = L2_2.debuffs
  if not L2_2 then
    L2_2 = {}
  end
  if L2_2 then
    L3_2 = L2_2[1]
    if L3_2 then
      L1_2.visible = true
    end
  end
  L3_2 = 0
  L4_2 = 0
  L5_2 = {}
  L6_2 = 30
  L7_2 = 2
  L8_2 = L6_2 + L7_2
  L8_2 = L8_2 * 6
  L10_2 = L1_2
  L9_2 = L1_2.createWidget
  L11_2 = "Widget"
  L12_2 = "PanelEmpty"
  L13_2 = MyGUI
  L13_2 = L13_2.IntCoord
  L14_2 = L1_2.width
  L14_2 = L14_2 - L8_2
  L14_2 = L14_2 / 2
  L15_2 = 20
  L16_2 = L8_2
  L17_2 = L6_2 + L7_2
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L14_2 = MyGUI
  L14_2 = L14_2.Align
  L15_2 = "HCenter Top"
  L14_2 = L14_2(L15_2)
  L15_2 = ""
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2.inheritsPick = true
  L10_2 = pairs
  L11_2 = L2_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2
    L17_2 = L9_2
    L16_2 = L9_2.createWidget
    L18_2 = "Widget"
    L19_2 = "he_cell_relic_38"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = L3_2
    L22_2 = L4_2
    L23_2 = L6_2
    L24_2 = L6_2
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2()
    L22_2 = ""
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L18_2 = L16_2
    L17_2 = L16_2.findSkinWidget
    L19_2 = "icon"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = application
    L18_2 = L18_2.resources
    L19_2 = L18_2
    L18_2 = L18_2.GetDelayedImage
    L20_2 = "gamedata/art/"
    L21_2 = L15_2.icon
    L20_2 = L20_2 .. L21_2
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.image = L18_2
    L19_2 = L17_2
    L18_2 = L17_2.findSkinWidget
    L20_2 = "hero_frame"
    L18_2 = L18_2(L19_2, L20_2)
    L18_2.colour = "#ff2400"
    L20_2 = L16_2
    L19_2 = L16_2.eventMouseButtonClick
    
    function L21_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L1_3 = L15_2.tag
      L2_3 = L15_2.tag
      if L2_3 == "pereodic_hp" then
        L2_3 = L0_1.format
        L3_3 = {}
        L4_3 = TRSTR
        L4_3 = L4_3["depths_chaos.battle_debuff.pereodic_hp"]
        L5_3 = "#ff2400"
        L6_3 = L15_2.value
        L7_3 = "#ffffff"
        L5_3 = L5_3 .. L6_3 .. L7_3
        L3_3.value = L5_3
        L3_3[1] = L4_3
        L2_3 = L2_3(L3_3)
        L1_3 = L2_3
      else
        L2_3 = L15_2.tag
        if L2_3 == "SPEED_MOD" then
          L2_3 = L0_1.format
          L3_3 = {}
          L4_3 = TRSTR
          L4_3 = L4_3["depths_chaos.battle_debuff.speed_mod"]
          L5_3 = "#ff2400"
          L6_3 = L15_2.value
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
          L7_3 = L15_2.tag
          L6_3 = L6_3 .. L7_3
          L5_3 = L5_3[L6_3]
          L3_3.attr = L5_3
          L5_3 = "#ff2400"
          L6_3 = L15_2.value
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
      L2_3 = L2_3.show_buffs_popup
      L4_3 = A0_3
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L19_2(L20_2, L21_2)
    L19_2 = L3_2 + L6_2
    L3_2 = L19_2 + L7_2
    L19_2 = table
    L19_2 = L19_2.insert
    L20_2 = L5_2
    L21_2 = L16_2
    L19_2(L20_2, L21_2)
  end
  L10_2 = L5_1.center_widgets_in_container_h
  L11_2 = L9_2
  L12_2 = L5_2
  L13_2 = L7_2
  L14_2 = nil
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L10_2 = L5_2[1]
  if L10_2 then
    L10_2 = L1_2.height
    L10_2 = L10_2 + 4
    if L10_2 then
      goto lbl_105
    end
  end
  L10_2 = 0
  ::lbl_105::
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "buffs_panel"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.inheritsPick = true
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L11_2.left
  L14_2 = L11_2.top
  L14_2 = L14_2 + L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.position = L12_2
  L12_2 = A0_2.model
  L12_2 = L12_2.active_buffs
  if not L12_2 then
    L12_2 = {}
  end
  L13_2 = L12_2[1]
  if L13_2 then
    L11_2.visible = true
  end
  L3_2 = 0
  L13_2 = {}
  L4_2 = 20
  L14_2 = L11_2.width
  L14_2 = L14_2 - L8_2
  L14_2 = L14_2 / 2
  L16_2 = L11_2
  L15_2 = L11_2.createWidget
  L17_2 = "Widget"
  L18_2 = "PanelEmpty"
  L19_2 = MyGUI
  L19_2 = L19_2.IntCoord
  L20_2 = L14_2
  L21_2 = L4_2
  L22_2 = L8_2
  L23_2 = L6_2 + L7_2
  L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
  L20_2 = MyGUI
  L20_2 = L20_2.Align
  L20_2 = L20_2()
  L21_2 = ""
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L15_2.inheritsPick = true
  L16_2 = ipairs
  L17_2 = L12_2
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L22_2 = L15_2
    L21_2 = L15_2.createWidget
    L23_2 = "Widget"
    L24_2 = "he_cell_relic_38"
    L25_2 = MyGUI
    L25_2 = L25_2.IntCoord
    L26_2 = L3_2
    L27_2 = 0
    L28_2 = L6_2
    L29_2 = L6_2
    L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
    L26_2 = MyGUI
    L26_2 = L26_2.Align
    L26_2 = L26_2()
    L27_2 = ""
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
    L22_2 = true
    L24_2 = L21_2
    L23_2 = L21_2.findSkinWidget
    L25_2 = "icon"
    L23_2 = L23_2(L24_2, L25_2)
    L24_2 = application
    L24_2 = L24_2.resources
    L25_2 = L24_2
    L24_2 = L24_2.GetDelayedImage
    L26_2 = "gamedata/art/depths_chaos/buffs_icons/"
    L27_2 = L20_2.passive_attr
    L28_2 = ".nxi"
    L26_2 = L26_2 .. L27_2 .. L28_2
    L24_2 = L24_2(L25_2, L26_2)
    L23_2.image = L24_2
    L25_2 = L23_2
    L24_2 = L23_2.findSkinWidget
    L26_2 = "hero_frame"
    L24_2 = L24_2(L25_2, L26_2)
    L24_2.colour = "#1efc12"
    L26_2 = L21_2
    L25_2 = L21_2.eventMouseButtonClick
    
    function L27_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
      L1_3 = L20_2.value
      L2_3 = L20_2.add
      if L2_3 then
        L2_3 = ""
        if L2_3 then
          goto lbl_9
        end
      end
      L2_3 = "%"
      ::lbl_9::
      L3_3 = L0_1.format
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3["depths_chaos.battle_buffs_descr"]
      L6_3 = TRSTR
      L7_3 = "ATTR_"
      L8_3 = L20_2.passive_attr
      L7_3 = L7_3 .. L8_3
      L6_3 = L6_3[L7_3]
      L4_3.attr = L6_3
      L6_3 = L4_1.colors
      L6_3 = L6_3.attrib_base
      L7_3 = L1_3
      L8_3 = L2_3
      L9_3 = "#ffffff"
      L6_3 = L6_3 .. L7_3 .. L8_3 .. L9_3
      L4_3.value = L6_3
      L4_3[1] = L5_3
      L3_3 = L3_3(L4_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.show_buffs_popup
      L6_3 = A0_3
      L7_3 = L3_3
      L4_3(L5_3, L6_3, L7_3)
    end
    
    L25_2(L26_2, L27_2)
    L25_2 = L3_2 + L6_2
    L3_2 = L25_2 + L7_2
    L25_2 = table
    L25_2 = L25_2.insert
    L26_2 = L13_2
    L27_2 = L21_2
    L25_2(L26_2, L27_2)
    L25_2 = L15_2.width
    if L3_2 >= L25_2 then
      L25_2 = L19_2 + 1
      L25_2 = L12_2[L25_2]
      if L25_2 then
        L3_2 = 0
        L25_2 = L4_2 + L6_2
        L4_2 = L25_2 + L7_2
        L26_2 = L11_2
        L25_2 = L11_2.createWidget
        L27_2 = "Widget"
        L28_2 = "PanelEmpty"
        L29_2 = MyGUI
        L29_2 = L29_2.IntCoord
        L30_2 = L14_2
        L31_2 = L4_2
        L32_2 = L8_2
        L33_2 = L6_2 + L7_2
        L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2)
        L30_2 = MyGUI
        L30_2 = L30_2.Align
        L30_2 = L30_2()
        L31_2 = ""
        L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
        L15_2 = L25_2
        L15_2.inheritsPick = true
        L25_2 = {}
        L13_2 = L25_2
      end
    end
  end
  L16_2 = L5_1.center_widgets_in_container_h
  L17_2 = L15_2
  L18_2 = L13_2
  L19_2 = L7_2
  L20_2 = nil
  L16_2(L17_2, L18_2, L19_2, L20_2)
  L16_2 = L13_2[1]
  if L16_2 then
    L16_2 = L4_2 + L6_2
    L16_2 = L16_2 + L7_2
    L4_2 = L16_2 + 4
    L16_2 = L10_2 + L4_2
    L10_2 = L16_2 + 4
    L16_2 = MyGUI
    L16_2 = L16_2.IntSize
    L17_2 = L11_2.width
    L18_2 = L4_2
    L16_2 = L16_2(L17_2, L18_2)
    L11_2.size = L16_2
  end
  if L10_2 == 0 then
    L16_2 = A0_2.root
    L17_2 = L16_2
    L16_2 = L16_2.findWidget
    L18_2 = "buffs_caption"
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = TRSTR
    L17_2 = L17_2["hero_event.no_buffs_in_battle"]
    L16_2.caption = L17_2
  else
    L16_2 = A0_2.root
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = A0_2.root
    L18_2 = L18_2.width
    L19_2 = A0_2.root
    L19_2 = L19_2.height
    L19_2 = L19_2 + L10_2
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.size = L17_2
    L17_2 = A0_2
    L16_2 = A0_2.center_root
    L16_2(L17_2)
  end
end

L6_1.fill_buffs_info = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.continue = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L6_1.on_continue_MouseButtonClick = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  A0_2.continue = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L6_1.on_window_close_pressed = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.on_close = L7_1
L7_1 = {}
L8_1 = "#43d1ff"
L9_1 = "#ff42ff"
L10_1 = "#ff2400"
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._point_data
  L2_2 = L2_2.quality
  L3_2 = L7_1[L2_2]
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
  L5_2 = A0_2.show_buffs_popup
  L7_2 = A1_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L6_1.on_point_quality_img_MouseButtonClick = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L6_1.show_buffs_popup = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.allow_cancel
  if not L1_2 then
    L1_2 = TRSTR
    L1_2 = L1_2["depths_chaos.cant_retire_battle"]
    L2_2 = A0_2.notification_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = (...)
    L5_2 = L1_2
    L2_2(L3_2, L4_2, L5_2)
  else
    A0_2.continue = false
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L6_1.on_retire_MouseButtonClick = L8_1
return L6_1
