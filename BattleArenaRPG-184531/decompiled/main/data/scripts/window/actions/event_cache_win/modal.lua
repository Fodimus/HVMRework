local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.iap"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "window.actions.event_cache.modal"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.name = "event_cache_win_modal"

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.action_name = "event_cache_win"
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.get_product_info
  L3_2 = A0_2._donate
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.valid
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_12::
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.setup_window
  L3_2 = A0_2
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_price
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L3_1.setup_window = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.is_on_sale
  if L2_2 then
    L2_2 = A1_2.sale_end_at
  end
  A0_2._sale_end_at = L2_2
  L2_2 = 11644473600
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.get_platform
  L3_2 = L3_2(L4_2)
  if L3_2 == "winrt" then
    L3_2 = A0_2._sale_end_at
    if L3_2 then
      L3_2 = A0_2._sale_end_at
      if L2_2 < L3_2 then
        L3_2 = A0_2._sale_end_at
        L3_2 = L3_2 - L2_2
        A0_2._sale_end_at = L3_2
      end
    end
  end
  L3_2 = A0_2._sale_end_at
  if L3_2 then
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2._sale_end_at
    L3_2 = L3_2 < L4_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "buy_bnt"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.changeWidgetSkin
  if L3_2 then
    L7_2 = "nx_sale_gold_button"
    if L7_2 then
      goto lbl_43
    end
  end
  L7_2 = "nx_common_gray_gold_button"
  ::lbl_43::
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "red_line"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2 == true
  L5_2.visible = L6_2
  if L3_2 then
    L6_2 = {}
    L7_2 = 125
    L8_2 = L4_2.top
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.position = L6_2
    L6_2 = {}
    L7_2 = 95
    L8_2 = L4_2.height
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.size = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.findSkinWidget
    L8_2 = "price"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.localized_price
    L6_2.caption = L7_2
    L7_2 = L4_2
    L6_2 = L4_2.findSkinWidget
    L8_2 = "old_price"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.localized_base_price
    L6_2.caption = L7_2
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = L6_2.textSize
    L8_2 = L8_2.width
    L8_2 = L8_2 + 10
    L9_2 = 89
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = {}
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = L4_2.left
    L11_2 = L4_2.width
    L11_2 = L11_2 - L7_2
    L11_2 = L11_2 / 2
    L10_2 = L10_2 + L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = L4_2.top
    L10_2 = L10_2 + 8
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L5_2.position = L8_2
    L8_2 = {}
    L9_2 = L7_2
    L10_2 = L5_2.height
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L5_2.size = L8_2
  else
    A0_2._sale_end_at = nil
    L6_2 = {}
    L7_2 = 135
    L8_2 = L4_2.top
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.position = L6_2
    L6_2 = {}
    L7_2 = 80
    L8_2 = L4_2.height
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.size = L6_2
    L6_2 = A1_2.is_on_sale
    if L6_2 then
      L6_2 = A1_2.localized_base_price
      if L6_2 then
        goto lbl_119
      end
    end
    L6_2 = A1_2.localized_price
    ::lbl_119::
    L4_2.caption = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.update_buy_bnt
  L6_2(L7_2)
end

L3_1.update_price = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._sale_end_at
  if L2_2 then
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._sale_end_at
    if L2_2 >= L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_price
      L4_2 = L1_1
      L5_2 = L4_2
      L4_2 = L4_2.get_product_info
      L6_2 = A0_2._donate
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  end
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.update = L4_1
return L3_1
