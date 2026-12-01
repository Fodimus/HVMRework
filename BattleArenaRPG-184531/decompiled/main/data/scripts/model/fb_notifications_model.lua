local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.notifications"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = 86400
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L5_1.prepare_notifications
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L5_1.scedule_events
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = L2_1.fb_notification_settings
  L6_2 = L6_2.time_interval
  L7_2 = L5_1.is_day_time
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L0_1.tostring
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L4_2(L5_2, L6_2, L7_2)
  return L3_2
end

L5_1.schedule_notifications = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.secs_from_day_start
  L2_2 = L5_1.UTCOffset
  L2_2 = A0_2 + L2_2
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.fb_notification_settings
  L2_2 = L2_2.night_end
  L2_2 = L1_2 > L2_2
  return L2_2
end

L5_1.is_day_time = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_team_level
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.fb_notification_settings
  L4_2 = L4_2.min_level
  if not L4_2 then
    L4_2 = 0
  end
  if L3_2 < L4_2 then
    L3_2 = {}
    return L3_2
  end
  L3_2 = {}
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = {}
  end
  L5_2 = ipairs
  L6_2 = L5_1.notification_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L10_2 = L4_2[L10_2]
    L11_2 = type
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 == "nil" then
      L11_2 = {}
      L11_2.active = true
      L10_2 = L11_2
    else
      L11_2 = L10_2.priority
      if L11_2 ~= 0 then
        L11_2 = L10_2.priority
        L9_2.priority = L11_2
      end
    end
    L11_2 = L10_2.active
    L9_2.is_chosen = L11_2
    if L10_2 then
      L11_2 = L10_2.active
      if L11_2 then
        L12_2 = L9_2
        L11_2 = L9_2.schedule
        L13_2 = A0_2
        L14_2 = A1_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L11_2 then
          L12_2 = L10_2.active_events
          if L12_2 == nil then
            L12_2 = L0_1.extend_list
            L13_2 = L3_2
            L14_2 = L11_2
            L12_2(L13_2, L14_2)
          else
            L12_2 = ipairs
            L13_2 = L11_2
            L12_2, L13_2, L14_2 = L12_2(L13_2)
            for L15_2, L16_2 in L12_2, L13_2, L14_2 do
              L17_2 = L16_2.action_name
              if not L17_2 then
                L17_2 = L16_2.name
              end
              L18_2 = L10_2.active_events
              L18_2 = L18_2.by_id
              L18_2 = L18_2[L17_2]
              if L18_2 ~= nil then
                L18_2 = L10_2.active_events
                L18_2 = L18_2.by_id
                L18_2 = L18_2[L17_2]
                L18_2 = L18_2.active
                if L18_2 then
                  L18_2 = table
                  L18_2 = L18_2.insert
                  L19_2 = L3_2
                  L20_2 = L16_2
                  L18_2(L19_2, L20_2)
                end
              end
            end
          end
        end
      end
    end
  end
  return L3_2
end

L5_1.collect_notifications = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.collect_notifications
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = L2_1.fb_notifications
  L5_2 = L5_2.by_notification_id
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L5_1.schedule_notifications
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

L5_1.get_sheduled_events = L6_1
return L5_1
