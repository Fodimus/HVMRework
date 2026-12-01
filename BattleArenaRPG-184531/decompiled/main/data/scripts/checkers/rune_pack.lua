local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_manager"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = L1_1.class
L8_1 = L0_1
L7_1 = L7_1(L8_1)
L7_1.name = "rune_pack"

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.last_show = nil
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.rune_pack
  L5_2 = A1_2
  L4_2 = A1_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if not L6_2 then
    return
  end
  L6_2 = A0_2.last_show
  if L6_2 then
    L6_2 = A0_2.last_show
    L7_2 = L5_2.def
    L7_2 = L7_2.id
    if L6_2 == L7_2 then
      return
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.get_user_profile_data
  L8_2 = "rune_pack_view"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = 0
  end
  L8_2 = L3_2
  L7_2 = L3_2.have_free_pack
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = L5_2.def
    L7_2 = L7_2.id
    if not (L6_2 < L7_2) then
      goto lbl_58
    end
  end
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "[checkers] rune_pack triggered"
  L7_2(L8_2)
  L7_2 = L5_2.def
  L7_2 = L7_2.id
  A0_2.last_show = L7_2
  A0_2.triggered = true
  goto lbl_59
  ::lbl_58::
  A0_2.triggered = false
  ::lbl_59::
end

L7_1.process = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L1_2 = L3_1.current_scene
  if L1_2 then
    L1_2 = L3_1.current_scene
    L1_2 = L1_2.name
    if L1_2 == "MainScene" then
      goto lbl_18
    end
  end
  do return end
  ::lbl_18::
  L1_2 = L6_1
  L2_2 = L1_2
  L1_2 = L1_2.is_localized_price_loaded
  L3_2 = L5_1.donate
  L3_2 = L3_2.by_type
  L4_2 = L4_1.donate_type
  L4_2 = L4_2.rune_pack
  L3_2 = L3_2[L4_2]
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.rune_pack
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[checkers] rune_pack is not active at time ="
    L7_2 = os
    L7_2 = L7_2.time
    L7_2 = L7_2()
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "[checkers] rune_pack present"
  L5_2(L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.have_free_pack
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = require
    L6_2 = "window.actions.rune_pack.rune_pack_free"
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
  else
    L5_2 = require
    L6_2 = "window.actions.rune_pack.rune_pack_wnd"
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
  end
end

L7_1.present = L8_1
return L7_1
