local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = require
L5_1 = "client.actions.action_with_btn"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.main_btn_layout = "ui/main/action_artifact_icon.layout"
L3_1.priority = 13

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "artifact"
  L1_2(L2_2, L3_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "artifact_item"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = require
  L4_2 = "ui.item_cell"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.fill_layout
  L5_2 = L2_2
  L6_2 = 100001
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.need_notification
  L4_2 = not L4_2
  L2_2.visible = L4_2
end

L3_1.additional_gui_setup = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "artifact_item"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.need_notification
  L4_2 = not L4_2
  L3_2.visible = L4_2
end

L3_1.additional_gui_update = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.actions.artifact_action_hero_packs"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L4_2 = "artifact"
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L3_1.on_click = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if not L2_2 then
    return L1_2
  end
  L2_2 = true
  L3_2 = ipairs
  L4_2 = L1_2.sale_def
  L4_2 = L4_2.variants
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L0_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.donate
    L9_2 = L7_2.donate_id
    L8_2 = L8_2[L9_2]
    L9_2 = L8_2
    L8_2 = L8_2.get_purchases_from
    L10_2 = L1_2.start_at
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L7_2.donate_count
    if L8_2 < L9_2 then
      L2_2 = false
    end
  end
  L3_2 = L0_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.artifact
  L4_2 = L3_2
  L3_2 = L3_2.is_bulk_reward_available
  L5_2 = L0_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L1_2.need_notification = L3_2
  if L2_2 and not L3_2 then
    L1_2.active = false
    L1_2.start_at = nil
  end
  L4_2 = L2_1
  L5_2 = L4_2
  L4_2 = L4_2.get_action_extra_data
  L6_2 = L1_2.def
  if not L6_2 then
    L6_2 = {}
  end
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = "#ffe21d"
    L6_2 = TRSTR
    L6_2 = L6_2["actions.special_one_time_offer.title"]
    L5_2 = L5_2 .. L6_2
    L1_2.override_title = L5_2
  end
  return L1_2
end

L3_1.get = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  return L2_2
end

L3_1.need_show_btn = L4_1
return L3_1
