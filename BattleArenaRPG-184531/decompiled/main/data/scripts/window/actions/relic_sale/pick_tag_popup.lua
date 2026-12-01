local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.parent_visible = true
L5_1.name = "pick_tag_popup"
L6_1 = {}
L7_1 = "elf"
L8_1 = "robot"
L9_1 = "unholy"
L10_1 = "dwarf"
L11_1 = "ordu"
L12_1 = "sea_guards"
L13_1 = "beast"
L14_1 = "hunter"
L15_1 = "light"
L16_1 = "fly"
L6_1[1] = L7_1
L6_1[2] = L8_1
L6_1[3] = L9_1
L6_1[4] = L10_1
L6_1[5] = L11_1
L6_1[6] = L12_1
L6_1[7] = L13_1
L6_1[8] = L14_1
L6_1[9] = L15_1
L6_1[10] = L16_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/relic_sale/pick_tag_popup.layout"
  A0_2.tag = nil
end

L5_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_tags"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 5
  L3_2 = 30
  L4_2 = 1
  L5_2 = L6_1
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = L1_2
    L8_2 = L1_2.createWidget
    L10_2 = "Widget"
    L11_2 = "PanelEmpty"
    L12_2 = MyGUI
    L12_2 = L12_2.IntCoord
    L13_2 = L2_2
    L14_2 = L3_2
    L15_2 = 40
    L16_2 = 40
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = MyGUI
    L13_2 = L13_2.Align
    L14_2 = "Center"
    L13_2 = L13_2(L14_2)
    L14_2 = ""
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L10_2 = L8_2
    L9_2 = L8_2.createWidget
    L11_2 = "ImageWidget"
    L12_2 = "ng_common_image_skin"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = 0
    L15_2 = 0
    L16_2 = 40
    L17_2 = 40
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L15_2 = "Center"
    L14_2 = L14_2(L15_2)
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = application
    L10_2 = L10_2.resources
    L11_2 = L10_2
    L10_2 = L10_2.GetDelayedImage
    L12_2 = "gamedata/art/relic_sale/relic_sale_bg_tags.nxi"
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.image = L10_2
    L11_2 = L8_2
    L10_2 = L8_2.createWidget
    L12_2 = "ImageWidget"
    L13_2 = "ng_common_image_skin"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = 3
    L16_2 = 3
    L17_2 = 34
    L18_2 = 34
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L16_2 = "Center"
    L15_2 = L15_2(L16_2)
    L16_2 = ""
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = images
    L11_2 = L11_2.icons
    L11_2 = L11_2.tags
    L12_2 = L6_1[L7_2]
    L11_2 = L11_2[L12_2]
    L10_2.image = L11_2
    L12_2 = L10_2
    L11_2 = L10_2.eventMouseButtonPressed
    
    function L13_2()
      local L0_3, L1_3
      L0_3 = L7_2
      L0_3 = L6_1[L0_3]
      A0_2.tag = L0_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L11_2(L12_2, L13_2)
    if L7_2 == 5 then
      L11_2 = 5
      if L11_2 then
        goto lbl_85
        L2_2 = L11_2 or L2_2
      end
    end
    L2_2 = L2_2 + 45
    ::lbl_85::
    if L7_2 == 5 then
      L11_2 = L3_2 + 45
      L3_2 = L11_2 or L3_2
      if not L11_2 then
      end
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "tags_pick_popup_descr"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["relic_sale.pick_special"]
  L4_2.caption = L5_2
end

L5_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.on_close = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_all_panel_MouseButtonClick = L7_1
return L5_1
