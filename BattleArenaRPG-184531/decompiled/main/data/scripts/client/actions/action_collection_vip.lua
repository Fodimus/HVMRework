local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = require
L7_1 = "client.actions.action_base"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "collection_vip"
  L1_2(L2_2, L3_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L0_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.collection
  L3_2 = L1_2
  L2_2 = L1_2.vip_points_change_avail
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L3_1.collection_change_vip_cards
    L3_2 = {}
    L2_2 = L2_2(L3_2)
    L3_2 = L0_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute_drop
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = require
      L5_2 = "window.collection.card_opening_modal"
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2
      L6_2 = L2_2.rewards
      L7_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.show
      L6_2(L7_2)
    end
  end
end

L5_1.on_click = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = A0_2._name
  L1_2.name = L2_2
  L1_2.icon = "collection/icon_collection_vip_common.nxi"
  L2_2 = {}
  L2_2.window = "actions"
  L3_2 = L0_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.collection
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = L4_2.active
  L1_2.active = L5_2
  L5_2 = L4_2.start_at
  L1_2.start_at = L5_2
  L5_2 = L4_2.end_at
  L1_2.end_at = L5_2
  L5_2 = L4_2.current_season
  if L5_2 then
    L5_2 = "collection/icon_collection_vip_"
    L6_2 = L4_2.current_season
    L6_2 = L6_2.card_reskin
    L7_2 = ".nxi"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L1_2.icon = L5_2
  end
  L5_2 = L1_2.icon
  L2_2.icon = L5_2
  L1_2.def = L2_2
  L5_2 = TRSTR
  L5_2 = L5_2["collection.vip_action.title"]
  L1_2.override_title = L5_2
  L5_2 = TRSTR
  L5_2 = L5_2["collection.vip_action.text"]
  L1_2.override_text = L5_2
  L5_2 = L1_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["collection.vip_action.text"]
  L6_2.count = 1
  L8_2 = L2_1.collection_settings
  L8_2 = L8_2.vip_points_to_card
  L6_2.vip = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L1_2.override_text = L5_2
  return L1_2
end

L5_1.get = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L5_1.need_show_btn = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.collection
  L2_2 = L1_2
  L1_2 = L1_2.vip_points_change_avail
  return L1_2(L2_2)
end

L5_1.need_notification = L6_1
return L5_1
