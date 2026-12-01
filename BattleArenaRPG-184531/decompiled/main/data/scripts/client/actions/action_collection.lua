local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "loader.localization"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = require
L6_1 = "client.actions.action_base"
L5_1, L6_1, L7_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1, L7_1)
L4_1.place_area = "right_actions"
L4_1.main_btn_layout = "ui/main/collection_icon.layout"
L5_1 = L1_1.class
L6_1 = require
L7_1 = "client.actions.action_btn_collection"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)
L4_1.btn = L5_1
L4_1.priority = 3
L4_1.line = 1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "collection"
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.collection.collection_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  else
    L2_2 = require
    L3_2 = "window.collection.top_tab_prev"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  end
end

L4_1.on_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_user_profile_data
  L6_2 = "last_collection_season"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1
  L6_2 = L5_2
  L5_2 = L5_2.get_collection_season
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 or L6_2
  L6_2 = not L4_2 or L5_2 and L4_2 ~= L5_2
  L1_2.need_notification = L6_2
  L6_2 = L1_2.active
  if L6_2 then
    L6_2 = L1_2.current_season
    if L6_2 then
      L6_2 = L0_1.instance
      L6_2 = L6_2.model
      L6_2 = L6_2.collection
      L7_2 = L6_2
      L6_2 = L6_2.has_donate_pass
      L8_2 = L3_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2 or L7_2
      if L6_2 then
        L7_2 = L2_2.model
        L7_2 = L7_2.shop_collection
      end
      L8_2 = L1_2.need_notification
      if not L8_2 then
        L8_2 = L0_1.instance
        L8_2 = L8_2.model
        L8_2 = L8_2.collection
        L9_2 = L8_2
        L8_2 = L8_2.has_any_rewards
        L10_2 = L3_2
        L8_2 = L8_2(L9_2, L10_2)
        L8_2 = L7_2 or L8_2
        if not L8_2 and L7_2 then
          L9_2 = L7_2
          L8_2 = L7_2.need_refresh
          L10_2 = L3_2
          L8_2 = L8_2(L9_2, L10_2)
        end
      end
      L1_2.need_notification = L8_2
    end
  end
  L6_2 = L1_2.current_season
  if not L6_2 then
    L6_2 = L1_2.last_finished_season
  end
  if L6_2 then
    L7_2 = "collection/"
    L8_2 = L6_2.action_icon
    L9_2 = ".nxi"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L1_2.icon = L7_2
    L7_2 = "collection/"
    L8_2 = L6_2.action_icon
    L9_2 = ".nxi"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L1_2.btn_icon = L7_2
    L7_2 = TRSTR
    L8_2 = "action."
    L9_2 = L1_2.name
    L10_2 = ".title"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2 = L7_2[L8_2]
    L1_2.override_title = L7_2
    L7_2 = L1_1.format
    L8_2 = TRSTR
    L9_2 = "action."
    L10_2 = L1_2.name
    L11_2 = ".text"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2 = L8_2[L9_2]
    L7_2 = L7_2(L8_2)
    L1_2.override_text = L7_2
    L7_2 = L6_2.pass_reskin
    if not L7_2 then
      L7_2 = ""
    end
    L8_2 = "action."
    L9_2 = L7_2
    L10_2 = "_"
    L11_2 = L1_2.name
    L12_2 = ".title"
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
    L9_2 = L3_1
    L10_2 = L9_2
    L9_2 = L9_2.has_key
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = TRSTR
      L9_2 = L9_2[L8_2]
      L1_2.override_title = L9_2
    end
  end
  return L1_2
end

L4_1.get = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  return L2_2
end

L4_1.need_show_btn = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.main_btn_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "action_icon_root"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.eventMouseButtonClick
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_click
    L0_3(L1_3)
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L4_1.btn
  L6_2 = A0_2
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.update
  L8_2 = L4_2
  L9_2 = L0_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2, L10_2 = L9_2(L10_2)
  L6_2(L7_2, L8_2, L9_2, L10_2)
  return L5_2
end

L4_1.create_gui_btn = L5_1
return L4_1
