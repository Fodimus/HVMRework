local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.common"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.notifications"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "loader.localization"
L6_1 = L6_1(L7_1)
L7_1 = {}

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = json
  L2_2 = L2_2.decode
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.status
    if L3_2 then
      goto lbl_15
    end
  end
  L3_2 = log
  L3_2 = L3_2.error
  L4_2 = "invalid token"
  L3_2(L4_2)
  do return end
  ::lbl_15::
  L3_2 = L2_2.status
  if L3_2 == "success" then
    L3_2 = L2_2.token
    if L3_2 then
      goto lbl_27
    end
  end
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "status:"
  L5_2 = L2_2.status
  L3_2(L4_2, L5_2)
  do return end
  ::lbl_27::
  L3_2 = L2_2.token
  A0_2._push_token = L3_2
end

L7_1.process_token = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = platform
  L2_2 = L2_2.os
  if L2_2 ~= "ios" then
    L2_2 = platform
    L2_2 = L2_2.os
    if L2_2 ~= "mac" then
      goto lbl_14
    end
  end
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2 = L2_2.notification_requested
  ::lbl_14::
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.process_token
    L4_2 = application
    L4_2 = L4_2.app
    L5_2 = L4_2
    L4_2 = L4_2.CallExtension
    L6_2 = "PNGetToken"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L2_2 = A0_2._push_token
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.set_push_token
    L4_2 = A0_2._push_token
    L2_2(L3_2, L4_2)
  end
end

L7_1.init_push = L8_1

function L8_1(A0_2, ...)
  local L1_2
  L1_2 = A0_2._push_token
  return L1_2
end

L7_1.get_push_token = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "PNGetToken:"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_token
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L0_1.instance
  if not L2_2 then
    return
  end
  L2_2 = A0_2._push_token
  if L2_2 then
    L2_2 = L0_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.set_push_token
    L4_2 = A0_2._push_token
    L2_2(L3_2, L4_2)
  end
end

L7_1.on_PNGetToken_response = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Application
  L1_2 = L1_2[3]
  L1_2 = L1_2.ClearAllNotifications
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "[notification]"
    L3_2 = "clear_all"
    L1_2(L2_2, L3_2)
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.ClearAllNotifications
    L1_2(L2_2)
  end
end

L7_1.clear_all = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[notification]"
  L3_2 = "cancel_all"
  L1_2(L2_2, L3_2)
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.CancelAllNotifications
  L3_2 = 50
  L1_2(L2_2, L3_2)
end

L7_1.cancel_all = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = application
  L1_2 = L1_2.profile
  L1_2 = L1_2.notifications
  if not L1_2 then
    L1_2 = application
    L1_2 = L1_2.profile
    L2_2 = {}
    L1_2.notifications = L2_2
  end
  L1_2 = L0_1.instance
  if L1_2 then
    L1_2 = L0_1.instance
    L1_2 = L1_2.model
    if L1_2 then
      goto lbl_18
    end
  end
  do return end
  ::lbl_18::
  L1_2 = L0_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_name
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L5_1.UTCOffset = L3_2
  L3_2 = L5_1.get_sheduled_events
  L4_2 = L0_1.instance
  L5_2 = L1_2
  L6_2 = application
  L6_2 = L6_2.profile
  L6_2 = L6_2.notifications
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L0_1.instance
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.schedule_notifications
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L0_1.instance
  L4_2 = L4_2.tournament
  L5_2 = L4_2
  L4_2 = L4_2.schedule_notifications
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L0_1.instance
  L4_2 = L4_2.festive_controller
  L5_2 = L4_2
  L4_2 = L4_2.schedule_notifications
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = os
  L4_2 = L4_2.time
  L4_2 = L4_2()
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "[notification]"
  L7_2 = "begin schedule"
  L8_2 = L1_1.format_date_time
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L9_2 = L1_1.format_date_time
  L10_2 = L1_2
  L9_2 = L9_2(L10_2)
  L10_2 = L1_1.format_full_time
  L11_2 = L5_1.UTCOffset
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L5_2 = application
  L5_2 = L5_2.app
  L6_2 = L5_2
  L5_2 = L5_2.BeginSchedule
  L5_2(L6_2)
  L5_2 = 1
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.config
    if not L11_2 then
    else
      L11_2 = L10_2.config
      L11_2 = L11_2.id
      if L11_2 == "game_events" then
        L11_2 = L10_2.action_name
        if L11_2 == "offer_shop_need_hero_pack" then
          L11_2 = L10_2.text_params
          if L11_2 then
            L11_2 = L4_1.format
            L12_2 = {}
            L13_2 = TRSTR
            L14_2 = "action."
            L15_2 = L10_2.action_name
            L16_2 = ".anonce.text"
            L14_2 = L14_2 .. L15_2 .. L16_2
            L13_2 = L13_2[L14_2]
            L14_2 = TRSTR
            L15_2 = "item."
            L16_2 = L10_2.text_params
            L17_2 = ".name"
            L15_2 = L15_2 .. L16_2 .. L17_2
            L14_2 = L14_2[L15_2]
            L12_2.hero_name = L14_2
            L12_2[1] = L13_2
            L11_2 = L11_2(L12_2)
            L10_2.description = L11_2
        end
        else
          L11_2 = L10_2.action_name
          if L11_2 == "collection" then
            L11_2 = L4_1.format
            L12_2 = {}
            L13_2 = TRSTR
            L14_2 = "action."
            L15_2 = L10_2.action_name
            L16_2 = ".anonce.text"
            L14_2 = L14_2 .. L15_2 .. L16_2
            L13_2 = L13_2[L14_2]
            L12_2.name = L2_2
            L12_2[1] = L13_2
            L11_2 = L11_2(L12_2)
            L10_2.description = L11_2
          else
            L11_2 = L10_2.action_name
            if L11_2 == "cyber" then
              L11_2 = L10_2.reskin
              if L11_2 then
                L11_2 = L10_2.action_name
                L12_2 = L10_2.reskin
                L11_2 = L11_2 .. L12_2
                if L11_2 then
                  goto lbl_142
                end
              end
              L11_2 = L10_2.action_name
              ::lbl_142::
              L12_2 = L4_1.format
              L13_2 = {}
              L14_2 = TRSTR
              L15_2 = "action."
              L16_2 = L11_2
              L17_2 = ".anonce.text"
              L15_2 = L15_2 .. L16_2 .. L17_2
              L14_2 = L14_2[L15_2]
              L13_2.name = L2_2
              L13_2[1] = L14_2
              L12_2 = L12_2(L13_2)
              L10_2.description = L12_2
            else
              L11_2 = L10_2.action_name
              if L11_2 == "guild_boss" then
                L11_2 = L4_1.format
                L12_2 = {}
                L13_2 = TRSTR
                L14_2 = "notification."
                L15_2 = L10_2.action_name
                L16_2 = ".descr"
                L14_2 = L14_2 .. L15_2 .. L16_2
                L13_2 = L13_2[L14_2]
                L12_2.name = L2_2
                L12_2[1] = L13_2
                L11_2 = L11_2(L12_2)
                L10_2.description = L11_2
              else
                L11_2 = "action."
                L12_2 = L10_2.action_name
                L13_2 = ".anonce.text"
                L11_2 = L11_2 .. L12_2 .. L13_2
                L12_2 = L6_1
                L13_2 = L12_2
                L12_2 = L12_2.has_key
                L14_2 = L11_2
                L12_2 = L12_2(L13_2, L14_2)
                if L12_2 then
                  L12_2 = TRSTR
                  L12_2 = L12_2[L11_2]
                  L10_2.description = L12_2
                else
                  L10_2.description = nil
                  L12_2 = log
                  L12_2 = L12_2.info
                  L13_2 = "[notification]"
                  L14_2 = "skip schedule"
                  L15_2 = "no localization"
                  L16_2 = L10_2.action_name
                  L12_2(L13_2, L14_2, L15_2, L16_2)
                end
              end
            end
          end
        end
      else
        L11_2 = L10_2.config
        L11_2 = L11_2.id
        if L11_2 == "daily_inbox_rewards" then
          L11_2 = TRSTR
          L12_2 = L10_2.name
          L13_2 = ".reward_mail.text"
          L12_2 = L12_2 .. L13_2
          L11_2 = L11_2[L12_2]
          L10_2.description = L11_2
        else
          L11_2 = L10_2.config
          L11_2 = L11_2.id
          if L11_2 ~= "clanwar" then
            L11_2 = L10_2.config
            L11_2 = L11_2.id
            if L11_2 == "festive_event" then
            else
              L11_2 = "notification."
              L12_2 = L10_2.name
              L13_2 = ".descr"
              L11_2 = L11_2 .. L12_2 .. L13_2
              L12_2 = L6_1
              L13_2 = L12_2
              L12_2 = L12_2.has_key
              L14_2 = L11_2
              L12_2 = L12_2(L13_2, L14_2)
              if L12_2 then
                L12_2 = L4_1.format
                L13_2 = {}
                L14_2 = TRSTR
                L14_2 = L14_2[L11_2]
                L13_2.name = L2_2
                L13_2[1] = L14_2
                L12_2 = L12_2(L13_2)
                L10_2.description = L12_2
              else
                L10_2.description = nil
                L12_2 = log
                L12_2 = L12_2.info
                L13_2 = "[notification]"
                L14_2 = "skip schedule"
                L15_2 = "no localization"
                L16_2 = L10_2.name
                L12_2(L13_2, L14_2, L15_2, L16_2)
              end
            end
          end
        end
      end
    end
    L11_2 = L10_2.time
    L11_2 = L11_2 - L1_2
    L12_2 = L10_2.description
    if L12_2 then
      if 5 <= L11_2 then
        L12_2 = log
        L12_2 = L12_2.info
        L13_2 = "[notification]"
        L14_2 = "schedule"
        L15_2 = L1_1.format_full_time
        L16_2 = L11_2
        L15_2 = L15_2(L16_2)
        L16_2 = " : at "
        L17_2 = L1_1.format_date_time
        L18_2 = L4_2 + L11_2
        L19_2 = L5_1.UTCOffset
        L18_2 = L18_2 + L19_2
        L17_2 = L17_2(L18_2)
        L15_2 = L15_2 .. L16_2 .. L17_2
        L16_2 = L10_2.description
        L17_2 = L5_2
        L18_2 = L10_2.is_night
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
        L12_2 = Application
        L12_2 = L12_2[3]
        L12_2 = L12_2.ScheduleNotification2
        if L12_2 then
          L12_2 = application
          L12_2 = L12_2.app
          L13_2 = L12_2
          L12_2 = L12_2.ScheduleNotification2
          L14_2 = {}
          L14_2.timeout = L11_2
          L15_2 = L10_2.description
          L14_2.text = L15_2
          L14_2.tag = L5_2
          L15_2 = L10_2.name
          L14_2.type = L15_2
          L15_2 = L10_2.is_night
          L14_2.silent = L15_2
          L14_2.custom_bg = false
          L12_2(L13_2, L14_2)
        else
          L12_2 = application
          L12_2 = L12_2.app
          L13_2 = L12_2
          L12_2 = L12_2.ScheduleNotification
          L14_2 = L11_2
          L15_2 = L10_2.description
          L16_2 = L5_2
          L17_2 = L10_2.name
          L18_2 = L10_2.is_night
          L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
        end
        L5_2 = L5_2 + 1
      else
        L12_2 = log
        L12_2 = L12_2.info
        L13_2 = "[notification]"
        L14_2 = "skip schedule to early"
        L15_2 = L1_1.format_full_time
        L16_2 = L11_2
        L15_2 = L15_2(L16_2)
        L16_2 = L10_2.description
        L12_2(L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
end

L7_1.schedule = L8_1
return L7_1
