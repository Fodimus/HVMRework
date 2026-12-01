local L0_83467, L2_83469 = require, "utils.common"
L0_83467 = L0_83467(L2_83469)
L2_83469 = L0_83467.class
local L3_83470 = require("client.actions.action_with_btn")
L2_83469 = L2_83469(L3_83470, require("client.actions.action_with_btn"))
L2_83469.main_btn_layout = "ui/main/action_icon.layout"
L2_83469.priority = 8

function L3_83470(A0_83471, A1_83472)
  local L2_83473 = L1_83468.baseclass._init, A0_83471
  local L3_83474 = A0_83471, nil
  L2_83473(L3_83474, A1_83472 or "event_cache")
  local L4_83475 = A1_83472 or "event_cache"
end

L2_83469._init = L3_83470

function L3_83470(A0_83476)
  local L3_83479 = L1_83468.baseclass.get
  local L3_83479, L2_83478 = L3_83479(A0_83476), A0_83476
  L2_83478 = A0_83476.postfix
  if not L2_83478 then
    L2_83478 = L3_83479.def
    L2_83478 = L2_83478.postfix
  end
  local L4_83480 = TRSTR, "event_cache.title_", L2_83478
  local L5_83481 = "event_cache.title_" .. L2_83478
  L4_83480 = L4_83480[L5_83481]
  L3_83479.override_title = L4_83480
  L4_83480 = TRSTR
  L4_83480 = L4_83480["event_cache.descr"]
  L3_83479.override_text = L4_83480
  return L3_83479
end

L2_83469.get = L3_83470

function L3_83470(A0_83482)
  local L1_83483 = A0_83482:get()
  if L1_83483.active then
    local L5_83487 = require, "window.actions." .. A0_83482._name .. ".modal"
    L5_83487 = L5_83487("window.actions." .. A0_83482._name .. ".modal")
    L5_83487 = L5_83487()
    L5_83487:show()
    local L3_83485, L4_83486 = L5_83487.show, L5_83487
  end
end

L2_83469.on_click = L3_83470

function L3_83470(A0_83488)
  local L1_83489, L2_83490 = A0_83488:get(), A0_83488
  L2_83490 = L1_83489.active
  return L2_83490
end

L2_83469.need_show_btn = L3_83470
return L2_83469
