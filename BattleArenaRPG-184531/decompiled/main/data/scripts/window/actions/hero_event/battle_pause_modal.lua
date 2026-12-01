local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.battle_pause_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.actions.hero_event.choose_buffs_alert"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "he_battle_pause"

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/battle/he_pause_window.layout"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.setup_pause_window
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_bufs_info
  L1_2(L2_2)
end

L7_1.setup_pause_window = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tags_widget"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.inheritsPick = true
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "buffs_widget"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.inheritsPick = true
  L3_2 = A0_2.model
  L3_2 = L3_2.battle_tags
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = A0_2.model
  L4_2 = L4_2.battle_relics
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = 0
  L6_2 = 0
  L7_2 = {}
  L8_2 = pairs
  L9_2 = L3_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L1_2
    L13_2 = L1_2.createWidget
    L15_2 = "Widget"
    L16_2 = "he_cell_tag_38"
    L17_2 = MyGUI
    L17_2 = L17_2.IntCoord
    L18_2 = L5_2
    L19_2 = L6_2
    L20_2 = 38
    L21_2 = 38
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2()
    L19_2 = ""
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L15_2 = L13_2
    L14_2 = L13_2.findSkinWidget
    L16_2 = "normal_icon"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = images
    L15_2 = L15_2.icons
    L15_2 = L15_2.tags
    L15_2 = L15_2[L11_2]
    L14_2.image = L15_2
    L16_2 = L13_2
    L15_2 = L13_2.findSkinWidget
    L17_2 = "normal_frame"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = false
    L17_2 = L13_2
    L16_2 = L13_2.eventMouseButtonClick
    
    function L18_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = L0_1.format
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3["hero_event.tags_buff.descr"]
      L4_3 = L4_1.colors
      L4_3 = L4_3.attrib
      L5_3 = L4_1.get_tag_name
      L6_3 = L11_2
      L5_3 = L5_3(L6_3)
      L6_3 = "#ffffff"
      L4_3 = L4_3 .. L5_3 .. L6_3
      L2_3.tag = L4_3
      L4_3 = L4_1.colors
      L4_3 = L4_3.attrib
      L5_3 = L12_2.add_hp
      L6_3 = "#ffffff"
      L4_3 = L4_3 .. L5_3 .. L6_3
      L2_3.hp_proc = L4_3
      L4_3 = L4_1.colors
      L4_3 = L4_3.attrib
      L5_3 = L12_2.add_dmg
      L6_3 = "#ffffff"
      L4_3 = L4_3 .. L5_3 .. L6_3
      L2_3.mp_proc = L4_3
      L2_3[1] = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.show_buffs_popup
      L4_3 = A0_3
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L16_2(L17_2, L18_2)
    L5_2 = L5_2 + 40
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L7_2
    L18_2 = L13_2
    L16_2(L17_2, L18_2)
  end
  L8_2 = L5_1.center_widgets_in_container_h
  L9_2 = L1_2
  L10_2 = L7_2
  L11_2 = 0
  L12_2 = nil
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L7_2[1]
  if L8_2 then
    L8_2 = L1_2.height
    if L8_2 then
      goto lbl_80
    end
  end
  L8_2 = 0
  ::lbl_80::
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L2_2.left
  L11_2 = L2_2.top
  L11_2 = L11_2 + L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L2_2.position = L9_2
  L5_2 = 0
  L9_2 = {}
  L10_2 = L2_1.instance
  L11_2 = L10_2.model
  L11_2 = L11_2.hero_event_squad
  L13_2 = L11_2
  L12_2 = L11_2.get_squad_level
  L12_2 = L12_2(L13_2)
  L14_2 = L2_2
  L13_2 = L2_2.createWidget
  L15_2 = "Widget"
  L16_2 = "PanelEmpty"
  L17_2 = MyGUI
  L17_2 = L17_2.IntCoord
  L18_2 = 0
  L19_2 = L6_2
  L20_2 = L2_2.width
  L21_2 = 40
  L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
  L18_2 = MyGUI
  L18_2 = L18_2.Align
  L18_2 = L18_2()
  L19_2 = ""
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L13_2.inheritsPick = true
  L14_2 = ipairs
  L15_2 = L4_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L20_2 = L13_2
    L19_2 = L13_2.createWidget
    L21_2 = "Widget"
    L22_2 = "he_cell_relic_38"
    L23_2 = MyGUI
    L23_2 = L23_2.IntCoord
    L24_2 = L5_2
    L25_2 = 0
    L26_2 = 38
    L27_2 = 38
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
    L24_2 = MyGUI
    L24_2 = L24_2.Align
    L24_2 = L24_2()
    L25_2 = ""
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
    L20_2 = true
    L21_2 = pairs
    L22_2 = A0_2.model
    L22_2 = L22_2.processed_perks
    if not L22_2 then
      L22_2 = {}
    end
    L21_2, L22_2, L23_2 = L21_2(L22_2)
    for L24_2, L25_2 in L21_2, L22_2, L23_2 do
      L26_2 = ipairs
      L27_2 = L25_2
      L26_2, L27_2, L28_2 = L26_2(L27_2)
      for L29_2, L30_2 in L26_2, L27_2, L28_2 do
        L31_2 = L30_2.buff_id
        L32_2 = L18_2.buff_id
        if L31_2 == L32_2 then
          L20_2 = false
          break
        end
      end
    end
    L21_2 = L6_1.fill_buff_layout
    L22_2 = L19_2
    L23_2 = {}
    L24_2 = L3_1.relics
    L24_2 = L24_2.by_id
    L25_2 = L18_2.relic_id
    L24_2 = L24_2[L25_2]
    L23_2.relic_def = L24_2
    L24_2 = L20_2
    L21_2(L22_2, L23_2, L24_2)
    L22_2 = L19_2
    L21_2 = L19_2.eventMouseButtonClick
    
    function L23_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = L4_1.get_relic_descr
      L2_3 = L18_2.relic_id
      L3_3 = {}
      L4_3 = L12_2
      L3_3.level = L4_3
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = L20_2
      if L2_3 then
        L2_3 = L1_3
        L3_3 = [[


]]
        L4_3 = TRSTR
        L4_3 = L4_3["hero_event.buff_deactivate"]
        L1_3 = L2_3 .. L3_3 .. L4_3
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.show_buffs_popup
      L4_3 = A0_3
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L21_2(L22_2, L23_2)
    L5_2 = L5_2 + 40
    L21_2 = table
    L21_2 = L21_2.insert
    L22_2 = L9_2
    L23_2 = L19_2
    L21_2(L22_2, L23_2)
    L21_2 = L2_2.width
    if L5_2 >= L21_2 then
      L21_2 = L17_2 + 1
      L21_2 = L4_2[L21_2]
      if L21_2 then
        L5_2 = 0
        L6_2 = L6_2 + 40
        L22_2 = L2_2
        L21_2 = L2_2.createWidget
        L23_2 = "Widget"
        L24_2 = "PanelEmpty"
        L25_2 = MyGUI
        L25_2 = L25_2.IntCoord
        L26_2 = 0
        L27_2 = L6_2
        L28_2 = L2_2.width
        L29_2 = 40
        L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
        L26_2 = MyGUI
        L26_2 = L26_2.Align
        L26_2 = L26_2()
        L27_2 = ""
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
        L13_2 = L21_2
        L13_2.inheritsPick = true
        L21_2 = {}
        L9_2 = L21_2
      end
    end
  end
  L14_2 = L5_1.center_widgets_in_container_h
  L15_2 = L13_2
  L16_2 = L9_2
  L17_2 = 0
  L18_2 = nil
  L14_2(L15_2, L16_2, L17_2, L18_2)
  L14_2 = L9_2[1]
  if L14_2 then
    L6_2 = L6_2 + 40
    L8_2 = L8_2 + L6_2
    L14_2 = MyGUI
    L14_2 = L14_2.IntSize
    L15_2 = L2_2.width
    L16_2 = L6_2
    L14_2 = L14_2(L15_2, L16_2)
    L2_2.size = L14_2
  end
  if L8_2 == 0 then
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "buffs_caption"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = TRSTR
    L15_2 = L15_2["hero_event.no_buffs_in_battle"]
    L14_2.caption = L15_2
  else
    L14_2 = A0_2.root
    L15_2 = MyGUI
    L15_2 = L15_2.IntSize
    L16_2 = A0_2.root
    L16_2 = L16_2.width
    L17_2 = A0_2.root
    L17_2 = L17_2.height
    L17_2 = L17_2 + L8_2
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.size = L15_2
    L15_2 = A0_2
    L14_2 = A0_2.center_root
    L14_2(L15_2)
  end
end

L7_1.fill_bufs_info = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.show_buffs_popup = L8_1
return L7_1
