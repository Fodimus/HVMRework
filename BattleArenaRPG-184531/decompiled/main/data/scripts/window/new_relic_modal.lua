local L0_270424 = require, "model.defs"
local L0_270424, L1_270425 = L0_270424("model.defs"), "model.defs"
L1_270425 = require
local L1_270425, L2_270426 = L1_270425("utils.common"), "utils.common"
L2_270426 = require
local L2_270426, L3_270427 = L2_270426("ui.utils"), "ui.utils"
L3_270427 = require
local L3_270427, L4_270428 = L3_270427("client.utils"), "client.utils"
L4_270428 = require
local L4_270428, L5_270429 = L4_270428("ui.modal_base"), "ui.modal_base"
L5_270429 = require
L5_270429 = L5_270429("ui.relic_cell")
local L6_270430 = L1_270425.class, L4_270428
local L6_270430, L7_270431 = L6_270430(L4_270428), L4_270428
L6_270430.name = "new_relic"
L6_270430.parent_visible = false

function L7_270431(A0_270432, A1_270433, A2_270434, A3_270435)
  L6_270430.baseclass._init(A0_270432)
  local L5_270436 = L6_270430.baseclass._init
  A0_270432.relic_id = A1_270433
  A0_270432.relic_tag = A2_270434
  A0_270432._action = A3_270435
  A0_270432.layout = "ui/actions/event_sale/new_relic.layout"
end

L6_270430._init = L7_270431

function L7_270431(A0_270437)
  L6_270430.baseclass.on_show(A0_270437)
  local L3_270440 = A0_270437.root:findWidget("header")
  L3_270440.caption = TRSTR["relic_rnd.new_relic"]
  L3_270440 = A0_270437.setup_relic
  L3_270440(A0_270437)
  local L2_270439 = A0_270437
end

L6_270430.on_show = L7_270431

function L7_270431(A0_270441)
  local L1_270442 = A0_270441.root.findWidget, A0_270441.root, "relic_container"
  L1_270442 = L1_270442(A0_270441.root, "relic_container")
  L1_270442:destroyAllChilds()
  local L2_270443 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/relic/item_big_reward.layout"
  L2_270443 = L2_270443(MyGUI.LayoutManager.getInstancePtr(), "ui/relic/item_big_reward.layout", "", L1_270442)
  L2_270443 = L2_270443[1]
  L5_270429.fill_layout(L2_270443, {
    id = A0_270441.relic_id,
    tag = A0_270441.relic_tag
  })
  A0_270441.root:findWidget("title").caption = L3_270427.get_relic_name(A0_270441.relic_id)
  A0_270441.root:findWidget("descr").caption = L3_270427.get_relic_descr(A0_270441.relic_id) .. [[


]] .. "#0fe7ff" .. L3_270427.get_relic_effect_descr(A0_270441.relic_id)
  local L3_270444 = A0_270441.root.findWidget, A0_270441.root, "green_btn"
  L3_270444 = L3_270444(A0_270441.root, "green_btn")
  local L4_270445 = A0_270441.root.findWidget, A0_270441.root, "status"
  L4_270445 = L4_270445(A0_270441.root, "status")
  if A0_270441.status_text then
    L4_270445.visible = true
    L4_270445.caption = A0_270441.status_text
    local L8_270449 = MyGUI.IntPoint, L4_270445.position.left, L3_270444.position.top + L3_270444.size.height
    L8_270449 = L8_270449(L4_270445.position.left, L3_270444.position.top + L3_270444.size.height + 2)
    L4_270445.position = L8_270449
    repeat
      do break end -- pseudo-goto
      L4_270445.visible = false
    until true
  end
  L8_270449 = L2_270426.setup_button_click
  local L6_270447 = L3_270444, function()
    A0_270441:close()
    local L1_270450 = A0_270441.close
  end
  L8_270449(L6_270447, function()
    A0_270441:close()
    local L1_270450 = A0_270441.close
  end)
end

L6_270430.setup_relic = L7_270431

function L7_270431(A0_270451)
  A0_270451:close()
end

L6_270430.on_close_MouseButtonClick = L7_270431
return L6_270430
