local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.notification_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.window = A2_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L2_1
  L6_2 = L3_2
  L5_2 = L3_2.loadLayout
  L7_2 = "ui/rune/rune_popup.layout"
  L8_2 = ""
  L9_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.root = L4_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "deuse"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.quality
  L4_2 = L4_1.runes_deuse
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.price
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.gems
  if L4_2 > L5_2 then
    L6_2 = L1_1.colors
    L6_2 = L6_2.insufficient
    if L6_2 then
      goto lbl_23
    end
  end
  L6_2 = ""
  ::lbl_23::
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["rune.deuse"]
  L10_2 = L6_2
  L11_2 = L4_2
  L12_2 = "#ffffff"
  L13_2 = TRSTR
  L13_2 = L13_2.icon_gems
  L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
  L8_2.price = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L2_2.caption = L7_2
end

L6_1.set_deuse_bnt = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "description"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "deuse"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L1_1.get_rune_name
  L9_2 = A1_2.id
  L8_2 = L8_2(L9_2)
  L5_2.caption = L8_2
  L6_2.caption = A2_2
  L9_2 = A0_2
  L8_2 = A0_2.set_deuse_bnt
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.eventMouseButtonPressed
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_deuse_click
    L2_3 = A1_2
    L3_3 = A3_2
    L4_3 = A4_2
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L8_2(L9_2, L10_2)
end

L6_1.update_info = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A2_2.rune
  L4_2 = A2_2.battle_hero
  L5_2 = L4_2.orig_attribs
  L6_2 = L4_2.runes_attribs
  L7_2 = L3_2.def
  L7_2 = L7_2.rune_template_def
  L7_2 = L7_2.levels
  L8_2 = L3_2.level
  L7_2 = L7_2[L8_2]
  L8_2 = nil
  L9_2 = pairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L12_2
    L15_2 = "_INC"
    L14_2 = L14_2 .. L15_2
    L14_2 = L7_2[L14_2]
    if not L14_2 then
      L14_2 = 0
    end
    L15_2 = L12_2
    L16_2 = "_MIN"
    L15_2 = L15_2 .. L16_2
    L15_2 = L7_2[L15_2]
    if not L15_2 then
      L15_2 = 0
    end
    if 0 < L14_2 then
      L16_2 = math
      L16_2 = L16_2.floor
      L17_2 = L5_2[L12_2]
      L17_2 = L17_2 * L14_2
      L17_2 = L17_2 / 100
      L17_2 = L17_2 + 0.5
      L16_2 = L16_2(L17_2)
      L17_2 = L16_2 or L17_2
      if not (L15_2 < L16_2) or not L16_2 then
        L17_2 = L15_2
      end
      if not L8_2 then
        L8_2 = ""
      else
        L18_2 = L8_2
        L19_2 = "\n"
        L8_2 = L18_2 .. L19_2
      end
      L18_2 = L8_2
      L19_2 = TRSTR
      L20_2 = "ATTR_"
      L21_2 = L12_2
      L20_2 = L20_2 .. L21_2
      L19_2 = L19_2[L20_2]
      L20_2 = ": +"
      L21_2 = L17_2
      L8_2 = L18_2 .. L19_2 .. L20_2 .. L21_2
    end
  end
  L10_2 = A0_2
  L9_2 = A0_2.update_info
  L11_2 = L3_2
  L12_2 = L8_2
  L13_2 = A2_2.slot_id
  L14_2 = A1_2
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.show_on_widget
  L11_2 = A1_2
  L9_2(L10_2, L11_2)
end

L6_1.show = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.def
  L4_2 = L4_2.quality
  L5_2 = L4_1.runes_deuse
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.price
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gems
  if L5_2 > L6_2 then
    L7_2 = L5_1.need_more_gems
    L8_2 = {}
    L8_2.cost = L5_2
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.set_deuse_bnt
      L2_3 = A1_2
      L0_3(L1_3, L2_3)
    end
    
    L8_2.wait_callback = L9_2
    
    function L9_2()
      local L0_3, L1_3
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.hide
      L0_3(L1_3)
    end
    
    L8_2.fail_callback = L9_2
    L7_2(L8_2)
  else
    L7_2 = A0_2.window
    L8_2 = L7_2
    L7_2 = L7_2.deuse_rune
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.hide
    L7_2(L8_2)
  end
end

L6_1.on_deuse_click = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L6_1.close = L7_1
return L6_1
