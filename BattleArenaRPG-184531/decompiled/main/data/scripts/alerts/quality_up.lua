local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "alerts.base_hero_upgrade"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = L2_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)
L5_1.name = "quality_up"
L5_1.parent_visible = true
L5_1.skip_checker_present = true

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.hero
  A0_2.hero = L2_2
  A0_2.layout = "ui/alerts/improve_hero_dark_wnd.layout"
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rank_caption"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2.visible = true
  end
  L2_2 = L1_1.rank_to_color
  L3_2 = A0_2.hero
  L3_2 = L3_2.new
  L3_2 = L3_2.rank
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "upgrade_frame"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.colour = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "upgrade_frame"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.rank_to_frame
  L5_2 = A0_2.hero
  L5_2 = L5_2.new
  L5_2 = L5_2.rank
  L4_2 = L4_2(L5_2)
  L3_2.multistate = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "upgrade_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L5_2 = L1_1.rank_to_name
  L6_2 = A0_2.hero
  L6_2 = L6_2.new
  L6_2 = L6_2.rank
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.prepare_star
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "upgrade_frame"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.show_new_skill
  L3_2(L4_2)
end

L5_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L0_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero
  L2_2 = L2_2.new
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.groups
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.unlock
    L9_2 = A0_2.hero
    L9_2 = L9_2.new
    L9_2 = L9_2.rank
    if L8_2 == L9_2 then
      L8_2 = L7_2.skill_id
      L2_2.id = L8_2
      L8_2 = L7_2.icon
      L2_2.icon = L8_2
    end
  end
  L3_2 = L2_2.id
  if L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "icon"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_1.get_skill_icon
    L5_2 = L2_2.icon
    L4_2 = L4_2(L5_2)
    L3_2.image = L4_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "new_skill_lable"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "skill_slot"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "list_gradient"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "frame_caption"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "attributes_list"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = MyGUI
      L5_2 = L5_2.IntSize
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "attributes_list"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2 = L6_2.width
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "attributes_list"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2.height
      L7_2 = L7_2 - 35
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.size = L5_2
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "attributes"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = MyGUI
      L5_2 = L5_2.IntSize
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "attributes"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2 = L6_2.width
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "attributes"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2.height
      L7_2 = L7_2 - 35
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.size = L5_2
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "skill_frame"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L1_1.rank_to_color
      L6_2 = A0_2.hero
      L6_2 = L6_2.new
      L6_2 = L6_2.rank
      L5_2 = L5_2(L6_2)
      L4_2.colour = L5_2
      L5_2 = L3_2
      L4_2 = L3_2.eventMouseButtonPressed
      
      function L6_2(A0_3, A1_3, A2_3, A3_3)
        local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
        L4_3 = A0_2.skill_popup
        if not L4_3 then
          L4_3 = L4_1
          L5_3 = MyGUI
          L5_3 = L5_3.LayoutManager
          L5_3 = L5_3.getInstancePtr
          L5_3 = L5_3()
          L6_3 = L5_3
          L5_3 = L5_3.loadLayout
          L7_3 = "ui/common/notification_popup2.layout"
          L8_3 = ""
          L9_3 = A0_2.root
          L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
          L5_3 = L5_3[1]
          L6_3 = {}
          L6_3.resizable = true
          L4_3 = L4_3(L5_3, L6_3)
          A0_2.skill_popup = L4_3
        end
        L4_3 = A0_2.skill_popup
        L5_3 = L4_3
        L4_3 = L4_3.show_on_widget
        L6_3 = L3_2
        L7_3 = {}
        L8_3 = TRSTR
        L9_3 = "skill."
        L10_3 = L2_2.id
        L11_3 = ".name"
        L9_3 = L9_3 .. L10_3 .. L11_3
        L8_3 = L8_3[L9_3]
        L7_3.name = L8_3
        L8_3 = TRSTR
        L9_3 = "skill."
        L10_3 = L2_2.id
        L11_3 = ".descr"
        L9_3 = L9_3 .. L10_3 .. L11_3
        L8_3 = L8_3[L9_3]
        L7_3.description = L8_3
        L4_3(L5_3, L6_3, L7_3)
      end
      
      L4_2(L5_2, L6_2)
    else
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "name"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = TRSTR
      L6_2 = "skill."
      L7_2 = L2_2.id
      L8_2 = ".name"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L5_2 = L5_2[L6_2]
      L4_2.caption = L5_2
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "description_scroll_area"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = size
      L5_2.canvasSize = L6_2
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "description"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = TRSTR
      L7_2 = "skill."
      L8_2 = L2_2.id
      L9_2 = ".descr"
      L7_2 = L7_2 .. L8_2 .. L9_2
      L6_2 = L6_2[L7_2]
      L5_2.caption = L6_2
      L6_2 = MyGUI
      L6_2 = L6_2.IntSize
      L7_2 = L5_2.textSize
      L7_2 = L7_2.width
      L8_2 = L5_2.textSize
      L8_2 = L8_2.height
      L8_2 = L8_2 + 2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.size = L6_2
      L7_2 = A0_2.root
      L8_2 = MyGUI
      L8_2 = L8_2.IntSize
      L9_2 = A0_2.root
      L9_2 = L9_2.width
      L10_2 = A0_2.root
      L10_2 = L10_2.height
      L10_2 = L10_2 + 60
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.size = L8_2
      L8_2 = A0_2
      L7_2 = A0_2.center_root
      L7_2(L8_2)
    end
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "frame_caption"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = L2_2.id
      if not L3_2 then
        L3_2 = A0_2.root
        L4_2 = L3_2
        L3_2 = L3_2.findWidget
        L5_2 = "attributes_list"
        L3_2 = L3_2(L4_2, L5_2)
        L5_2 = L3_2
        L4_2 = L3_2.getChildCount
        L4_2 = L4_2(L5_2)
        L5_2 = MyGUI
        L5_2 = L5_2.IntSize
        L6_2 = L3_2.width
        L7_2 = L3_2.height
        L8_2 = math
        L8_2 = L8_2.ceil
        L9_2 = L4_2 / 2
        L8_2 = L8_2(L9_2)
        L8_2 = 5 - L8_2
        L8_2 = 15 * L8_2
        L7_2 = L7_2 - L8_2
        L5_2 = L5_2(L6_2, L7_2)
        L3_2.size = L5_2
        L5_2 = A0_2.root
        L6_2 = L5_2
        L5_2 = L5_2.findWidget
        L7_2 = "attributes"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = MyGUI
        L6_2 = L6_2.IntSize
        L7_2 = L5_2.width
        L8_2 = L5_2.height
        L9_2 = math
        L9_2 = L9_2.ceil
        L10_2 = L4_2 / 2
        L9_2 = L9_2(L10_2)
        L9_2 = 5 - L9_2
        L9_2 = 15 * L9_2
        L8_2 = L8_2 - L9_2
        L6_2 = L6_2(L7_2, L8_2)
        L5_2.size = L6_2
        L6_2 = A0_2.root
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "attributes_list"
        L6_2 = L6_2(L7_2, L8_2)
        L8_2 = L6_2
        L7_2 = L6_2.findSkinWidget
        L9_2 = "VScroll"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = false
      end
    end
  end
end

L5_1.show_new_skill = L6_1
return L5_1
