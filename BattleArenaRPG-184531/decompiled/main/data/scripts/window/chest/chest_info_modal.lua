local L0_231565 = require, "utils.common"
local L0_231565, L1_231566 = L0_231565("utils.common"), "utils.common"
L1_231566 = require
local L1_231566, L2_231567 = L1_231566("window.chest.chest_info_base_modal"), "window.chest.chest_info_base_modal"
L2_231567 = require
local L2_231567, L3_231568 = L2_231567("client.context"), "client.context"
L3_231568 = require
local L3_231568, L4_231569 = L3_231568("client.utils"), "client.utils"
L4_231569 = require
local L4_231569, L5_231570 = L4_231569("model.constants"), "model.constants"
L5_231570 = require
local L5_231570, L6_231571 = L5_231570("model.defs"), "model.defs"
L6_231571 = require
local L6_231571, L7_231572 = L6_231571("utils.animation"), "utils.animation"
L7_231572 = require
local L7_231572, L8_231573 = L7_231572("ui.message_box"), "ui.message_box"
L8_231573 = require
local L8_231573, L9_231574 = L8_231573("ui.item_cell"), "ui.item_cell"
L9_231574 = require
L9_231574 = L9_231574("ui.string")
local L10_231575 = L0_231565.class, L1_231566
local L10_231575, L11_231576 = L10_231575(L1_231566), L1_231566
L10_231575.name = "chest_info_modal"

function L11_231576(A0_231577, A1_231578, A2_231579)
  A0_231577.def = assert(A1_231578)
  local L3_231580 = L10_231575.baseclass._init, A0_231577
  L3_231580(A0_231577, L5_231570.chest_types.by_type[A1_231578.chest_type_name])
  A0_231577.layout = "ui/chest_info/window.layout"
  L3_231580 = L2_231567.instance
  local L4_231581, L5_231582 = L3_231580:server_time(), L3_231580
  L5_231582 = L3_231580.model
  L5_231582 = L5_231582.dock_chests
  L5_231582 = L5_231582[A1_231578.id]
  if not A2_231579 then
    A0_231577.action = L5_231582:free_available(L4_231581) and "open" or "buy"
  else
    A0_231577.action = "buy"
  end
  if A0_231577.action == "buy" then
    local L9_231586 = L5_231582:get_price(L4_231581, A2_231579)
    A0_231577.price = L9_231586
    L9_231586 = A1_231578.currency
    A0_231577.currency = L9_231586
    A0_231577.time = 0
  end
  L9_231586 = L3_231580.model
  L9_231586 = L9_231586.user
  L9_231586 = L9_231586.pvp_arena
  L9_231586 = L9_231586.get_current_league_level
  local L7_231584 = L9_231586, L4_231581
  local L9_231586, L7_231584, L8_231585 = L9_231586(L7_231584, L4_231581)
  A0_231577.level = L7_231584
  A0_231577.league = L9_231586
end

L10_231575._init = L11_231576

function L11_231576(A0_231587)
  local L1_231588, L2_231589 = A0_231587.root.findWidget, A0_231587.root, "lost_time"
  local L1_231588, L3_231590 = L1_231588(L2_231589, "lost_time"), "lost_time"
  L2_231589 = A0_231587.action
  if L2_231589 == "buy" then
    L2_231589 = L2_231567.instance
    L2_231589 = L2_231589.model
    L2_231589 = L2_231589.user
    L2_231589 = L2_231589.resources
    L3_231590 = L4_231569.currency
    L3_231590 = L3_231590._tostring
    local L3_231590, L4_231591 = L3_231590[A0_231587.currency], A0_231587.currency
    L2_231589 = L2_231589[L3_231590]
    L3_231590 = A0_231587.price
    if L2_231589 < L3_231590 then
      L3_231590 = L3_231568.colors
      L3_231590 = L3_231590.insufficient
      if L3_231590 then
        goto lbl_25
      end
    end
    L3_231590 = ""
    ::lbl_25::
    L4_231591 = L0_231565.format
    local L6_231593 = {L11_231598}, TRSTR["chest_info.purchase_format"], L3_231590
    L6_231593.cost = L3_231590 .. L9_231574.int_to_string(A0_231587.price)
    local L11_231598 = TRSTR["chest_info.purchase_format"], "#ffffff", TRSTR, "icon_", L4_231569.currency._tostring[A0_231587.currency]
    L6_231593.resource = "#ffffff" .. TRSTR["icon_" .. L4_231569.currency._tostring[A0_231587.currency]]
    repeat
      L4_231591 = L4_231591(L6_231593)
      L1_231588.caption = L4_231591
      do break end -- pseudo-goto
      L2_231589 = A0_231587.action
      if L2_231589 == "open" then
        L2_231589 = TRSTR
        L2_231589 = L2_231589["chest_info.available"]
        L1_231588.caption = L2_231589
      end
    until true
  end
end

L10_231575.setup_window = L11_231576

function L11_231576(A0_231599, A1_231600)
  local L2_231601 = L10_231575.baseclass.update, A0_231599
  L2_231601(A0_231599, A1_231600)
  L2_231601 = A0_231599.time
  if not L2_231601 then
    return
  end
  L2_231601 = A0_231599.time
  L2_231601 = L2_231601 + A1_231600
  A0_231599.time = L2_231601
  L2_231601 = A0_231599.time
  if 1 < L2_231601 then
    L2_231601 = A0_231599.time
    L2_231601 = L2_231601 - 1
    A0_231599.time = L2_231601
    L2_231601 = L2_231567.instance
    local L3_231602, L4_231603 = L2_231601:server_time(), L2_231601
    L4_231603 = L2_231601.model
    L4_231603 = L4_231603.dock_chests
    L4_231603 = L4_231603[A0_231599.def.id]
    local L7_231606 = L4_231603:free_available(L3_231602)
    if L7_231606 then
      A0_231599.action = "open"
      A0_231599.time = nil
      L7_231606 = A0_231599.setup_window
      L7_231606(A0_231599)
      local L6_231605 = A0_231599
    end
  end
end

L10_231575.update = L11_231576
return L10_231575
