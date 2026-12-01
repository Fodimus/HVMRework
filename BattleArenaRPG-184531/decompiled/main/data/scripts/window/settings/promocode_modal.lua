local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "promocode_modal"
L7_1.parent_visible = true

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/settings/promocode_window.layout"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.promocodes
  L4_2 = A0_2
  L3_2 = A0_2.update_state
  L6_2 = L2_2
  L5_2 = L2_2.is_apply_limit
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = "limit"
    if L5_2 then
      goto lbl_21
    end
  end
  L5_2 = ""
  ::lbl_21::
  L3_2(L4_2, L5_2)
  A0_2._edit_to_button = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "txt_edit"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventKeyLostFocus
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_2.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "btn_enter"
    L2_3 = L2_3(L3_3, L4_3)
    if A1_3 == L2_3 then
      A0_2._edit_to_button = true
    else
      A0_2._edit_to_button = false
    end
  end
  
  L3_2(L4_2, L5_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "txt_edit"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.caption
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "on_txt_edit_EditSelectAccept"
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = MyGUI
  L3_2 = L3_2.InputManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.resetKeyFocusWidget
  L3_2(L4_2)
  L3_2 = L5_1.trim
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = ""
  end
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  if L2_2 and L2_2 ~= "" then
    L3_2 = string
    L3_2 = L3_2.len
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if 3 < L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.apply_code
      L5_2 = string
      L5_2 = L5_2.upper
      L6_2 = L2_2
      L5_2, L6_2 = L5_2(L6_2)
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L7_1.on_txt_edit_EditSelectAccept = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.promocodes
  L5_2 = L3_2
  L4_2 = L3_2.get_code_status
  L6_2 = L2_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 == "ready" then
    L5_2 = A0_2.locked
    if L5_2 then
      return
    end
    A0_2.locked = true
    L5_2 = A0_2.thread
    L6_2 = L5_2
    L5_2 = L5_2.AddThread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = L4_1.promocode_apply
      L1_3 = {}
      L2_3 = A1_2
      L1_3.code = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L3_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.exec_drop_sync_command
      L3_3 = L0_3
      L1_3, L2_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L3_3 = L0_3.rewards
        if L3_3 then
          L3_3 = {}
          L4_3 = "promocode"
          L3_3[1] = L4_3
          L4_3 = L6_1.stat_rewards
          L5_3 = L0_3.rewards
          L6_3 = L3_3
          L4_3(L5_3, L6_3)
          L4_3 = A0_2.root
          L5_3 = L4_3
          L4_3 = L4_3.findWidget
          L6_3 = "btn_enter"
          L4_3 = L4_3(L5_3, L6_3)
          L5_3 = {}
          L6_3 = L4_3.absolutePosition
          L6_3 = L6_3.left
          L7_3 = L4_3.width
          L7_3 = L7_3 / 2
          L6_3 = L6_3 + L7_3
          L7_3 = L4_3.absolutePosition
          L7_3 = L7_3.top
          L8_3 = L4_3.height
          L8_3 = L8_3 / 2
          L7_3 = L7_3 + L8_3
          L5_3[1] = L6_3
          L5_3[2] = L7_3
          L6_3 = require
          L7_3 = "window.settings.promo_chest_opening_modal"
          L6_3 = L6_3(L7_3)
          L7_3 = L6_3
          L8_3 = {}
          L9_3 = {}
          L9_3.type = "video_ad"
          L9_3.league = 1
          L9_3.chest_pos = L5_3
          L9_3.scale = 0.3
          L8_3[1] = L9_3
          L9_3 = {}
          L10_3 = L0_3.rewards
          L9_3[1] = L10_3
          L10_3 = L1_3
          L7_3 = L7_3(L8_3, L9_3, L10_3)
          L9_3 = L7_3
          L8_3 = L7_3.show
          L8_3(L9_3)
          L9_3 = L7_3
          L8_3 = L7_3.wait_close
          L8_3(L9_3)
          L8_3 = A0_2
          L9_3 = L8_3
          L8_3 = L8_3.close
          L8_3(L9_3)
      end
      else
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.update_state
        L5_3 = "not_exist"
        L3_3(L4_3, L5_3)
      end
      A0_2.locked = false
    end
    
    L5_2(L6_2, L7_2)
  else
    L6_2 = A0_2
    L5_2 = A0_2.update_state
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L7_1.apply_code = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "btn_enter"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "txt_hint"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = ""
  L4_2 = "nx_common_green_button"
  if A1_2 == "limit" then
    L5_2 = TRSTR
    L5_2 = L5_2["promocode.limit.hint"]
    L3_2.caption = L5_2
    L4_2 = "nx_common_gray_button"
  elseif A1_2 == "not_exist" then
    L5_2 = TRSTR
    L5_2 = L5_2["promocode.not.exist"]
    L3_2.caption = L5_2
  elseif A1_2 == "used" then
    L5_2 = TRSTR
    L5_2 = L5_2["promocode.already.used"]
    L3_2.caption = L5_2
  end
  L6_2 = L2_2
  L5_2 = L2_2.changeWidgetSkin
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = TRSTR
  L5_2 = L5_2.Apply
  L2_2.caption = L5_2
end

L7_1.update_state = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._edit_to_button
  if L1_2 then
    A0_2._edit_to_button = false
    L2_2 = A0_2
    L1_2 = A0_2.on_txt_edit_EditSelectAccept
    L1_2(L2_2)
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "txt_edit"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = MyGUI
    L2_2 = L2_2.InputManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.setKeyFocusWidget
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L7_1.on_btn_enter_MouseButtonClick = L8_1
return L7_1
