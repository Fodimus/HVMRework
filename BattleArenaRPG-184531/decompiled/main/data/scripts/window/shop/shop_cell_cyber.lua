local L0_286669 = require, "utils.common"
local L0_286669, L1_286670 = L0_286669("utils.common"), "utils.common"
L1_286670 = require
local L1_286670, L2_286671 = L1_286670("window.shop.shop_cell_base"), "window.shop.shop_cell_base"
L2_286671 = require
local L2_286671, L3_286672 = L2_286671("client.context"), "client.context"
L3_286672 = require
local L3_286672, L4_286673 = L3_286672("window.shop.shop_purchase_cyber_modal"), "window.shop.shop_purchase_cyber_modal"
L4_286673 = require
L4_286673 = L4_286673("ui.rewards_fill")
local L5_286674 = L0_286669.class, L1_286670
local L5_286674, L6_286675 = L5_286674(L1_286670), L1_286670
L5_286674._layout = "cyber_cell"

function L6_286675(A0_286676, A1_286677, A2_286678)
  local L5_286680 = L5_286674.baseclass._init, A0_286676, A1_286677, A2_286678
  L5_286680(A0_286676, A1_286677, A2_286678)
  local L6_286681 = A0_286676
  L6_286681 = A2_286678
  L5_286680 = A2_286678.get_def
  L5_286680 = L5_286680(L6_286681)
  A0_286676.def = L5_286680
end

L5_286674._init = L6_286675

function L6_286675(A0_286682)
  do return A0_286682.item:get_id() end
  local L2_286683 = A0_286682.item.get_id
end

L5_286674.get_group_priority = L6_286675

function L6_286675(A0_286684, A1_286685)
  local L2_286686 = L5_286674.baseclass.fill_layout, A0_286684
  local L3_286687 = A0_286684, A1_286685
  L2_286686(L3_286687, A1_286685)
  L2_286686 = A0_286684.layout
  L3_286687 = A0_286684.item
  local L4_286688, L5_286689 = L2_286671.instance:server_time(), L2_286671.instance
  L5_286689 = L2_286671.instance
  L5_286689 = L5_286689.model
  L5_286689 = L5_286689.cyber
  local L6_286690, L7_286691 = L2_286671.instance.model.actions.cyber.get_info, L2_286671.instance.model.actions.cyber, L4_286688
  L6_286690 = L6_286690(L7_286691, L4_286688)
  L6_286690 = L6_286690.current_season
  if L6_286690 then
    L7_286691 = L6_286690.card_reskin
    if L7_286691 then
      goto lbl_28
    end
  end
  L7_286691 = ""
  ::lbl_28::
  local L8_286692 = L5_286689.has_donate_pass, L5_286689, L4_286688
  L8_286692 = L8_286692(L5_286689, L4_286688)
  local L9_286693 = L3_286687:is_out_of_stock()
  L9_286693 = L8_286692 and not L9_286693
  local L10_286694 = L2_286671.instance.model.cyber.get_chip_state, L2_286671.instance.model.cyber, L2_286671.instance
  L10_286694 = L10_286694(L2_286671.instance.model.cyber, L2_286671.instance, A0_286684.item:get_id(), 0)
  local L11_286695 = L2_286686.findWidget, L2_286686, "item_container"
  L11_286695 = L11_286695(L2_286686, "item_container")
  L4_286673.fill_cyber_chip(L11_286695, {
    name = "chip_" .. A0_286684.item:get_id(),
    reskin = L7_286691,
    amount = 1
  }, {
    set_drop = true,
    disabled = not L9_286693
  })
  L11_286695:findWidget("x_value").visible = false
  local L12_286696 = L2_286686.findWidget, L2_286686, "notification"
  L12_286696 = L12_286696(L2_286686, "notification")
  if L9_286693 and L10_286694 then
    L12_286696.visible = true
    L12_286696:changeWidgetSkin("nx_common_" .. L10_286694 .. "_dot")
  else
    L12_286696.visible = false
  end
  L2_286686:findWidget("price").visible = L9_286693
  L2_286686:findWidget("line_strike").visible = L9_286693
  L2_286686:findWidget("problem_label").visible = not L8_286692
  if L9_286693 then
    A0_286684:fill_price(L2_286686, L3_286687)
  end
  L2_286686:findWidget("button").enabled = L9_286693
  local L13_286697 = L2_286686.findWidget, L2_286686, "item_fade"
  L13_286697 = L13_286697(L2_286686, "item_fade")
  L13_286697.visible = not L8_286692
  local L14_286698 = L13_286697.eventMouseButtonClick, L13_286697, function(A0_286703)
    local L2_286704 = A0_286684.fade_click, A0_286684, A1_286685
    L2_286704(A0_286684, A1_286685)
    local L3_286705 = A0_286684
  end
  L14_286698(L13_286697, function(A0_286703)
    local L2_286704 = A0_286684.fade_click, A0_286684, A1_286685
    L2_286704(A0_286684, A1_286685)
    local L3_286705 = A0_286684
  end)
  L14_286698 = ""
  if L7_286691 ~= "" then
    L14_286698 = "_" .. L7_286691
  end
  local L15_286699, L16_286700 = L2_286686.findWidget, L2_286686, "name"
  L15_286699 = L15_286699(L16_286700, "name")
  L16_286700 = TRSTR
  local L17_286701 = "cyber_item", L14_286698
  local L17_286701, L18_286702 = L17_286701 .. L14_286698, L14_286698
  L16_286700 = L16_286700[L17_286701]
  L15_286699.caption = L16_286700
end

L5_286674.fill_layout = L6_286675

function L6_286675(A0_286706, A1_286707)
  local L2_286708, L3_286709
  L2_286708 = L3_286672
  L3_286709 = A0_286706.item
  local L4_286710, L5_286711 = A1_286707:get_model()
  return L2_286708(L3_286709, L4_286710, L5_286711)
end

L5_286674.create_purchase_window = L6_286675

function L6_286675(A0_286712, A1_286713)
  local L2_286714, L3_286715 = A1_286713.show_poppup, A1_286713, A0_286712.layout
  local L4_286716 = A0_286712.layout, TRSTR
  L2_286714(L3_286715, L4_286716, TRSTR["collection.disable_reason"])
  local L5_286717 = TRSTR["collection.disable_reason"]
end

L5_286674.fade_click = L6_286675

function L6_286675(A0_286718, A1_286719)
  local L2_286720, L3_286721 = L2_286671.instance:server_time(), L2_286671.instance
  L3_286721 = L2_286671.instance
  L3_286721 = L3_286721.model
  L3_286721 = L3_286721.cyber
  if L3_286721:has_donate_pass(L2_286720) then
    local L4_286722 = A0_286718.create_purchase_window, A0_286718, A1_286719
    L4_286722 = L4_286722(A0_286718, A1_286719)
    L4_286722:show()
    L4_286722:wait_close()
    local L5_286723, L6_286724 = L4_286722.wait_close, L4_286722
    L5_286723 = L4_286722.purchased
    return L5_286723
  end
end

L5_286674.on_click = L6_286675
return L5_286674
