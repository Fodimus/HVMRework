local L0_286725 = require, "utils.common"
local L0_286725, L1_286726 = L0_286725("utils.common"), "utils.common"
L1_286726 = require
local L1_286726, L2_286727 = L1_286726("window.shop.shop_cell_base"), "window.shop.shop_cell_base"
L2_286727 = require
local L2_286727, L3_286728 = L2_286727("client.context"), "client.context"
L3_286728 = require
local L3_286728, L4_286729 = L3_286728("window.shop.shop_purchase_festive_modal"), "window.shop.shop_purchase_festive_modal"
L4_286729 = require
L4_286729 = L4_286729("ui.rewards_fill")
local L5_286730 = L0_286725.class, L1_286726
local L5_286730, L6_286731 = L5_286730(L1_286726), L1_286726
L5_286730._layout = "festive_cell"

function L6_286731(A0_286732, A1_286733, A2_286734, A3_286735, A4_286736)
  local L7_286738 = L5_286730.baseclass._init, A0_286732, A1_286733, A2_286734
  L7_286738(A0_286732, A1_286733, A2_286734)
  local L8_286739 = A0_286732
  L8_286739 = A2_286734
  L7_286738 = A2_286734.get_def
  L7_286738 = L7_286738(L8_286739)
  A0_286732.def = L7_286738
  A0_286732._shop_tab = A4_286736
  L7_286738 = A0_286732._shop_tab
  L7_286738 = L7_286738._reskin
  A0_286732._reskin = L7_286738
end

L5_286730._init = L6_286731

function L6_286731(A0_286740)
  do return A0_286740.item:get_id() end
  local L2_286741 = A0_286740.item.get_id
end

L5_286730.get_group_priority = L6_286731

function L6_286731(A0_286742, A1_286743)
  local L6_286748 = L5_286730.baseclass.fill_layout
  local L3_286745 = A0_286742, A1_286743
  L6_286748(L3_286745, A1_286743)
  L6_286748 = A0_286742.layout
  L3_286745 = A0_286742.item
  local L4_286746, L5_286747 = L2_286727.instance:server_time(), L2_286727.instance
  L5_286747 = L2_286727.instance
  L5_286747 = L5_286747.model
  L5_286747 = L5_286747.actions
  L5_286747 = L5_286747.festive_event
  local L7_286749, L8_286750 = A0_286742._reskin, L5_286747.get_pass, L5_286747, L4_286746
  L8_286750 = L8_286750(L5_286747, L4_286746)
  local L9_286751 = not not L8_286750, L3_286745:is_out_of_stock()
  local L10_286752 = not not L8_286750 and not L3_286745:is_out_of_stock(), L5_286747.get_element_state, L5_286747, L2_286727.instance
  local L11_286753 = L5_286747:get_element_state(L2_286727.instance, A0_286742.item:get_id(), 0), L6_286748.findWidget, L6_286748, "item_container"
  L6_286748:findWidget("item_container"):findWidget("x_value").visible = false
  local L12_286754 = L6_286748:findWidget("item_container"), L6_286748.findWidget, L6_286748, "notification"
  if L10_286752 and L11_286753 then
    L6_286748:findWidget("notification").visible = true
  else
    L6_286748:findWidget("notification").visible = false
  end
  L6_286748:findWidget("price").visible = L10_286752
  L6_286748:findWidget("line_strike").visible = L10_286752
  L6_286748:findWidget("problem_label").visible = not L9_286751
  if L10_286752 then
  end
  L6_286748:findWidget("button").enabled = L10_286752
  local L13_286755 = L6_286748:findWidget("notification"), L6_286748.findWidget, L6_286748, "item_fade"
  L6_286748:findWidget("item_fade").visible = not L9_286751
  local L14_286756, L15_286757 = L6_286748:findWidget("item_fade"), L6_286748.findWidget, L6_286748, "name"
  L15_286757 = L15_286757(L6_286748, "name")
  local L16_286758 = TRSTR, "festive_element.", L7_286749
  local L17_286759 = "festive_element." .. L7_286749
  L16_286758 = L16_286758[L17_286759]
  L15_286757.caption = L16_286758
end

L5_286730.fill_layout = L6_286731

function L6_286731(A0_286763, A1_286764)
  local L3_286765 = L3_286728
  local L4_286766 = A0_286763.item, A1_286764:get_model(), A0_286763._reskin
  do return L3_286765(L4_286766, A1_286764:get_model(), A0_286763._reskin) end
  local L5_286767 = A1_286764:get_model()
end

L5_286730.create_purchase_window = L6_286731

function L6_286731(A0_286768, A1_286769)
  local L2_286770, L3_286771 = A1_286769.show_poppup, A1_286769, A0_286768.layout
  local L4_286772 = A0_286768.layout, TRSTR
  L2_286770(L3_286771, L4_286772, TRSTR["collection.disable_reason"])
  local L5_286773 = TRSTR["collection.disable_reason"]
end

L5_286730.fade_click = L6_286731

function L6_286731(A0_286774, A1_286775)
  local L2_286776, L3_286777 = L2_286727.instance:server_time(), L2_286727.instance
  L3_286777 = L2_286727.instance
  L3_286777 = L3_286777.model
  L3_286777 = L3_286777.actions
  L3_286777 = L3_286777.festive_event
  local L4_286778, L5_286779 = L3_286777.get_pass, L3_286777, L2_286776
  L4_286778 = L4_286778(L5_286779, L2_286776)
  L5_286779 = not L4_286778
  L5_286779 = not L5_286779
  if L5_286779 then
    local L6_286780 = A0_286774.create_purchase_window, A0_286774, A1_286775
    L6_286780 = L6_286780(A0_286774, A1_286775)
    L6_286780:show()
    L6_286780:wait_close()
    local L7_286781, L8_286782 = L6_286780.wait_close, L6_286780
    L7_286781 = L6_286780.purchased
    return L7_286781
  end
end

L5_286730.on_click = L6_286731
return L5_286730
