local L0_196376 = require, "utils.common"
local L0_196376, L1_196377 = L0_196376("utils.common"), "utils.common"
L1_196377 = require
local L1_196377, L2_196378 = L1_196377("ui.modal_base"), "ui.modal_base"
L2_196378 = require
L2_196378 = L2_196378("window.actions.start_titans.items_list")
local L3_196379 = L0_196376.class, L2_196378
local L3_196379, L4_196380 = L3_196379(L2_196378), L2_196378
L3_196379.parent_visible = true
L3_196379.name = "bingo_titans_items_list"

function L4_196380(A0_196381, A1_196382)
  L3_196379.baseclass._init(A0_196381)
  local L3_196383 = L3_196379.baseclass._init
  A0_196381.action_name = "bingo_titans"
  A0_196381._items = A1_196382
end

L3_196379._init = L4_196380

function L4_196380(A0_196384)
  L1_196377.on_show(A0_196384)
  A0_196384:fill_data()
  local L2_196385 = A0_196384.fill_data
end

L3_196379.on_show = L4_196380

function L4_196380(A0_196386, A1_196387)
  L1_196377.update(A0_196386, A1_196387)
  local L4_196389 = L1_196377.update
  L4_196389 = A0_196386._need_close
  if L4_196389 then
    L4_196389 = A0_196386._lock_update
    if not L4_196389 then
      L4_196389 = A0_196386.close
      L4_196389(A0_196386)
    end
  end
end

L3_196379.update = L4_196380
return L3_196379
