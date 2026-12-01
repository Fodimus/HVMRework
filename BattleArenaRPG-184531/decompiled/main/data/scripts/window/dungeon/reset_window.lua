local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "dungeon_reset_window"
L9_1.parent_visible = true
L10_1 = {}
L10_1.can_restart = "can_restart"
L10_1.need_vip = "need_vip"
L10_1.need_gems = "need_gems"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/dungeon/reset_window.layout"
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "descr_lb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["dungeon.reset.text"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_state
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_bnt
  L1_2(L2_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_state
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_bnt
  L1_2(L2_2)
end

L9_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 0
  while true do
    L2_2 = L5_1.vip_levels
    L2_2 = L2_2.by_level
    L2_2 = L2_2[L1_2]
    if not L2_2 then
      break
    end
    L3_2 = L2_2.max_dungeon_restart
    if A0_2 < L3_2 then
      return L1_2
    end
    L1_2 = L1_2 + 1
  end
end

L9_1.get_vip_level = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.dungeon
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.max_dungeon_restart
  L7_2 = L3_2
  L6_2 = L3_2.get_reset_cost
  L8_2 = L4_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  A0_2.price = L6_2
  L8_2 = L1_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.resources
  L8_2 = L8_2.gems
  if L5_2 <= L7_2 then
    L9_2 = L10_1.need_vip
    A0_2.state = L9_2
    L9_2 = L9_1.get_vip_level
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    A0_2.need_level = L9_2
    L9_2 = L6_2 > L8_2
    A0_2.vip_need_gems = L9_2
  elseif L6_2 > L8_2 then
    L9_2 = L10_1.need_gems
    A0_2.state = L9_2
  else
    L9_2 = L10_1.can_restart
    A0_2.state = L9_2
  end
end

L9_1.check_state = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reset_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.price
  if not L2_2 then
    L1_2.enabled = false
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "["
    L4_2 = A0_2.name
    L5_2 = "] not found price"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2(L3_2)
    return
  end
  L2_2 = ""
  L3_2 = A0_2.state
  L4_2 = L10_1.need_vip
  if L3_2 == L4_2 then
    L1_2.stateSelected = false
    L1_2.enabled = true
    L3_2 = A0_2.vip_need_gems
    if L3_2 then
      L3_2 = L3_1.colors
      L3_2 = L3_2.insufficient
      if L3_2 then
        goto lbl_32
        L2_2 = L3_2 or L2_2
      end
    end
    L2_2 = ""
    ::lbl_32::
  else
    L3_2 = A0_2.state
    L4_2 = L10_1.need_gems
    if L3_2 == L4_2 then
      L1_2.stateSelected = true
      L1_2.enabled = true
      L3_2 = L3_1.colors
      L2_2 = L3_2.insufficient
    else
      L3_2 = A0_2.state
      L4_2 = L10_1.can_restart
      if L3_2 == L4_2 then
        L1_2.stateSelected = true
        L1_2.enabled = true
      else
        L3_2 = log
        L3_2 = L3_2.error
        L4_2 = "["
        L5_2 = A0_2.name
        L6_2 = "] not unknown state"
        L4_2 = L4_2 .. L5_2 .. L6_2
        L3_2(L4_2)
        L1_2.enabled = false
      end
    end
  end
  L3_2 = "gems"
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["shop.refresh_for"]
  L7_2 = L2_2
  L8_2 = A0_2.price
  L7_2 = L7_2 .. L8_2
  L5_2.price = L7_2
  L7_2 = "#ffffff"
  L8_2 = TRSTR
  L9_2 = "icon_"
  L10_2 = L3_2
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2 .. L8_2
  L5_2.currency = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L1_2.caption = L4_2
end

L9_1.setup_bnt = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.price
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "["
    L4_2 = A0_2.name
    L5_2 = "] not found price for try restart"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.check_state
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_bnt
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.state
  L3_2 = L10_1.need_gems
  if L2_2 == L3_2 then
    L2_2 = L4_1.need_more_gems
    L3_2 = {}
    L4_2 = A0_2.price
    L3_2.cost = L4_2
    L2_2(L3_2)
    return
  else
    L2_2 = A0_2.state
    L3_2 = L10_1.need_vip
    if L2_2 == L3_2 then
      L2_2 = A0_2.need_level
      if L2_2 then
        L2_2 = L4_1.need_vip_level
        L3_2 = {}
        L4_2 = L0_1.format
        L5_2 = {}
        L6_2 = TRSTR
        L6_2 = L6_2["dungeon.alert.update_need_vip_level_format"]
        L7_2 = A0_2.need_level
        L5_2.level = L7_2
        L5_2[1] = L6_2
        L4_2 = L4_2(L5_2)
        L3_2.text = L4_2
        L2_2(L3_2)
      else
        L2_2 = L6_1.show
        L3_2 = {}
        L4_2 = TRSTR
        L4_2 = L4_2["vip.no_more_attempts"]
        L3_2.text = L4_2
        L2_2(L3_2)
      end
      return
    else
      L2_2 = A0_2.state
      L3_2 = L10_1.can_restart
      if L2_2 == L3_2 then
        L2_2 = L7_1.reset_cooldown
        L3_2 = {}
        L3_2.type = "restart"
        L3_2.category = "dungeon"
        L2_2 = L2_2(L3_2)
        L3_2 = L2_1.instance
        L4_2 = L3_2
        L3_2 = L3_2.execute
        L5_2 = L2_2
        L3_2 = L3_2(L4_2, L5_2)
        if L3_2 then
          L3_2 = application
          L3_2 = L3_2.stat
          L4_2 = L3_2
          L3_2 = L3_2.spent
          L5_2 = {}
          L6_2 = L8_1.currency
          L6_2 = L6_2._tostring
          L7_2 = L2_2.currency
          L6_2 = L6_2[L7_2]
          L5_2.currency = L6_2
          L6_2 = L2_2.spent_currency
          L5_2.amount = L6_2
          L6_2 = {}
          L7_2 = "dungeon_restart"
          L6_2[1] = L7_2
          L5_2.mechanics = L6_2
          L6_2 = L2_1.instance
          L6_2 = L6_2.model
          L6_2 = L6_2.user
          L6_2 = L6_2.resources
          L7_2 = L8_1.currency
          L7_2 = L7_2._tostring
          L8_2 = L2_2.currency
          L7_2 = L7_2[L8_2]
          L6_2 = L6_2[L7_2]
          L5_2.value = L6_2
          L3_2(L4_2, L5_2)
          A0_2.accepted = true
          L4_2 = A0_2
          L3_2 = A0_2.close
          L3_2(L4_2)
        end
      else
        L2_2 = log
        L2_2 = L2_2.error
        L3_2 = "["
        L4_2 = A0_2.name
        L5_2 = "] not unknown state for try restart"
        L3_2 = L3_2 .. L4_2 .. L5_2
        L2_2(L3_2)
        L3_2 = A0_2
        L2_2 = A0_2.check_state
        L2_2(L3_2)
        L3_2 = A0_2
        L2_2 = A0_2.setup_bnt
        L2_2(L3_2)
        return
      end
    end
  end
end

L9_1.on_reset_bnt_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L9_1.on_cancel_bnt_MouseButtonClick = L11_1
return L9_1
