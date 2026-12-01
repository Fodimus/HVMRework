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
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.parent_visible = true
L9_1.name = "soulstone_list_modal"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.soulstone_type = A1_2
  L2_2 = TRSTR
  L2_2 = L2_2["soulstone_list.title"]
  A0_2.title = L2_2
  A0_2.layout = "ui/chest_info/soulstone_window.layout"
end

L9_1._init = L10_1

function L10_1(A0_2, ...)
  local L1_2
end

L9_1.init_gui = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.init_gui
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.title
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 2
  L4_2 = tonumber
  L6_2 = L2_2
  L5_2 = L2_2.getUserString
  L7_2 = "VerticalSpace"
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = tonumber
  L7_2 = L2_2
  L6_2 = L2_2.getUserString
  L8_2 = "MaxHeight"
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if not L5_2 then
    L5_2 = 80
  end
  if L3_2 ~= 2 then
    L3_2 = L3_2 + L4_2
  end
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/chest_info/avatar_icons_cell.layout"
  L9_2 = ""
  L10_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L8_2 = A0_2
  L7_2 = A0_2.setup_avatars
  L9_2 = L6_2
  L10_2 = A0_2
  L11_2 = A0_2.soulstone_type
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = 0
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
  L7_2 = L6_2.size
  L7_2 = L7_2.height
  L7_2 = L3_2 + L7_2
  L3_2 = L7_2 + 6
  L3_2 = L3_2 + 2
  L7_2 = A0_2.root
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = A0_2.root
  L9_2 = L9_2.width
  L10_2 = A0_2.root
  L10_2 = L10_2.height
  L11_2 = math
  L11_2 = L11_2.min
  L12_2 = L3_2
  L13_2 = L5_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2 = L10_2 + L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  L7_2 = {}
  L8_2 = L2_2.canvasSize
  L8_2 = L8_2.width
  L9_2 = L3_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L2_2.canvasSize = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.center_root
  L7_2(L8_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.item_popup
  if not L3_2 then
    L3_2 = L5_1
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
    A0_2.item_popup = L3_2
  end
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_baloon_popup = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil
  L6_2 = L8_1.drop_type
  L6_2 = L6_2.legend_soul_stone
  if A1_2 == L6_2 then
    L6_2 = L7_1.get_legend_list
    L7_2 = L2_2
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
  else
    L6_2 = L8_1.drop_type
    L6_2 = L6_2.soul_stone
    if A1_2 == L6_2 then
      L6_2 = L7_1.get_normal_hero_list_filtered_by_arena
      L7_2 = L2_2
      L8_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2 = L6_2
    else
      L6_2 = L8_1.drop_type
      L6_2 = L6_2.unic_soul_stone
      if A1_2 == L6_2 then
        L6_2 = L7_1.get_unic_list
        L7_2 = L2_2
        L6_2 = L6_2(L7_2)
        L5_2 = L6_2
      else
        L6_2 = L8_1.drop_type
        L6_2 = L6_2.legend_titan_soul_stone
        if A1_2 == L6_2 then
          L6_2 = L7_1.get_legend_titans_list
          L7_2 = L2_2
          L6_2 = L6_2(L7_2)
          L5_2 = L6_2
        else
          L6_2 = L8_1.drop_type
          L6_2 = L6_2.titan_soul_stone
          if A1_2 == L6_2 then
            L6_2 = L7_1.get_titans_list_filtered_by_arena
            L7_2 = L2_2
            L8_2 = L4_2
            L6_2 = L6_2(L7_2, L8_2)
            L5_2 = L6_2
          else
            L6_2 = L8_1.drop_type
            L6_2 = L6_2.unic_titan_soul_stone
            if A1_2 == L6_2 then
              L6_2 = L7_1.get_legend_titans_list
              L7_2 = L2_2
              L6_2 = L6_2(L7_2)
              L5_2 = L6_2
            else
              L6_2 = L8_1.drop_type
              L6_2 = L6_2.pet_soul_stone
              if A1_2 == L6_2 then
                L6_2 = L7_1.get_pets_list_filtered_by_arena
                L7_2 = L2_2
                L8_2 = L4_2
                L6_2 = L6_2(L7_2, L8_2)
                L5_2 = L6_2
              end
            end
          end
        end
      end
    end
  end
  return L5_2
end

L9_1.get_list = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L4_2 = "#ffffff"
  L5_2 = L8_1.drop_type
  L5_2 = L5_2.legend_soul_stone
  if A3_2 ~= L5_2 then
    L5_2 = L8_1.drop_type
    L5_2 = L5_2.legend_titan_soul_stone
    if A3_2 ~= L5_2 then
      goto lbl_13
    end
  end
  L5_2 = L3_1.get_legend_hero_color
  L5_2 = L5_2()
  L4_2 = L5_2
  ::lbl_13::
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L4_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["chest_info.label_avatars_legend_hero"]
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_list
  L9_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = next
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      goto lbl_42
    end
  end
  L6_2.visible = false
  goto lbl_124
  ::lbl_42::
  L8_2 = 34
  L9_2 = 40
  L10_2 = 0
  L11_2 = 3
  L12_2 = #L7_2
  L12_2 = 100 / L12_2
  L13_2 = #L7_2
  L14_2 = 1
  L15_2 = -1
  for L16_2 = L13_2, L14_2, L15_2 do
    L17_2 = L10_2 + L8_2
    L18_2 = L6_2.size
    L18_2 = L18_2.width
    if L17_2 > L18_2 then
      L10_2 = 0
      L11_2 = L11_2 + L9_2
      L19_2 = A1_2
      L18_2 = A1_2.findWidget
      L20_2 = "hero_cell"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = MyGUI
      L19_2 = L19_2.IntSize
      L20_2 = 232
      L21_2 = 70 + L11_2
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.size = L19_2
      L19_2 = A1_2
      L18_2 = A1_2.findWidget
      L20_2 = "container"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = MyGUI
      L19_2 = L19_2.IntSize
      L20_2 = 226
      L21_2 = 70 + L11_2
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.size = L19_2
    end
    L18_2 = L4_1.units
    L18_2 = L18_2.by_id
    L19_2 = L7_2[L16_2]
    L18_2 = L18_2[L19_2]
    L19_2 = L18_2.soul_stone_id
    L21_2 = L6_2
    L20_2 = L6_2.createWidget
    L22_2 = "ItemWidget"
    L23_2 = "nx_item_38x33"
    L24_2 = MyGUI
    L24_2 = L24_2.IntCoord
    L25_2 = L10_2
    L26_2 = L11_2
    L27_2 = 41
    L28_2 = 40
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
    L25_2 = MyGUI
    L25_2 = L25_2.Align
    L25_2 = L25_2()
    L26_2 = ""
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L21_2 = L6_1.fill_layout
    L22_2 = L20_2
    L23_2 = {}
    L23_2.id = L19_2
    L21_2(L22_2, L23_2)
    L20_2.inheritsPick = false
    if A2_2 then
      L21_2 = L3_1.get_item_name
      L22_2 = L19_2
      L21_2 = L21_2(L22_2)
      L22_2 = string
      L22_2 = L22_2.format
      L23_2 = "%.1f%%"
      L24_2 = L12_2
      L22_2 = L22_2(L23_2, L24_2)
      L23_2 = L21_2
      L24_2 = "\n"
      L25_2 = L4_2
      L26_2 = L22_2
      L23_2 = L23_2 .. L24_2 .. L25_2 .. L26_2
      L25_2 = L20_2
      L24_2 = L20_2.eventMouseButtonPressed
      
      function L26_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A2_2
        L2_3 = L1_3
        L1_3 = L1_3.show_baloon_popup
        L3_3 = A0_3
        L4_3 = L23_2
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L24_2(L25_2, L26_2)
    end
    L10_2 = L10_2 + L8_2
  end
  ::lbl_124::
end

L9_1.setup_avatars = L10_1
return L9_1
