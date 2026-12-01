local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.item_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "loader.localization"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L7_1 = {}
L7_1.title = "guild.recruitment.mail.1.title"
L7_1.text = "guild.recruitment.mail.1.text"
L7_1.icon = "quests_icons/icon_guild_mail_1.nxi"
L8_1 = {}
L8_1.title = "guild.recruitment.mail.2.title"
L8_1.text = "guild.recruitment.mail.2.text"
L8_1.icon = "quests_icons/icon_guild_mail_2.nxi"
L9_1 = {}
L9_1.title = "guild.recruitment.mail.3.title"
L9_1.text = "guild.recruitment.mail.3.text"
L9_1.icon = "quests_icons/icon_guild_mail_3.nxi"
L6_1[1] = L7_1
L6_1[2] = L8_1
L6_1[3] = L9_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.triggers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.type
    L7_2 = L1_1.quest_trigger_type
    L7_2 = L7_2.payment_active
    if L6_2 == L7_2 then
      L6_2 = L0_1.donate
      L6_2 = L6_2.by_id
      L7_2 = L5_2.value
      L6_2 = L6_2[L7_2]
      return L6_2
    end
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "item_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = L2_1.resource_cell
  L3_2 = L1_2
  L4_2 = {}
  L4_2.resource_name = "gems"
  L2_2(L3_2, L4_2)
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "item_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = L2_1.resource_cell
  L3_2 = L1_2
  L4_2 = {}
  L4_2.resource_name = "energy"
  L2_2(L3_2, L4_2)
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "action_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L3_2 = L1_2
  L2_2 = L1_2.findSkinWidget
  L4_2 = "icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = images
  L3_2 = L3_2.icons
  L3_2 = L3_2.loot
  L3_2 = L3_2.icon_legend_sphere
  L2_2.image = L3_2
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "item_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = "quests_icons/action_vk_tickets.nxi"
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/"
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.image = L3_2
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "item_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = "actions/beginner_booster_icon.nxi"
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/"
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.image = L3_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "action_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/"
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "frame"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.colour = "#ffd700"
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = L5_1.get_subscription_reward_mail
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = L5_1.get_trophy_road_announce_mail
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = L5_1.get_vk_tickets_results_mail
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = L5_1.get_beginner_booster_reminder_mail
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = L5_1.get_guild_recruitment_mail
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  return L1_2
end

L5_1.get = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = false
  L3_2 = false
  L4_2 = false
  L5_2 = ipairs
  L6_2 = L0_1.quests_daily
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A1_2.model
    L10_2 = L10_2.quests_daily
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2.state
    L12_2 = L1_1.quest_state
    L12_2 = L12_2.complete
    if L11_2 == L12_2 then
      L11_2 = L7_1
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L12_2 = A1_2.quests_processor
        L13_2 = L12_2
        L12_2 = L12_2.get_day_start
        L15_2 = A1_2
        L14_2 = A1_2.server_time
        L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2)
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
        L13_2 = L11_2.type
        L14_2 = L1_1.donate_type
        L14_2 = L14_2.subscribe
        if L13_2 == L14_2 and not L2_2 then
          L13_2 = L5_1.create_subscribe_mail
          L14_2 = A0_2
          L15_2 = TRSTR
          L15_2 = L15_2["mail.subsctiption.text"]
          L16_2 = L8_1
          L17_2 = L12_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
          L2_2 = true
        else
          L13_2 = L11_2.type
          L14_2 = L1_1.donate_type
          L14_2 = L14_2.energy_subscribe
          if L13_2 == L14_2 and not L3_2 then
            L13_2 = L5_1.create_subscribe_mail
            L14_2 = A0_2
            L15_2 = TRSTR
            L15_2 = L15_2["mail.energy_subsctiption.text"]
            L16_2 = L9_1
            L17_2 = L12_2
            L13_2(L14_2, L15_2, L16_2, L17_2)
            L3_2 = true
          else
            L13_2 = L11_2.type
            L14_2 = L1_1.donate_type
            L14_2 = L14_2.legend_subscribe
            if L13_2 == L14_2 and not L4_2 then
              L13_2 = L5_1.create_subscribe_mail
              L14_2 = A0_2
              L15_2 = TRSTR
              L15_2 = L15_2["mail.legend_subsctiption.text"]
              L16_2 = L10_1
              L17_2 = L12_2
              L13_2(L14_2, L15_2, L16_2, L17_2)
              L4_2 = true
            end
          end
        end
        if L2_2 and L3_2 and L4_2 then
          return
        end
      end
    end
  end
end

L5_1.get_subscription_reward_mail = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["mail.subsctiption.header"]
  L6_2.header = L7_2
  L6_2.text = A1_2
  L6_2.accept_button = "GO_TO"
  L6_2.accept_action = "view_vip_shop"
  L6_2.created_at = A3_2
  L7_2 = A3_2 + 86400
  L6_2.remove_at = L7_2
  L6_2.build_icon_cb = A2_2
  L4_2(L5_2, L6_2)
end

L5_1.create_subscribe_mail = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.model
  L2_2 = L2_2.trophy_road
  L4_2 = L2_2
  L3_2 = L2_2.need_anounce
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A1_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.pvp_arena
    L4_2 = L3_2
    L3_2 = L3_2.get_current_league
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.calc_new_arena_raiting
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L6_2 = L6_2.pvp_arena
    L6_2 = L6_2.rating
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L2_2
    L5_2 = L2_2.get_time_to_next
    L7_2 = A1_2.exec_time
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      return
    end
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["trophy_road.mail_anonce.title"]
    L6_2.header = L7_2
    L7_2 = L3_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["trophy_road.mail_anonce.text"]
    L8_2.arena = L3_2
    L8_2.rating = L4_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.text = L7_2
    L7_2 = A1_2.exec_time
    L6_2.created_at = L7_2
    L6_2.remove_at = L5_2
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L5_1.get_trophy_road_announce_mail = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.vk_tickets
  L4_2 = L2_2
  L3_2 = L2_2.need_mail
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_tickets
    L5_2 = A1_2.exec_time
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L2_2
    L4_2 = L2_2.get_def
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2.start_at
    L6_2 = L4_2.length
    L5_2 = L5_2 + L6_2
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["vk_tickets.mail_results.title"]
    L6_2.header = L7_2
    L7_2 = L3_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["vk_tickets.mail_results.text"]
    L8_2.tickets = L3_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.text = L7_2
    L6_2.created_at = L5_2
    L7_2 = L0_1.action_settings
    L7_2 = L7_2.vk_tickets_mail_time
    L7_2 = L5_2 + L7_2
    L6_2.remove_at = L7_2
    L7_2 = L11_1
    L6_2.build_icon_cb = L7_2
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L5_1.get_vk_tickets_results_mail = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.beginner_booster
  L4_2 = L2_2
  L3_2 = L2_2.need_reminder
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_active_time
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.get_bonus_start_time
    L4_2 = L4_2(L5_2)
    L5_2 = L3_2 + L4_2
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["beginner_booster.reward_mail.title"]
    L6_2.header = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["beginner_booster.reminder_mail.text"]
    L6_2.text = L7_2
    L7_2 = L5_2 - 86400
    L6_2.created_at = L7_2
    L6_2.remove_at = L5_2
    L7_2 = L12_1
    L6_2.build_icon_cb = L7_2
    L6_2.accept_button = "action.beginner_booster.reminder_mail.bnt_text"
    L6_2.accept_action = "view_beginner_booster"
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L5_1.get_beginner_booster_reminder_mail = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L2_2.guild_recruitment_mail_step
  L5_2 = L2_2.guild_recruitment_mail_sent_at
  L7_2 = A1_2
  L6_2 = A1_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2.guild_left_at
  L7_2 = L5_2 < L7_2
  L8_2 = A1_2.guild
  L9_2 = L8_2
  L8_2 = L8_2.is_joined
  L8_2 = L8_2(L9_2)
  if not L8_2 and not (L3_2 < 10) and not (30 <= L3_2) and not (L4_2 < 1) then
    L8_2 = L6_1
    L8_2 = #L8_2
    if not (L4_2 > L8_2) then
      L8_2 = L5_2 + 28800
      if not (L6_2 >= L8_2 or L7_2) then
        goto lbl_38
      end
    end
  end
  do return end
  ::lbl_38::
  L8_2 = L6_1[L4_2]
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = A0_2
  L11_2 = {}
  L12_2 = "#ffd700"
  L13_2 = TRSTR
  L14_2 = L8_2.title
  L13_2 = L13_2[L14_2]
  L12_2 = L12_2 .. L13_2
  L11_2.header = L12_2
  L12_2 = TRSTR
  L13_2 = L8_2.text
  L12_2 = L12_2[L13_2]
  L11_2.text = L12_2
  L11_2.accept_button = "guild.join_button"
  L11_2.accept_action = "join_recommended_guild"
  L11_2.created_at = L5_2
  L12_2 = L5_2 + 28800
  L11_2.remove_at = L12_2
  L11_2.mail_id = L4_2
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L13_1
    L2_3 = A0_3
    L3_3 = L8_2.icon
    L1_3(L2_3, L3_3)
  end
  
  L11_2.build_icon_cb = L12_2
  L9_2(L10_2, L11_2)
end

L5_1.get_guild_recruitment_mail = L14_1
return L5_1
