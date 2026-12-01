local L0_83498, L5_83503 = require, "utils.common"
L0_83498 = L0_83498(L5_83503)
L5_83503 = require
local L5_83503, L2_83500 = L5_83503("model.defs"), "model.defs"
L2_83500 = require
local L2_83500, L3_83501 = L2_83500("client.context"), "client.context"
L3_83501 = require
local L3_83501, L4_83502 = L3_83501("ui.string"), "ui.string"
L4_83502 = L0_83498.class
local L6_83504 = require("client.actions.action_with_btn")
L4_83502 = L4_83502(L6_83504, require("client.actions.action_with_btn"))
L4_83502.main_btn_layout = "ui/main/action_event_sale_icon.layout"
L4_83502.priority = 0.7

function L6_83504(A0_83505)
  local L2_83506 = L4_83502.baseclass._init, A0_83505, "event_sale"
  L2_83506(A0_83505, "event_sale")
  local L3_83507 = A0_83505
end

L4_83502._init = L6_83504

function L6_83504(A0_83508, A1_83509)
  local L2_83510
  L2_83510 = L2_83500.instance
  L2_83510 = L2_83510.model
  L2_83510 = L2_83510.actions
  L2_83510 = L2_83510.get
  L2_83510 = L2_83510(L2_83510, "quantum_converter", L2_83500.instance:server_time())
  local L3_83511 = A1_83509.findWidget, A1_83509, "quantum_converter_item"
  L3_83511 = L3_83511(A1_83509, "quantum_converter_item")
  if L2_83510.active then
    L3_83511.visible = true
    local L4_83512, L5_83513 = application.resources.GetImage, application.resources, "gamedata/art/actions/icon_quantum_converter_hex.nxi"
    local L4_83512, L6_83514 = L4_83512(L5_83513, "gamedata/art/actions/icon_quantum_converter_hex.nxi"), "gamedata/art/actions/icon_quantum_converter_hex.nxi"
    repeat
      L3_83511.image = L4_83512
      do break end -- pseudo-goto
      L3_83511.visible = false
    until true
  end
end

L4_83502.additional_gui_setup = L6_83504

function L6_83504(A0_83515)
  local L1_83516 = A0_83515:get()
  local L2_83517 = L1_83516.active
  if L1_83516.active then
    L2_83517 = require
    L2_83517 = L2_83517("window.actions.event_sale.event_sale")
    local L3_83518 = L2_83517()
    L3_83518:show()
    local L4_83519, L5_83520 = L3_83518.show, L3_83518
  end
end

L4_83502.on_click = L6_83504

function L6_83504(A0_83521)
  local L1_83522, L2_83523 = A0_83521:get(), A0_83521
  L2_83523 = L1_83522.active
  return L2_83523
end

L4_83502.need_show_btn = L6_83504

function L6_83504(A0_83524)
  local L1_83525 = L4_83502.baseclass.get, A0_83524
  local L1_83525, L2_83526 = L1_83525(A0_83524), A0_83524
  L2_83526 = L1_83525.def
  L2_83526 = L2_83526.id
  if L2_83526 then
    L1_83525.override_title = TRSTR["action.event_sale_" .. L2_83526 .. ".title"]
    local L6_83530 = TRSTR, "action.event_sale_" .. L2_83526 .. ".text"
    L6_83530 = L6_83530["action.event_sale_" .. L2_83526 .. ".text"]
    L1_83525.override_text = L6_83530
  end
  L6_83530 = A0_83524.apply_extra
  local L4_83528 = A0_83524, L1_83525
  L6_83530(L4_83528, L1_83525)
  local L5_83529 = L1_83525
  return L1_83525
end

L4_83502.get = L6_83504

function L6_83504(A0_83531, A1_83532)
  if A1_83532 and A1_83532.def.extra_data and A1_83532.def.extra_data ~= "" then
    local L2_83533 = L1_83499.get_action_extra_data, L1_83499, A1_83532.def
    L2_83533 = L2_83533(L1_83499, A1_83532.def)
    if L2_83533 then
      local L3_83534, L4_83535 = L2_83500:get_platform(), L2_83500
      L4_83535 = L0_83498.is_element_in_table
      local L5_83536 = L2_83533.platforms, L3_83534
      local L4_83535, L6_83537 = L4_83535(L5_83536, L3_83534), L3_83534
      if L4_83535 then
        L4_83535 = L2_83533.icon
        L4_83535 = L4_83535 or A1_83532.icon
        A1_83532.icon = L4_83535
        L4_83535 = L2_83533.additional_bg
        A1_83532.additional_bg = L4_83535
      end
    end
  end
end

L4_83502.apply_extra = L6_83504
return L4_83502
