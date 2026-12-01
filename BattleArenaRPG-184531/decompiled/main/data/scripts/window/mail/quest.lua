local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.mail.letter"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.quests.quests_tab"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.quest
  L1_2 = L1_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.complete
  if L1_2 == L2_2 then
    L1_2 = A0_2.quest
    L2_2 = L1_2
    L1_2 = L1_2.get_rewards
    L3_2 = L5_1.instance
    L4_2 = L5_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2, L5_2 = L4_2(L5_2)
    return L1_2(L2_2, L3_2, L4_2, L5_2)
  end
end

L7_1.get_rewards = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.quest
  L1_2 = L1_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.complete
  if L1_2 == L2_2 then
    L1_2 = 0
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = 1
  ::lbl_11::
  return L1_2
end

L7_1.sort_priority = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  L3_2 = L6_1.day_start_time
  L4_2 = L1_2 + L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 + 86400
  L4_2 = L4_2 - L2_2
  L5_2 = A0_2.quest
  L5_2 = L5_2.state
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.complete
  if L5_2 == L6_2 then
    L5_2 = ipairs
    L6_2 = A0_2.quest
    L6_2 = L6_2.def
    L6_2 = L6_2.triggers
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.type
      L11_2 = L2_1.quest_trigger_type
      L11_2 = L11_2.daily_time_before
      if L10_2 == L11_2 then
        L10_2 = L9_2.value
        L10_2 = L3_2 + L10_2
        L10_2 = L10_2 - L2_2
        if L1_2 < L10_2 then
          return L10_2
        end
      else
        L10_2 = L9_2.type
        L11_2 = L2_1.quest_trigger_type
        L11_2 = L11_2.payment_active
        if L10_2 == L11_2 then
          L10_2 = L5_1.instance
          L10_2 = L10_2.model
          L10_2 = L10_2.donate
          L11_2 = L9_2.value
          L10_2 = L10_2[L11_2]
          L11_2 = L10_2.last_purchased_at
          L12_2 = L10_2.def
          L12_2 = L12_2.length
          L12_2 = L12_2 * 24
          L12_2 = L12_2 * 60
          L12_2 = L12_2 * 60
          L11_2 = L11_2 + L12_2
          if L4_2 > L11_2 then
            L4_2 = L11_2
          end
        else
          L10_2 = L9_2.type
          L11_2 = L2_1.quest_trigger_type
          L11_2 = L11_2.quantum_converter_available
          if L10_2 == L11_2 then
            L10_2 = L5_1.instance
            L10_2 = L10_2.model
            L10_2 = L10_2.actions
            L10_2 = L10_2.quantum_converter
            L11_2 = L10_2
            L10_2 = L10_2.get_info
            L12_2 = L1_2
            L10_2 = L10_2(L11_2, L12_2)
            L11_2 = L10_2.end_at
            if not L11_2 then
              L11_2 = L1_2
            end
            if L4_2 > L11_2 then
              L4_2 = L11_2
            end
          end
        end
      end
    end
  else
    L5_2 = ipairs
    L6_2 = A0_2.quest
    L6_2 = L6_2.def
    L6_2 = L6_2.triggers
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.type
      L11_2 = L2_1.quest_trigger_type
      L11_2 = L11_2.daily_time_after
      if L10_2 == L11_2 then
        L10_2 = L9_2.value
        L10_2 = L3_2 + L10_2
        L10_2 = L10_2 - L2_2
        if L1_2 < L10_2 then
          return L10_2
        end
      end
    end
  end
  return L4_2
end

L7_1.get_remove_at = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  L3_2 = L6_1.day_start_time
  L4_2 = L1_2 + L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.quest
  L4_2 = L4_2.def
  L5_2 = A0_2.quest
  L5_2 = L5_2.state
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.complete
  if L5_2 == L6_2 then
    L5_2 = ipairs
    L6_2 = L4_2.triggers
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.type
      L11_2 = L2_1.quest_trigger_type
      L11_2 = L11_2.daily_time_after
      if L10_2 == L11_2 then
        L10_2 = L9_2.value
        L10_2 = L3_2 + L10_2
        L10_2 = L10_2 - L2_2
        if L1_2 > L10_2 then
          return L10_2
        end
      end
    end
    L5_2 = A0_2.quest
    L5_2 = L5_2.last_complete_at
    return L5_2
  end
  L5_2 = L4_2.show_time
  if L5_2 then
    L5_2 = L4_2.show_time
    L5_2 = L5_2.start
    if L5_2 then
      L5_2 = L4_2.show_time
      L5_2 = L5_2.start
      L5_2 = L3_2 + L5_2
      L5_2 = L5_2 - L2_2
      if L1_2 > L5_2 then
        return L5_2
      end
    end
  end
  return L3_2
end

L7_1.get_created_at = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = "take"
  return L1_2
end

L7_1.get_button = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.quest
  L1_2 = L1_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.complete
  L1_2 = L1_2 == L2_2
  return L1_2
end

L7_1.get_show_button = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "letter_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = L4_1.update_daily_quest_icon
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "daily_event_image"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.quest
  L3_2 = L3_2.def
  L3_2 = L3_2.icon
  L1_2(L2_2, L3_2)
end

L7_1.build_icon = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.tab
  L2_2 = L1_2
  L1_2 = L1_2.on_get_quest_click
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L7_1.on_btn_click = L8_1
return L7_1
