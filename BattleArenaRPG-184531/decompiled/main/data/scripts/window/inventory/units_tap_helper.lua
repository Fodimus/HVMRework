local L0_264649 = require, "utils.common"
local L0_264649, L1_264650 = L0_264649("utils.common"), "utils.common"
L1_264650 = require
local L1_264650, L2_264651 = L1_264650("ui.tap_helper"), "ui.tap_helper"
L2_264651 = require
local L2_264651, L3_264652 = L2_264651("ui.hero_cell"), "ui.hero_cell"
L3_264652 = require
local L3_264652, L4_264653 = L3_264652("ui.pet_cell"), "ui.pet_cell"
L4_264653 = require
local L4_264653, L5_264654 = L4_264653("client.utils"), "client.utils"
L5_264654 = require
L5_264654 = L5_264654("model.constants")
local L6_264655 = L0_264649.class, L1_264650
local L6_264655, L7_264656 = L6_264655(L1_264650), L1_264650

function L7_264656(A0_264657, A1_264658, A2_264659, A3_264660, A4_264661)
  L6_264655.baseclass._init(A0_264657, A2_264659, A3_264660)
  local L8_264664 = L6_264655.baseclass._init
  A0_264657.window = A1_264658
  L8_264664 = A0_264657.set_type
  L8_264664(A0_264657, A4_264661)
  local L7_264663 = A0_264657
end

L6_264655._init = L7_264656

function L7_264656(A0_264665, A1_264666)
  A0_264665.type = A1_264666
end

L6_264655.set_type = L7_264656

function L7_264656(A0_264667, A1_264668)
  local L10_264677 = MyGUI.LayoutManager
  L10_264677 = L10_264677.getInstancePtr
  L10_264677 = L10_264677()
  L10_264677 = L10_264677.loadLayout
  local L3_264670 = L10_264677, "ui/inventory/hero_cell.layout"
  L10_264677 = L10_264677(L3_264670, "ui/inventory/hero_cell.layout", "", A1_264668)
  if not L10_264677 then
    L3_264670 = nil
    return L3_264670
  end
  L3_264670 = L10_264677[1]
  L3_264670.inheritsPick = true
  local L4_264671 = L3_264670.findWidget, L3_264670, "hero_root"
  L4_264671 = L4_264671(L3_264670, "hero_root")
  local L5_264672 = L3_264670.findWidget, L3_264670, "pet_root"
  L5_264672 = L5_264672(L3_264670, "pet_root")
  local L6_264673 = L4_264671.findWidget, L4_264671, "add_level"
  L6_264673 = L6_264673(L4_264671, "add_level")
  L6_264673:eventMouseButtonClick(function()
    local L1_264678 = A0_264667.on_btn_click, A0_264667, A1_264668
    L1_264678(A0_264667, A1_264668)
    local L2_264679 = A0_264667
  end)
  local L7_264674 = L5_264672.findWidget, L5_264672, "add_level"
  L7_264674 = L7_264674(L5_264672, "add_level")
  local L8_264675, L9_264676 = L7_264674.eventMouseButtonClick, L7_264674, function()
    local L1_264680 = A0_264667.on_btn_click, A0_264667, A1_264668
    L1_264680(A0_264667, A1_264668)
    local L2_264681 = A0_264667
  end
  L8_264675(L9_264676, function()
    local L1_264680 = A0_264667.on_btn_click, A0_264667, A1_264668
    L1_264680(A0_264667, A1_264668)
    local L2_264681 = A0_264667
  end)
  return L3_264670
end

L6_264655.create_list_widget = L7_264656

function L7_264656(A0_264682)
  local L1_264683, L2_264684
  L1_264683 = A0_264682.items
  L2_264684 = A0_264682.type
  L1_264683 = L1_264683[L2_264684]
  return L1_264683
end

L6_264655.get_items = L7_264656

function L7_264656(A0_264685)
  local L1_264686, L2_264687 = A0_264685:get_items(), A0_264685
  L2_264687 = #L1_264686
  return L2_264687
end

L6_264655.getItemsCount = L7_264656

function L7_264656(A0_264688, A1_264689)
  local L2_264690, L3_264691 = A0_264688:get_items(), A0_264688
  L3_264691 = A1_264689 + 1
  L3_264691 = L2_264690[L3_264691]
  return L3_264691
end

L6_264655.getItemData = L7_264656

function L7_264656(A0_264692, A1_264693)
  local L2_264694, L5_264697 = A0_264692.create_list_widget, A0_264692, A1_264693
  L2_264694 = L2_264694(L5_264697, A1_264693)
  L5_264697 = A1_264693.eventMouseButtonPressed
  L5_264697(A1_264693, function(A0_264698, A1_264699, A2_264700, A3_264701)
    local L5_264702 = A0_264692.on_mouse_pressed, A0_264692, A1_264693
    L5_264702(A0_264692, A1_264693)
    local L6_264703 = A0_264692
  end)
  L5_264697 = A1_264693.eventMouseButtonReleased
  L5_264697(A1_264693, function(A0_264704, A1_264705, A2_264706, A3_264707)
    local L5_264708 = A0_264692.on_mouse_released, A0_264692, A1_264693
    L5_264708(A0_264692, A1_264693)
    local L6_264709 = A0_264692
  end)
  L5_264697 = A1_264693.eventMouseLostFocus
  local L4_264696 = A1_264693, function()
    local L1_264710 = A0_264692.on_lost_focus, A0_264692, A1_264693
    L1_264710(A0_264692, A1_264693)
    local L2_264711 = A0_264692
  end
  L5_264697(L4_264696, function()
    local L1_264710 = A0_264692.on_lost_focus, A0_264692, A1_264693
    L1_264710(A0_264692, A1_264693)
    local L2_264711 = A0_264692
  end)
  return L2_264694
end

L6_264655.createWidget = L7_264656

function L7_264656(A0_264712)
  L6_264655.baseclass.onBeginScroll(A0_264712)
  A0_264712.window.no_items_popup:hide()
  local L2_264713 = A0_264712.window.no_items_popup.hide
end

L6_264655.onBeginScroll = L7_264656

function L7_264656(A0_264714, A1_264715, A2_264716, A3_264717)
  local L5_264718 = A0_264714.window.use_item, A0_264714.window, A1_264715
  local L6_264719 = A0_264714.window, A1_264715, A2_264716
  local L7_264720 = A1_264715, A2_264716, A3_264717
  L5_264718(L6_264719, L7_264720, A2_264716, A3_264717)
  local L8_264721 = A2_264716
end

L6_264655.use_item = L7_264656

function L7_264656(A0_264722, A1_264723)
  local L2_264724 = A0_264722.get_item_idx, A0_264722, A1_264723
  L2_264724 = L2_264724(A0_264722, A1_264723)
  local L3_264725 = A0_264722.getItemData, A0_264722, L2_264724
  L3_264725 = L3_264725(A0_264722, L2_264724)
  local L4_264726, L5_264727 = A0_264722.window.add_level, A0_264722.window, A1_264723
  local L6_264728 = A1_264723, L3_264725
  local L7_264729 = L3_264725, L2_264724
  L4_264726(L5_264727, L6_264728, L7_264729, L2_264724)
  local L8_264730 = L2_264724
end

L6_264655.on_btn_click = L7_264656

function L7_264656(A0_264731, A1_264732, A2_264733, A3_264734)
  if not A3_264734.update then
    return
  end
  local L4_264735 = A1_264732.findWidget, A1_264732, "hero_root"
  L4_264735 = L4_264735(A1_264732, "hero_root")
  local L5_264736, L6_264737 = A1_264732.findWidget, A1_264732, "pet_root"
  L5_264736 = L5_264736(L6_264737, "pet_root")
  L6_264737 = A2_264733.def
  L6_264737 = L6_264737.unit_type
  L6_264737 = L6_264737 == L5_264654.unit_type.hero and L4_264735 or L5_264736
  if A2_264733.def.unit_type == L5_264654.unit_type.hero then
    L4_264735.visible = true
    L5_264736.visible = false
    L2_264651.fill_layout(L6_264737:findSkinWidget("hero_cell"), A2_264733)
    A1_264732:findSkinWidget("hero_name").caption = L4_264653.get_hero_name(A2_264733.id)
  elseif A2_264733.def.unit_type == L5_264654.unit_type.pet then
    L4_264735.visible = false
    L5_264736.visible = true
    local L10_264741 = L3_264652.fill_layout, L6_264737:findSkinWidget("hero_cell")
    repeat
      L10_264741(L6_264737:findSkinWidget("hero_cell"), A2_264733)
      L10_264741 = A1_264732.findSkinWidget
      L10_264741 = L10_264741(A1_264732, "hero_name")
      L10_264741.caption = L4_264653.get_pet_name(A2_264733.id)
      do break end -- pseudo-goto
      return
    until true
  end
  L10_264741 = A2_264733.update_hero_widget
  L10_264741(A2_264733, L6_264737)
  L10_264741 = L6_264737.findSkinWidget
  L10_264741 = L10_264741(L6_264737, "hero_bg")
  L10_264741.selected = A2_264733.id == A0_264731.window.selected_hero_id
  L10_264741 = L6_264737.findWidget
  local L8_264739 = L6_264737, "add_level"
  local L10_264741, L9_264740 = L10_264741(L8_264739, "add_level"), "add_level"
  L8_264739 = A2_264733.target_level
  L8_264739 = L8_264739 or A2_264733.level
  L9_264740 = A2_264733.max_level
  if L8_264739 >= L9_264740 then
    L10_264741.enabled = false
  else
    L10_264741.enabled = true
  end
end

L6_264655.updateWidget = L7_264656
return L6_264655
