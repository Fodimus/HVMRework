local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.player_cell"
L5_1 = L5_1(L6_1)
L6_1 = L2_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)
L6_1.name = "select_account"
L6_1.parent_visible = true

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/select_account.layout"
  A0_2.data = A1_2
  L2_2 = ipairs
  L3_2 = A0_2.data
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.uid
    L8_2 = L4_1.instance
    L8_2 = L8_2.user_id
    if L7_2 == L8_2 then
      L6_2.selected = true
      L7_2 = L6_2.uid
      A0_2.selected_uid = L7_2
      A0_2.selected_user = L6_2
    end
  end
  L2_2 = A0_2.selected_user
  if L2_2 then
    L2_2 = A0_2.selected_user
    L2_2 = L2_2.fb_id
    if not L2_2 then
      L2_2 = A0_2.selected_user
      L2_2 = L2_2.gc_id
      if not L2_2 then
        L2_2 = A0_2.selected_user
        L2_2 = L2_2.gps_id
        if not L2_2 then
          L2_2 = A0_2.selected_user
          L2_2 = L2_2.vk_id
          if not L2_2 then
            L2_2 = A0_2.selected_user
            L2_2 = L2_2.apple_id
            if not L2_2 then
              A0_2.can_discard = true
              L2_2 = A0_2.selected_user
              L2_2.can_discard = true
            end
          end
        end
      end
    end
  end
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_hint
  L1_2(L2_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.can_discard
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "description"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = TRSTR
    L2_2 = L2_2["social.description_text_lost"]
    L1_2.caption = L2_2
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "description"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = TRSTR
    L2_2 = L2_2["social.description_text"]
    L1_2.caption = L2_2
  end
end

L6_1.update_hint = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.data
  L2_2.data = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.data
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.data
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/alerts/select_account_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L4_3 = A1_3.size
    L3_3.size = L4_3
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L5_3 = A1_3
      L4_3 = A1_3.findWidget
      L6_3 = "hero_name"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = A2_3.name
      L4_3.caption = L5_3
      L5_3 = A1_3
      L4_3 = A1_3.findWidget
      L6_3 = "cell"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = A2_3.selected
      L4_3.selected = L5_3
      L4_3 = L5_1.fill_player_cell
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "user_icon"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A2_3
      L4_3(L5_3, L6_3)
      L5_3 = A1_3
      L4_3 = A1_3.findWidget
      L6_3 = "guild_name"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = L5_1.setup_guild_name
      L6_3 = L4_3
      L7_3 = A2_3.squad_name
      L5_3(L6_3, L7_3)
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "vip_level"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A2_3.vip_level
      if L6_3 then
        L6_3 = A2_3.vip_level
        L6_3 = 0 < L6_3
        L5_3.visible = L6_3
        L6_3 = L1_1.format_vip
        L7_3 = A2_3.vip_level
        L6_3 = L6_3(L7_3)
        L5_3.caption = L6_3
      else
        L5_3.visible = false
      end
      L7_3 = A1_3
      L6_3 = A1_3.updateChilds
      L6_3(L7_3)
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L3_3 = A1_3.selected
    if not L3_3 then
      L3_3 = ipairs
      L4_3 = A0_3.data
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L8_3 = L7_3.selected
        if L8_3 then
          L7_3.selected = false
          L8_3 = L1_2
          L9_3 = L8_3
          L8_3 = L8_3.redrawItemAt
          L10_3 = L6_3 - 1
          L8_3(L9_3, L10_3)
        end
      end
      A1_3.selected = true
      L3_3 = L1_2
      L4_3 = L3_3
      L3_3 = L3_3.redrawItemAt
      L5_3 = A2_3
      L3_3(L4_3, L5_3)
      L3_3 = A0_3.window
      L3_3.selected_user = A1_3
      L3_3 = A0_3.window
      L4_3 = A1_3.uid
      L3_3.selected_uid = L4_3
      L3_3 = A0_3.window
      L4_3 = L3_3
      L3_3 = L3_3.update_hint
      L3_3(L4_3)
    end
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L6_1.fill_list = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L6_1.on_window_close_pressed = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L6_1.on_switch_MouseButtonClick = L7_1
return L6_1
