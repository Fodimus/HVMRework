local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.message_box"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_area_unlock
  L4_2 = "guild"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L5_2 = L1_1.show
    L6_2 = {}
    L6_2.caption = ""
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["stageselect.available_on_level"]
    L8_2.level = L4_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.text = L7_2
    L5_2(L6_2)
    L5_2 = nil
    return L5_2
  end
  L5_2 = A1_2.options
  L6_2 = tonumber
  L7_2 = A1_2.text_params
  L7_2 = L7_2.squad_id
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = require
    L8_2 = "window.guild.guild_info"
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L7_2 = L7_2.show
    L7_2(L8_2)
  end
  L7_2 = "remove_mail"
  return L7_2
end

L10_1.view_squad = L11_1

function L11_1()
  local L0_2, L1_2, L2_2
  L0_2 = require
  L1_2 = "window.vip.vip_shop_modal"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
  L1_2 = "remove_mail"
  return L1_2
end

L10_1.view_vip_shop = L11_1

function L11_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = require
  L1_2 = "window.vip.vip_shop_modal"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show_with_scroll
  L3_2 = "weekly_hero_element_cell"
  L1_2(L2_2, L3_2)
  L1_2 = "remove_mail"
  return L1_2
end

L10_1.view_vip_shop_weekly_hero = L11_1

function L11_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = require
  L1_2 = "window.vip.vip_shop_modal"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show_with_scroll
  L3_2 = "month_hero_element_cell"
  L1_2(L2_2, L3_2)
  L1_2 = "remove_mail"
  return L1_2
end

L10_1.view_vip_shop_month_hero = L11_1

function L11_1()
  local L0_2, L1_2, L2_2
  L0_2 = require
  L1_2 = "window.actions.beginner_booster"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
  L1_2 = "remove_mail"
  return L1_2
end

L10_1.view_beginner_booster = L11_1

function L11_1()
  local L0_2, L1_2
  L0_2 = require
  L1_2 = "window.settings.settings_controller"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2.show_setting_modal
  L1_2()
  L1_2 = "remove_mail"
  return L1_2
end

L10_1.view_settings = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.text_params
  L2_2 = L2_2.link
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.OpenURL
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L10_1.open_url = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = require
  L3_2 = "window.chest.expedition_chest_opening_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.open_guild_expedition_chest
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.mail_id = L5_2
  L5_2 = A1_2.text_params
  L5_2 = L5_2.expedition_level
  L4_2.level_id = L5_2
  L5_2 = A1_2.text_params
  L5_2 = L5_2.opp_id
  L4_2.opp_id = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L6_2 = ipairs
    L7_2 = L3_2.rewards
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.type
      L12_2 = L6_1.reward_type
      L12_2 = L12_2.exp
      if L11_2 ~= L12_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L5_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
    L6_2 = L2_2.send_stat
    L7_2 = L3_2
    L8_2 = "guild_expedition_chest"
    L6_2(L7_2, L8_2)
    L6_2 = A0_2.window
    L7_2 = L6_2
    L6_2 = L6_2.start_thread
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L3_2.chest
      L1_3 = {}
      L2_3 = ipairs
      L3_3 = L5_2
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = {}
        L8_3 = L6_3
        L7_3[1] = L8_3
        L1_3[L5_3] = L7_3
      end
      L2_3 = A1_2.chest_obj
      L3_3 = L2_3
      L2_3 = L2_3.get_absolute_position
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = {}
      L5_3 = L0_3.type
      L4_3.type = L5_3
      L5_3 = L0_3.level
      L4_3.league = L5_3
      L4_3.chest_pos = L2_3
      L4_3.scale = 0.3
      L5_3 = L1_3
      L6_3 = L4_2
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L4_3 = A1_2.chest_obj
      L5_3 = L4_3
      L4_3 = L4_3.destroy
      L4_3(L5_3)
      L5_3 = L3_3
      L4_3 = L3_3.show
      L4_3(L5_3)
      L5_3 = L3_3
      L4_3 = L3_3.wait_close
      L4_3(L5_3)
    end
    
    L6_2(L7_2, L8_2)
    L6_2 = L4_1.drop_rewards
    L7_2 = A1_2.layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "rewards_label"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  end
end

L10_1.open_guild_expedition_chest = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = require
  L3_2 = "window.campaign.chest_opening_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.open_island_mine_chest
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.mail_id = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "execute cmd failed"
    L5_2(L6_2)
    return
  end
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L3_2.chest
    L1_3 = {}
    L2_3 = ipairs
    L3_3 = L3_2.chest_drop
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = {}
      L8_3 = L6_3
      L7_3[1] = L8_3
      L1_3[L5_3] = L7_3
    end
    L2_3 = A1_2.chest_obj
    L3_3 = L2_3
    L2_3 = L2_3.get_absolute_position
    L2_3 = L2_3(L3_3)
    L3_3 = L2_2
    L4_3 = {}
    L5_3 = L0_3.type
    L4_3.type = L5_3
    L5_3 = L0_3.level
    L4_3.league = L5_3
    L4_3.chest_pos = L2_3
    L4_3.scale = 0.3
    L5_3 = L1_3
    L6_3 = L4_2
    L3_3 = L3_3(L4_3, L5_3, L6_3)
    L4_3 = A1_2.chest_obj
    L5_3 = L4_3
    L4_3 = L4_3.destroy
    L4_3(L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.show
    L4_3(L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.wait_close
    L4_3(L5_3)
  end
  
  L5_2(L6_2, L7_2)
end

L10_1.open_island_mine_chest = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = require
  L3_2 = "window.chest.chest_opening_bonus_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.accept_bonus
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.mail_id = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = "button_click"
  L4_2.k1 = "get_mail_bonus"
  L6_2 = A1_2.text_params
  L6_2 = L6_2.bonus_id
  L4_2.k2 = L6_2
  L4_2[1] = L5_2
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.send_event
  L7_2 = "window"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "execute cmd failed"
    L6_2(L7_2)
    return
  end
  L6_2 = A0_2.window
  L7_2 = L6_2
  L6_2 = L6_2.start_thread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L3_2.chest
    if L0_3 then
      L0_3 = L3_2.chest
      L1_3 = {}
      L2_3 = L3_2.chest_rewards
      L2_3 = L2_3[1]
      L1_3[1] = L2_3
      L2_3 = L3_2.chest
      L2_3 = L2_3.count
      if not L2_3 then
        L2_3 = 1
      end
      L3_3 = A1_2.chest_obj
      L4_3 = L3_3
      L3_3 = L3_3.get_absolute_position
      L3_3 = L3_3(L4_3)
      L4_3 = L3_1.stat_rewards
      L5_3 = L1_3
      L6_3 = "mail_bonus"
      L4_3(L5_3, L6_3)
      L4_3 = L5_2
      L5_3 = L4_3
      L4_3 = L4_3.extract
      L6_3 = L1_3[1]
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = L2_2
      L6_3 = {}
      L7_3 = L0_3.type
      L6_3.type = L7_3
      L7_3 = L0_3.level
      L6_3.league = L7_3
      L6_3.chest_pos = L3_3
      L6_3.scale = 0.3
      L7_3 = L1_3
      L8_3 = L4_3
      L5_3 = L5_3(L6_3, L7_3, L8_3)
      L6_3 = A1_2.chest_obj
      L7_3 = L6_3
      L6_3 = L6_3.destroy
      L6_3(L7_3)
      L7_3 = L5_3
      L6_3 = L5_3.show
      L6_3(L7_3)
      L7_3 = L5_3
      L6_3 = L5_3.wait_close
      L6_3(L7_3)
      L6_3 = 2
      L7_3 = L2_3
      L8_3 = 1
      for L9_3 = L6_3, L7_3, L8_3 do
        L10_3 = {}
        L11_3 = L3_2.chest_rewards
        L11_3 = L11_3[L9_3]
        L10_3[1] = L11_3
        L1_3 = L10_3
        L10_3 = L5_2
        L11_3 = L10_3
        L10_3 = L10_3.extract
        L12_3 = L1_3[1]
        L10_3 = L10_3(L11_3, L12_3)
        L4_3 = L10_3
        L10_3 = L3_1.stat_rewards
        L11_3 = L1_3
        L12_3 = "mail_bonus"
        L10_3(L11_3, L12_3)
        L10_3 = L2_2
        L11_3 = {}
        L12_3 = L0_3.type
        L11_3.type = L12_3
        L12_3 = L0_3.level
        L11_3.league = L12_3
        L11_3.scale = 0.3
        L12_3 = L1_3
        L13_3 = L4_3
        L10_3 = L10_3(L11_3, L12_3, L13_3)
        L12_3 = L10_3
        L11_3 = L10_3.show
        L11_3(L12_3)
        L12_3 = L10_3
        L11_3 = L10_3.wait_close
        L11_3(L12_3)
      end
    end
    L0_3 = L3_2.force_checker
    if L0_3 then
      L0_3 = L2_1.instance
      L1_3 = L0_3
      L0_3 = L0_3.force_checker
      L2_3 = L3_2.force_checker
      L0_3(L1_3, L2_3)
    end
    L0_3 = L3_2.rewards
    if L0_3 then
      L0_3 = L3_1.stat_rewards
      L1_3 = L3_2.rewards
      L2_3 = "mail_bonus"
      L0_3(L1_3, L2_3)
    end
    L0_3 = A1_2.layout
    if L0_3 then
      L0_3 = L4_1.drop_rewards
      L1_3 = A1_2.layout
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "rewards_label"
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = L5_2
      L0_3(L1_3, L2_3)
    else
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.free
      L0_3(L1_3)
    end
    L0_3 = L0_1.remove
    L1_3 = A0_2.elements
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_elements
    L0_3(L1_3)
  end
  
  L6_2(L7_2, L8_2)
end

L10_1.accept_bonus = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "window.newbie_offer.subscriptions_window"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L4_2 = "remove_mail"
  return L4_2
end

L10_1.view_newbie_subscription_window = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "window.newbie_offer.newbie_offer_alternate_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L4_2 = "remove_mail"
  return L4_2
end

L10_1.view_newbie_alternate_subscription_window = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = A1_2.id
  L2_2.mail_id = L3_2
  L3_2 = A1_2.text_params
  L3_2 = L3_2.league_id
  L2_2.league_id = L3_2
  L3_2 = A1_2.text_params
  L3_2 = L3_2.place
  L2_2.place = L3_2
  L3_2 = A1_2.text_params
  L3_2 = L3_2.challenge_id
  L2_2.challenge_id = L3_2
  L3_2 = A1_2.text_params
  L3_2 = L3_2.member_place
  if L3_2 then
    L3_2 = A1_2.text_params
    L3_2 = L3_2.member_place
    L2_2.member_place = L3_2
  end
  L3_2 = L5_1.open_challenge_chest
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L3_2.rewards
    if L5_2 then
      L5_2 = A1_2.text_params
      L5_2 = L5_2.challenge_id
      L6_2 = L7_1.challenges
      L6_2 = L6_2.by_id
      L6_2 = L6_2[L5_2]
      L7_2 = "challenge"
      if L6_2 then
        L8_2 = L6_2.type
        L9_2 = L6_1.challenge_type
        L9_2 = L9_2.guild
        if L8_2 == L9_2 then
          L7_2 = "guild_challenge"
        end
      end
      L8_2 = {}
      L8_2.mechanics = L7_2
      L9_2 = L5_2 or L9_2
      if L5_2 then
        L9_2 = L7_1.challenges
        L9_2 = L9_2.by_id
        L9_2 = L9_2[L5_2]
        L9_2 = L9_2.season_id
      end
      L8_2.k1 = L9_2
      L9_2 = A1_2.text_params
      L9_2 = L9_2.challenge_id
      L8_2.k2 = L9_2
      L9_2 = A1_2.text_params
      L9_2 = L9_2.league_id
      L8_2.k3 = L9_2
      L9_2 = L3_1.stat_rewards
      L10_2 = L3_2.rewards
      L11_2 = L8_2
      L12_2 = {}
      L12_2.mechanics = L7_2
      L9_2(L10_2, L11_2, L12_2)
    end
    L5_2 = A1_2.layout
    if L5_2 then
      L5_2 = L4_1.drop_rewards
      L6_2 = A1_2.layout
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "rewards_label"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    else
      L6_2 = L4_2
      L5_2 = L4_2.free
      L5_2(L6_2)
    end
    L5_2 = L3_2.force_checker
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.start_thread
      
      function L7_2()
        local L0_3, L1_3, L2_3
        L0_3 = L2_1.instance
        L1_3 = L0_3
        L0_3 = L0_3.force_checker
        L2_3 = L3_2.force_checker
        L0_3(L1_3, L2_3)
      end
      
      L5_2(L6_2, L7_2)
    else
      L5_2 = L0_1.remove
      L6_2 = A0_2.elements
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.fill_elements
      L5_2(L6_2)
    end
  end
end

L10_1.get_challenge_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = require
  L3_2 = "window.offers_shop.multy_chest_opening_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.get_mail_chest
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.mail_id = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "execute cmd failed"
    L5_2(L6_2)
    return
  end
  L5_2 = {}
  L6_2 = A1_2.text_params
  L6_2 = L6_2.mechanics
  if not L6_2 then
    L6_2 = "mail_attach"
  end
  L5_2[1] = L6_2
  L6_2 = 1
  L7_2 = 4
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "k"
    L11_2 = L9_2
    L10_2 = L10_2 .. L11_2
    L11_2 = A1_2.text_params
    L12_2 = "mechanics_k"
    L13_2 = L9_2
    L12_2 = L12_2 .. L13_2
    L11_2 = L11_2[L12_2]
    L5_2[L10_2] = L11_2
  end
  L6_2 = L3_2.rewards
  if L6_2 then
    L6_2 = L3_1.stat_rewards
    L7_2 = L3_2.rewards
    L8_2 = L5_2
    L9_2 = {}
    L10_2 = A1_2.text_params
    L10_2 = L10_2.mechanics
    L9_2.mechanics = L10_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = L3_2.chests_rewards
  if L6_2 then
    L6_2 = L3_1.stat_rewards
    L7_2 = L3_2.chests_rewards
    L8_2 = A1_2.text_params
    L8_2 = L8_2.mechanics
    if not L8_2 then
      L8_2 = "mail_attach"
    end
    L6_2(L7_2, L8_2)
  end
  L6_2 = L3_2.drop_rune_rnd
  if L6_2 then
    L6_2 = require
    L7_2 = "window.rune.random_rune_modal"
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2
    L8_2 = L3_2.drop_rune_rnd
    L9_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.show
    L8_2(L9_2)
  end
  L6_2 = L3_2.drop_relic_rnd
  if L6_2 then
    L6_2 = ipairs
    L7_2 = L3_2.drop_relic_rnd
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = require
      L12_2 = "window.new_relic_modal"
      L11_2 = L11_2(L12_2)
      L12_2 = L10_2.id
      L13_2 = L10_2.tag
      L14_2 = "none"
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L11_2
      L12_2 = L11_2.show
      L12_2(L13_2)
    end
  end
  L6_2 = L3_2.chests
  if L6_2 then
    L6_2 = A0_2.window
    L7_2 = L6_2
    L6_2 = L6_2.start_thread
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      L0_3 = A1_2.chest_obj
      if L0_3 then
        L0_3 = A1_2.chest_obj
        L1_3 = L0_3
        L0_3 = L0_3.get_absolute_position
        L0_3 = L0_3(L1_3)
        if L0_3 then
          goto lbl_10
        end
      end
      L0_3 = A1_2.chest_drop_pos
      ::lbl_10::
      L1_3 = {}
      L2_3 = {}
      L3_3 = ipairs
      L4_3 = L3_2.chests
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L8_3 = L7_3.rewards
        L9_3 = {}
        L9_3.scale = 0.3
        L9_3.chest_pos = L0_3
        L10_3 = L7_3.type
        L9_3.type = L10_3
        L10_3 = L7_3.level
        L9_3.league = L10_3
        L10_3 = table
        L10_3 = L10_3.insert
        L11_3 = L1_3
        L12_3 = L9_3
        L10_3(L11_3, L12_3)
        L10_3 = table
        L10_3 = L10_3.insert
        L11_3 = L2_3
        L12_3 = L8_3
        L10_3(L11_3, L12_3)
      end
      L3_3 = L2_2
      L4_3 = L1_3
      L5_3 = L2_3
      L6_3 = L4_2
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L5_3 = L3_3
      L4_3 = L3_3.show
      L4_3(L5_3)
      L5_3 = L3_3
      L4_3 = L3_3.wait_close
      L4_3(L5_3)
    end
    
    L6_2(L7_2, L8_2)
  end
  L6_2 = A1_2.layout
  if L6_2 then
    L6_2 = L4_1.drop_rewards
    L7_2 = A1_2.layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "rewards_label"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  else
    L7_2 = L4_2
    L6_2 = L4_2.free
    L6_2(L7_2)
  end
end

L10_1.get_mail_chest = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.text_params
  L2_2 = L2_2.subscribe_id
  L3_2 = L7_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = require
    L1_3 = "window.vip.vip_shop_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L2_1.instance
    L2_3 = L1_3.ds
    L2_3 = L2_3.donate
    L3_3 = L2_2
    L2_3 = L2_3[L3_3]
    L3_3 = L2_3
    L2_3 = L2_3.state
    L5_3 = L1_3
    L4_3 = L1_3.server_time
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L4_3(L5_3)
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    L3_3 = L4_1.create_fake_widget
    L4_3 = A1_2.layout
    L5_3 = L4_3
    L4_3 = L4_3.findWidget
    L6_3 = "subscribe_icon"
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L4_3(L5_3, L6_3)
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    L4_3 = L0_3.purchas_item_select
    L5_3 = L3_2
    L6_3 = A0_2.window
    L7_3 = L3_3
    L8_3 = true
    L9_3 = {}
    L10_3 = A1_2.id
    L9_3.mail_id = L10_3
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
    if L4_3 then
      L4_3 = L1_1.show
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["subscribe.force.success_title"]
      L5_3.caption = L6_3
      L6_3 = L0_1.format
      L7_3 = {}
      L8_3 = TRSTR
      L8_3 = L8_3["subscribe.force.success_text"]
      L9_3 = TRSTR
      L10_3 = "purchase."
      L11_3 = L2_2
      L12_3 = ".name"
      L10_3 = L10_3 .. L11_3 .. L12_3
      L9_3 = L9_3[L10_3]
      L7_3.card_name = L9_3
      L7_3[1] = L8_3
      L6_3 = L6_3(L7_3)
      L5_3.text = L6_3
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.fill_data
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.fill_elements
      L4_3(L5_3)
    end
  end
  
  L4_2(L5_2, L6_2)
end

L10_1.subscribe_force = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L7_1.bonus_cards
  L2_2 = L2_2.by_id
  L3_2 = A1_2.text_params
  L3_2 = L3_2.card_id
  L2_2 = L2_2[L3_2]
  L3_2 = L7_1.donate
  L3_2 = L3_2.by_id
  L4_2 = L2_2.donate_id
  L3_2 = L3_2[L4_2]
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = require
    L1_3 = "window.vip.vip_shop_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3.purchas_item_select
    L2_3 = L3_2
    L3_3 = A0_2.window
    L4_3 = nil
    L5_3 = true
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    if L1_3 then
      L1_3 = require
      L2_3 = "window.offers_shop.offers_shop_modal"
      L1_3 = L1_3(L2_3)
      L2_3 = "cards_pack"
      L1_3 = L1_3(L2_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.fill_data
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.fill_elements
      L2_3(L3_3)
    end
  end
  
  L4_2(L5_2, L6_2)
end

L10_1.buy_bonus_card = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = require
  L3_2 = "window.collection.collection_chest_opening_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.get_mail_reward
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.mail_id = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "execute cmd failed"
    L5_2(L6_2)
    return
  end
  L5_2 = L3_2.rewards
  if L5_2 then
    L5_2 = L3_1.stat_rewards
    L6_2 = L3_2.rewards
    L7_2 = A1_2.text_params
    L7_2 = L7_2.mechanics
    if not L7_2 then
      L7_2 = "mail_attach"
    end
    L8_2 = {}
    L9_2 = A1_2.text_params
    L9_2 = L9_2.mechanics
    L8_2.mechanics = L9_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.start_thread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L2_2
      L1_3 = {}
      L2_3 = {}
      L2_3.type = "legend"
      L2_3.scale = 0.3
      L3_3 = A1_2.chest_drop_pos
      L2_3[1] = L3_3
      L1_3[1] = L2_3
      L2_3 = {}
      L3_3 = L3_2.rewards
      L2_3[1] = L3_3
      L3_3 = L4_2
      L0_3 = L0_3(L1_3, L2_3, L3_3)
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait_close
      L1_3(L2_3)
      L1_3 = L4_2
      L2_3 = L1_3
      L1_3 = L1_3.free
      L1_3(L2_3)
    end
    
    L5_2(L6_2, L7_2)
  end
end

L10_1.get_legend_stone_mail_reward = L11_1

function L11_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L8_1.current_scene
  if L0_2 then
    L1_2 = L0_2.name
    if L1_2 ~= "AssignmentsScene" then
      L1_2 = L8_1
      L2_2 = L1_2
      L1_2 = L1_2.present
      L3_2 = "AssignmentsScene"
      L1_2(L2_2, L3_2)
      L0_2 = L8_1.current_scene
    end
  end
  L2_2 = L0_2
  L1_2 = L0_2.find_building_by_id
  L3_2 = 1
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L0_2
  L2_2 = L0_2.on_pass_clicked
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = "remove_mail"
  return L2_2
end

L10_1.view_assignments_pass = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.guild
  L4_2 = L3_2
  L3_2 = L3_2.is_joined
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L0_1.remove
    L4_2 = A0_2.elements
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.fill_elements
    L3_2(L4_2)
    return
  end
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L9_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L2_2.guild
    L2_3 = L1_3
    L1_3 = L1_3.join_recommended_squad
    L3_3 = {}
    L4_3 = A1_2.mail_id
    L3_3.mail_id = L4_3
    L3_3.stat_k2 = "auto"
    L3_3.silent_failure = true
    
    function L4_3()
      local L0_4, L1_4, L2_4
      L0_4 = L0_1.remove
      L1_4 = A0_2.elements
      L2_4 = A1_2
      L0_4(L1_4, L2_4)
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.fill_elements
      L0_4(L1_4)
      L0_4 = A0_2.window
      L1_4 = L0_4
      L0_4 = L0_4.close
      L0_4(L1_4)
      L0_4 = require
      L1_4 = "window.guild.guild_modal"
      L0_4 = L0_4(L1_4)
      L1_4 = L0_4
      L2_4 = "guild"
      L1_4 = L1_4(L2_4)
      L2_4 = L1_4
      L1_4 = L1_4.show
      L1_4(L2_4)
    end
    
    L3_3.on_success = L4_3
    
    function L4_3()
      local L0_4, L1_4
      L0_4 = require
      L1_4 = "window.guild.guild_join_modal"
      L0_4 = L0_4(L1_4)
      L0_4 = L0_4()
      L1_4 = L0_4
      L0_4 = L0_4.show
      L0_4(L1_4)
    end
    
    L3_3.on_failed = L4_3
    L1_3(L2_3, L3_3)
    L2_3 = L0_3
    L1_3 = L0_3.close
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L10_1.join_recommended_guild = L11_1
return L10_1
