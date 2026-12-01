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
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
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
L7_1.name = "offers_shop"
L7_1.pack_name = "offer_shop_rustore_pack"

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  if L3_2 < 100 then
    return
  end
  L3_2 = A1_2.instance
  L4_2 = L3_2
  L3_2 = L3_2.is_payments_available
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.available
  L4_2 = L3_2
  L3_2 = L3_2.has_any_offer_pack
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  if A2_2 then
    L4_2 = ipairs
    L5_2 = A2_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.name
      if L9_2 == "show_ad_reward" then
        L10_2 = A1_2
        L9_2 = A1_2.server_time
        L9_2 = L9_2(L10_2)
        L10_2 = A1_2.instance
        L11_2 = L10_2
        L10_2 = L10_2.get_user_profile_data
        L12_2 = "ads_skip_recomended"
        L10_2 = L10_2(L11_2, L12_2)
        if not L10_2 then
          L10_2 = 0
        end
        L11_2 = L10_2 + 604800
        if L9_2 > L11_2 then
          A0_2.ads_triggered = true
          A0_2.triggered = true
          return
        end
      end
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_user_profile_data
  L7_2 = "actions_preview"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = {}
  end
  L7_2 = A1_2
  L6_2 = A1_2.get_platform
  L6_2 = L6_2(L7_2)
  if L6_2 == "rustore" then
    L7_2 = A1_2.model
    L7_2 = L7_2.actions
    L8_2 = L7_2
    L7_2 = L7_2.get
    L9_2 = "offer_shop_rustore_pack"
    L10_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L8_2 = L7_2.active
      if L8_2 then
        L8_2 = A0_2.pack_name
        L8_2 = L5_2[L8_2]
        if not L8_2 then
          L8_2 = 0
        end
        if L8_2 ~= 0 then
          L9_2 = L8_2 + 21600
          if not (L4_2 > L9_2) then
            goto lbl_93
          end
        end
        A0_2.pack_triggered = true
        A0_2.triggered = true
        L9_2 = log
        L9_2 = L9_2.debug
        L10_2 = "[offers_shop]"
        L11_2 = "checker pack schedule modal"
        L9_2(L10_2, L11_2)
        return
      end
    end
  end
  ::lbl_93::
  L7_2 = A0_2.name
  L7_2 = L5_2[L7_2]
  if L7_2 then
    return
  end
  L7_2 = log
  L7_2 = L7_2.debug
  L8_2 = "[offers_shop]"
  L9_2 = "checker schedule modal"
  L7_2(L8_2, L9_2)
  A0_2.triggered = true
end

L7_1.process = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L3_2 = L4_1.donate
  L3_2 = L3_2.by_type
  L4_2 = L6_1.donate_type
  L4_2 = L4_2.offer_shop
  L3_2 = L3_2[L4_2]
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L1_2 = L5_1
  L2_2 = L1_2
  L1_2 = L1_2.is_localized_price_loaded
  L3_2 = L4_1.donate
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
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[offers_shop]"
  L3_2 = "checker show modal"
  L1_2(L2_2, L3_2)
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_user_profile_data
  L5_2 = "actions_preview"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = A0_2.name
  L3_2[L4_2] = L2_2
  L4_2 = A0_2.pack_triggered
  if L4_2 then
    L4_2 = A0_2.pack_name
    L3_2[L4_2] = L2_2
  end
  L5_2 = L1_2
  L4_2 = L1_2.set_user_profile_data
  L6_2 = "actions_preview"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = require
  L5_2 = "window.offers_shop.offers_shop_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.ads_triggered
  if L5_2 then
    L5_2 = L4_2
    L6_2 = "cards_pack"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L5_2 = L5_2.show
    L5_2(L6_2)
    A0_2.ads_triggered = false
    L6_2 = L1_2
    L5_2 = L1_2.set_user_profile_data
    L7_2 = "ads_skip_recomended"
    L8_2 = L2_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = A0_2.pack_triggered
    if L5_2 then
      L5_2 = L4_2
      L6_2 = "packs_collection"
      L7_2 = A0_2.pack_name
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L5_2
      L5_2 = L5_2.show
      L5_2(L6_2)
      A0_2.pack_triggered = false
    else
      L5_2 = L4_2
      L5_2 = L5_2()
      L6_2 = L5_2
      L5_2 = L5_2.show
      L5_2(L6_2)
    end
  end
end

L7_1.present = L8_1
return L7_1
