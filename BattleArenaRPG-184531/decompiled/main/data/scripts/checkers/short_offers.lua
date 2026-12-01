local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = L1_1.class
L8_1 = L0_1
L7_1 = L7_1(L8_1)
L7_1.name = "short_offer"

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.offers = L1_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.instance
  L4_2 = L3_2
  L3_2 = L3_2.is_payments_available
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 then
      L8_2 = L7_2.name
      if L8_2 == "start_short_offer" then
        L8_2 = L7_2.offer_name
        L9_2 = L3_1.short_offers
        L9_2 = L9_2.by_offer_name
        L9_2 = L9_2[L8_2]
        if L9_2 then
          L10_2 = A0_2.offers
          L10_2[L8_2] = true
          A0_2.triggered = true
        end
      end
    end
  end
end

L7_1.process = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.offers
  L2_2[A1_2] = true
  A0_2.triggered = true
end

L7_1.force_start = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.getTopModalWidget
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = L2_1.current_scene
  if L1_2 then
    L1_2 = L2_1.current_scene
    L1_2 = L1_2.name
    if L1_2 == "MainScene" then
      goto lbl_18
    end
  end
  do return end
  ::lbl_18::
  L1_2 = L5_1
  L2_2 = L1_2
  L1_2 = L1_2.is_localized_price_loaded
  L3_2 = L3_1.donate
  L3_2 = L3_2.by_type
  L4_2 = L6_1.donate_type
  L4_2 = L4_2.short_offer
  L3_2 = L3_2[L4_2]
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.offers_shop.short_offer_window"
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = A0_2.offers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 then
      L7_2 = L4_1.instance
      L9_2 = L7_2
      L8_2 = L7_2.server_time
      L8_2 = L8_2(L9_2)
      L9_2 = L7_2.model
      L9_2 = L9_2.short_offers
      L10_2 = L9_2
      L9_2 = L9_2.get
      L11_2 = L5_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L11_2 = L9_2
        L10_2 = L9_2.is_active
        L12_2 = L8_2
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 then
          L10_2 = A0_2.offers
          L10_2[L5_2] = false
          L10_2 = L1_2
          L11_2 = L5_2
          L10_2 = L10_2(L11_2)
          L12_2 = L10_2
          L11_2 = L10_2.show
          L11_2(L12_2)
          L12_2 = L10_2
          L11_2 = L10_2.wait_close
          L11_2(L12_2)
          L11_2 = {}
          A0_2.offers = L11_2
          break
        end
      end
    end
  end
end

L7_1.present = L8_1
return L7_1
