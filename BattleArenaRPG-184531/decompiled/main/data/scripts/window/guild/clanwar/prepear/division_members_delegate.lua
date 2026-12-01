local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.player_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  A0_2.window = A1_2
  L5_2 = A0_2.window
  L5_2 = L5_2._can_edit
  A0_2._can_edit = L5_2
  L5_2 = A0_2.window
  L5_2 = L5_2._can_transfer
  A0_2._can_transfer = L5_2
  L5_2 = assert
  L6_2 = A2_2
  L7_2 = "need division"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.division = L5_2
  A0_2.container = A3_2
  if A4_2 == 1 then
    L5_2 = "ui/guild/clanwar/division_memeber_item_1.layout"
    if L5_2 then
      goto lbl_20
    end
  end
  L5_2 = "ui/guild/clanwar/division_memeber_item_2.layout"
  ::lbl_20::
  A0_2.cell_layout = L5_2
  L5_2 = A0_2._can_transfer
  if not L5_2 then
    A0_2.cell_layout = "ui/guild/clanwar/division_memeber_item_0.layout"
  end
  L6_2 = A0_2
  L5_2 = A0_2.fill_members
  L5_2(L6_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.division
  L1_2 = L1_2.users
  A0_2.members = L1_2
end

L5_1.fill_members = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.members
  L1_2 = #L1_2
  return L1_2
end

L5_1.getItemsCount = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.members
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L5_1.getItemData = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.cell_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "move"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.eventMouseButtonPressed
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_move_click
      L3_3 = A0_3
      L4_3 = A1_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  return L3_2
end

L5_1.createWidget = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "bg"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L2_1.setup_top_element_bg
    L6_2 = L4_2
    L7_2 = A2_2.uid
    L8_2 = L1_1.instance
    L8_2 = L8_2.user_id
    L7_2 = L7_2 == L8_2
    L5_2(L6_2, L7_2)
    L5_2 = L3_1.fill_player_cell
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "user_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
    L5_2 = L2_1.set_shrinked_name
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "user_name"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A2_2.name
    L5_2(L6_2, L7_2)
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "status_lb"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "war_leader"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "move"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A2_2.role
    L9_2 = L4_1.guild_member_role
    L9_2 = L9_2.commander
    if L8_2 == L9_2 then
      L6_2.visible = true
      L8_2 = A0_2._can_transfer
      if L8_2 then
        L7_2.visible = false
      end
    else
      L6_2.visible = false
      L8_2 = A0_2._can_transfer
      if L8_2 then
        L8_2 = A2_2.is_defender
        L8_2 = not L8_2
        L7_2.visible = L8_2
      end
    end
    L8_2 = nil
    L9_2 = ""
    L10_2 = A2_2.is_ready
    if not L10_2 then
      L10_2 = TRSTR
      L8_2 = L10_2["clanwar.wnd.divisions_not_ready"]
      L9_2 = "#969696"
    else
      L10_2 = A2_2.is_defender
      if not L10_2 then
        L10_2 = TRSTR
        L8_2 = L10_2["clanwar.wnd.divisions_no_defender"]
        L9_2 = "#ff4c4c"
      end
    end
    if L8_2 then
      L10_2 = A2_2.role
      L11_2 = L4_1.guild_member_role
      L11_2 = L11_2.commander
      if L10_2 == L11_2 then
        L10_2 = TRSTR
        L10_2 = L10_2["clanwar.wnd.divisions_war_leader"]
        L11_2 = "\n"
        L12_2 = L9_2
        L13_2 = L8_2
        L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
        L6_2.caption = L10_2
      else
        L10_2 = L9_2
        L11_2 = L8_2
        L10_2 = L10_2 .. L11_2
        L5_2.caption = L10_2
        L5_2.visible = true
      end
    end
  end
end

L5_1.updateWidget = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.getIndexByWidget
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.getItemData
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.on_delegate_click
  L7_2 = A1_2
  L8_2 = L4_2
  L9_2 = A0_2.division
  L9_2 = L9_2.def
  L9_2 = L9_2.id
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if L5_2 then
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.transfer_item
    L7_2 = L4_2
    L8_2 = A0_2.division
    L8_2 = L8_2.def
    L8_2 = L8_2.id
    L5_2(L6_2, L7_2, L8_2)
  end
end

L5_1.on_move_click = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2._can_edit
  if L3_2 then
    L3_2 = A0_2.container
    L4_2 = L3_2
    L3_2 = L3_2.getWidgetByIndex
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.window
    L5_2 = L4_2
    L4_2 = L4_2.on_delegate_click
    L6_2 = L3_2
    L7_2 = A1_2
    L8_2 = A0_2.division
    L8_2 = L8_2.def
    L8_2 = L8_2.id
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L5_1.onItemClick = L6_1
return L5_1
