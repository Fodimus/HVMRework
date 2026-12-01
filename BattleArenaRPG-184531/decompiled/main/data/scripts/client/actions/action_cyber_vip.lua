local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = L1_1.class
L5_1 = require
L6_1 = "client.actions.action_base"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "cyber_vip"
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L0_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.cyber
  L3_2 = L1_2
  L2_2 = L1_2.vip_points_change_avail
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L3_1.cyber_change_vip_chips
    L3_2 = {}
    L2_2 = L2_2(L3_2)
    L3_2 = L0_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute_drop
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = require
      L5_2 = "window.cyber.chip_opening_modal"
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

L4_1.on_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = A0_2._name
  L1_2.name = L2_2
  L1_2.icon = "cyber/icon_cyber_vip.nxi"
  L2_2 = {}
  L2_2.window = "actions"
  L3_2 = L0_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.cyber
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L4_2.active
  L1_2.active = L5_2
  L5_2 = L4_2.start_at
  L1_2.start_at = L5_2
  L5_2 = L4_2.end_at
  L1_2.end_at = L5_2
  L5_2 = L4_2.current_season
  if L5_2 then
    L5_2 = L4_2.current_season
    L5_2 = L5_2.card_reskin
    if L5_2 then
      L5_2 = "cyber/icon_cyber_vip_"
      L6_2 = L4_2.current_season
      L6_2 = L6_2.card_reskin
      L7_2 = ".nxi"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L1_2.icon = L5_2
    end
  end
  L5_2 = L1_2.icon
  L2_2.icon = L5_2
  L1_2.def = L2_2
  L5_2 = L4_2.current_season
  if not L5_2 then
    L5_2 = L4_2.last_finished_season
  end
  if L5_2 then
    L6_2 = L5_2.reskin
    if L6_2 then
      L6_2 = "_"
      L7_2 = L5_2.reskin
      L6_2 = L6_2 .. L7_2
      if L6_2 then
        goto lbl_52
      end
    end
    L6_2 = ""
    ::lbl_52::
    L7_2 = TRSTR
    L8_2 = "cyber.vip_action.title"
    L9_2 = L6_2
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L1_2.override_title = L7_2
    L7_2 = L1_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "cyber.vip_action.text"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L8_2.count = 1
    L10_2 = L2_1.cyber_settings
    L10_2 = L10_2.vip_points_to_chip
    L8_2.vip = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L1_2.override_text = L7_2
  else
    L6_2 = TRSTR
    L6_2 = L6_2["cyber.vip_action.title"]
    L1_2.override_title = L6_2
    L6_2 = L1_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["cyber.vip_action.text"]
    L7_2.count = 1
    L9_2 = L2_1.cyber_settings
    L9_2 = L9_2.vip_points_to_chip
    L7_2.vip = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L1_2.override_text = L6_2
  end
  return L1_2
end

L4_1.get = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.need_show_btn = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.cyber
  L2_2 = L1_2
  L1_2 = L1_2.vip_points_change_avail
  return L1_2(L2_2)
end

L4_1.need_notification = L5_1
return L4_1
