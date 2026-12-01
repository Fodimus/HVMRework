local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.mail.mail_modal"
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
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.quests.quests_tab"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.mail.letter"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.mail.red_envelope_letter"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.mail.first_donate_bonus_letter"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.mail.daily_rewards_letter"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.mail.guild_boss_reward_letter_class"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.mail.guild_bp_letter"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.mail.quest"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.mail.fake"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.mail.mail_custom_actions"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L1_1.base_tab
L18_1 = L18_1(L19_1)
L18_1.name = "mail"

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/mail_events/base_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.update_content = true
  A0_2.tab_name = "mail"
end

L18_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["mail.empty"]
  L1_2.caption = L2_2
end

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "mail:on_show_modal"
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_elements
  L1_2(L2_2)
end

L18_1.on_show_modal = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.send_event_stat
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = {}
    L5_2 = A2_2.text_params
    L5_2 = L5_2.mechanics
    if not L5_2 then
      L5_2 = "mail_attach"
    end
    L4_2[1] = L5_2
    L5_2 = 1
    L6_2 = 4
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = "k"
      L10_2 = L8_2
      L9_2 = L9_2 .. L10_2
      L10_2 = A2_2.text_params
      L11_2 = "mechanics_k"
      L12_2 = L8_2
      L11_2 = L11_2 .. L12_2
      L10_2 = L10_2[L11_2]
      L4_2[L9_2] = L10_2
    end
    L5_2 = A1_2.rewards
    if L5_2 then
      L5_2 = L3_1.stat_rewards
      L6_2 = A1_2.rewards
      L7_2 = L4_2
      L8_2 = {}
      L9_2 = L4_2[1]
      L8_2.mechanics = L9_2
      L5_2(L6_2, L7_2, L8_2)
    end
    L5_2 = L4_1.drop_rewards
    L6_2 = A2_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "rewards_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
    L5_2 = A1_2.collection_rewards
    if L5_2 then
      L5_2 = A1_2.collection_rewards
      L5_2 = #L5_2
      if 0 < L5_2 then
        L5_2 = require
        L6_2 = "window.collection.card_opening_modal"
        L5_2 = L5_2(L6_2)
        L6_2 = L5_2
        L7_2 = A1_2.collection_rewards
        L8_2 = L3_2
        L6_2 = L6_2(L7_2, L8_2)
        L8_2 = L6_2
        L7_2 = L6_2.show
        L7_2(L8_2)
      end
    end
    L5_2 = A1_2.cyber_rewards
    if L5_2 then
      L5_2 = A1_2.cyber_rewards
      L5_2 = #L5_2
      if 0 < L5_2 then
        L5_2 = require
        L6_2 = "window.cyber.chip_opening_modal"
        L5_2 = L5_2(L6_2)
        L6_2 = L5_2
        L7_2 = A1_2.cyber_rewards
        L8_2 = L3_2
        L6_2 = L6_2(L7_2, L8_2)
        L8_2 = L6_2
        L7_2 = L6_2.show
        L7_2(L8_2)
      end
    end
    L5_2 = A1_2.drop_rune_rnd
    if L5_2 then
      L5_2 = require
      L6_2 = "window.rune.random_rune_modal"
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2
      L7_2 = A1_2.drop_rune_rnd
      L8_2 = L3_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L6_2
      L7_2 = L6_2.show
      L7_2(L8_2)
    end
    L5_2 = A1_2.drop_titan_fragment_rnd
    if L5_2 then
      L5_2 = {}
      L5_2.scale = 0.3
      L6_2 = L2_1.instance
      L6_2 = L6_2.model
      L6_2 = L6_2.user
      L7_2 = L6_2
      L6_2 = L6_2.get_chest_level
      L8_2 = L2_1.instance
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.league = L6_2
      L5_2.type = "titans_advanced"
      L6_2 = require
      L7_2 = "window.titans.chest_opening_modal"
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2
      L8_2 = L5_2
      L9_2 = {}
      L10_2 = A1_2.drop_titan_fragment_rnd
      L9_2[1] = L10_2
      L10_2 = L3_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L7_2
      L8_2 = L7_2.show
      L8_2(L9_2)
    end
    L5_2 = A1_2.drop_relic_rnd
    if L5_2 then
      L5_2 = ipairs
      L6_2 = A1_2.drop_relic_rnd
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = require
        L11_2 = "window.new_relic_modal"
        L10_2 = L10_2(L11_2)
        L11_2 = L9_2.id
        L12_2 = L9_2.tag
        L13_2 = "none"
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L12_2 = L10_2
        L11_2 = L10_2.show
        L11_2(L12_2)
      end
    end
    L5_2 = A1_2.drop_clanwar_perk
    if L5_2 then
      L5_2 = require
      L6_2 = "window.guild.clanwar.random_perk_modal"
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2
      L7_2 = A1_2.drop_clanwar_perk
      L8_2 = L3_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L6_2
      L7_2 = L6_2.show
      L7_2(L8_2)
    end
    L5_2 = A1_2.chests
    if L5_2 then
      L5_2 = require
      L6_2 = "window.offers_shop.multy_chest_opening_modal"
      L5_2 = L5_2(L6_2)
      L6_2 = A0_2.window
      L7_2 = L6_2
      L6_2 = L6_2.start_thread
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
        L0_3 = A2_2.layout
        L1_3 = L0_3
        L0_3 = L0_3.findWidget
        L2_3 = "action_icon"
        L0_3 = L0_3(L1_3, L2_3)
        L1_3 = {}
        L2_3 = L0_3.absolutePosition
        L2_3 = L2_3.left
        L3_3 = L0_3.absolutePosition
        L3_3 = L3_3.top
        L1_3[1] = L2_3
        L1_3[2] = L3_3
        L2_3 = {}
        L3_3 = {}
        L4_3 = ipairs
        L5_3 = A1_2.chests
        L4_3, L5_3, L6_3 = L4_3(L5_3)
        for L7_3, L8_3 in L4_3, L5_3, L6_3 do
          L9_3 = L8_3.rewards
          L10_3 = {}
          L10_3.scale = 0.3
          L10_3.chest_pos = L1_3
          L11_3 = L8_3.type
          L10_3.type = L11_3
          L11_3 = L8_3.level
          L10_3.league = L11_3
          L11_3 = table
          L11_3 = L11_3.insert
          L12_3 = L2_3
          L13_3 = L10_3
          L11_3(L12_3, L13_3)
          L11_3 = table
          L11_3 = L11_3.insert
          L12_3 = L3_3
          L13_3 = L9_3
          L11_3(L12_3, L13_3)
        end
        L4_3 = L5_2
        L5_3 = L2_3
        L6_3 = L3_3
        L7_3 = L3_2
        L4_3 = L4_3(L5_3, L6_3, L7_3)
        L6_3 = L4_3
        L5_3 = L4_3.show
        L5_3(L6_3)
        L6_3 = L4_3
        L5_3 = L4_3.wait_close
        L5_3(L6_3)
      end
      
      L6_2(L7_2, L8_2)
    end
    L5_2 = L0_1.remove
    L6_2 = A0_2.elements
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.fill_elements
    L5_2(L6_2)
  end
end

L18_1.exec_get_command = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A1_2 or not A2_2 then
    return
  end
  L3_2 = A2_2.text_params
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L3_2.parent
  if L4_2 then
    L4_2 = L3_2.parent
    if L4_2 == "clanwar_send_season_rewards" then
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = "clanwar_season"
      L7_2 = {}
      L7_2.mechanics = "clanwar"
      L8_2 = L3_2.place
      L7_2.k1 = L8_2
      L8_2 = L3_2.league
      L7_2.k2 = L8_2
      L8_2 = L3_2.season_id
      L7_2.k3 = L8_2
      L8_2 = L2_1.instance
      L8_2 = L8_2.guild
      L8_2 = L8_2.id
      L7_2.gid = L8_2
      L4_2(L5_2, L6_2, L7_2)
      return
    end
  end
end

L18_1.send_event_stat = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.options
  L3_2 = {}
  L4_2 = A1_2.id
  L3_2.mail_id = L4_2
  L4_2 = pairs
  L5_2 = L2_2.text_params
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = string
    L9_2 = L9_2.match
    L10_2 = L7_2
    L11_2 = "action_param_(.+)"
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L3_2[L9_2] = L8_2
    end
  end
  L4_2 = L2_2.accept_action
  if L4_2 then
    L5_2 = tostring
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 ~= "0" then
      goto lbl_32
    end
  end
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "[mail] get_click: set default mail accept action: remove_mail"
  L5_2(L6_2)
  L4_2 = "remove_mail"
  ::lbl_32::
  L5_2 = L17_1[L4_2]
  if L5_2 then
    L6_2 = L5_2
    L7_2 = A0_2
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2 = L6_2
  end
  if L4_2 then
    L6_2 = L6_1[L4_2]
    if not L6_2 then
      L7_2 = log
      L7_2 = L7_2.error
      L8_2 = "unknown accept action at mail:"
      L9_2 = L4_2
      L7_2(L8_2, L9_2)
      return
    end
    L7_2 = L6_2
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L9_2 = A0_2
    L8_2 = A0_2.exec_get_command
    L10_2 = L7_2
    L11_2 = A1_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L7_2.force_checker
    if L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.start_thread
      
      function L10_2()
        local L0_3, L1_3, L2_3
        L0_3 = L2_1.instance
        L1_3 = L0_3
        L0_3 = L0_3.force_checker
        L2_3 = L7_2.force_checker
        L0_3(L1_3, L2_3)
      end
      
      L8_2(L9_2, L10_2)
    end
  end
end

L18_1.on_get_click = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L6_1.take_quest
  L3_2 = {}
  L3_2.type = "daily"
  L4_2 = A1_2.quest
  L4_2 = L4_2.id
  L3_2.quest_id = L4_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute_drop
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = "daily_events"
      L5_2 = application
      L5_2 = L5_2.stat
      L6_2 = L5_2
      L5_2 = L5_2.send_event
      L7_2 = L4_2
      L8_2 = "_complete"
      L7_2 = L7_2 .. L8_2
      L8_2 = {}
      L9_2 = L4_2
      L10_2 = A1_2.quest
      L10_2 = L10_2.id
      L8_2.k1 = L10_2
      L8_2[1] = L9_2
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = A1_2.quest
      L5_2 = L5_2.def
      if L5_2 then
        L5_2 = A1_2.quest
        L5_2 = L5_2.def
        L5_2 = L5_2.triggers
        L5_2 = L5_2[1]
        L5_2 = L5_2.type
        L6_2 = L7_1.quest_trigger_type
        L6_2 = L6_2.payment_active
        if L5_2 == L6_2 then
          L5_2 = L8_1.stat_subscribe_rewards
          L6_2 = A1_2.quest
          L6_2 = L6_2.def
          L7_2 = L2_2.rewards
          L5_2(L6_2, L7_2)
      end
      else
        L5_2 = L3_1.stat_rewards
        L6_2 = L2_2.rewards
        L7_2 = {}
        L8_2 = L4_2
        L9_2 = A1_2.quest
        L9_2 = L9_2.id
        L7_2.k1 = L9_2
        L7_2[1] = L8_2
        L5_2(L6_2, L7_2)
      end
      L5_2 = L4_1.drop_rewards
      L6_2 = A1_2.layout
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "rewards_label"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L3_2
      L5_2(L6_2, L7_2)
      L5_2 = L0_1.remove
      L6_2 = A0_2.elements
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.fill_elements
      L5_2(L6_2)
      L5_2 = A1_2.quest
      L5_2 = L5_2.def
      if L5_2 then
        L5_2 = A1_2.quest
        L5_2 = L5_2.def
        L5_2 = L5_2.triggers
        L5_2 = L5_2[1]
        L5_2 = L5_2.type
        L6_2 = L7_1.quest_trigger_type
        L6_2 = L6_2.daily_time_after
        if L5_2 == L6_2 then
          L5_2 = A1_2.quest
          L5_2 = L5_2.def
          L5_2 = L5_2.rewards
          L5_2 = L5_2[1]
          L5_2 = L5_2.type
          L6_2 = L7_1.reward_type
          L6_2 = L6_2.energy
          if L5_2 == L6_2 then
            L5_2 = L5_1.check_notifications_enabled
            L5_2()
          end
        end
      end
    end
  end
end

L18_1.on_get_quest_click = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.accept_action
  L3_2 = L17_1[L2_2]
  if L3_2 then
    L4_2 = L3_2
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2 = L4_2
  end
end

L18_1.on_get_fake_click = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.text_params
  if L2_2 then
    L2_2 = A1_2.text_params
    L2_2 = L2_2.second_action
  end
  if L2_2 then
    L3_2 = tostring
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 ~= "0" then
      goto lbl_18
    end
  end
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[mail] second_click: set default mail accept action: remove_mail"
  L3_2(L4_2)
  L2_2 = "remove_mail"
  ::lbl_18::
  L3_2 = {}
  L4_2 = A1_2.id
  L3_2.mail_id = L4_2
  L4_2 = L17_1[L2_2]
  if L4_2 then
    L5_2 = L4_2
    L6_2 = A0_2
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2 = L5_2
  end
  if not L2_2 then
    return
  end
  L5_2 = L6_1[L2_2]
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "unknown accept action at mail:"
    L8_2 = L2_2
    L6_2(L7_2, L8_2)
    L5_2 = L6_1.remove_mail
  end
  L6_2 = L5_2
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.exec_get_command
  L9_2 = L6_2
  L10_2 = A1_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L6_2.force_checker
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.start_thread
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = L2_1.instance
      L1_3 = L0_3
      L0_3 = L0_3.force_checker
      L2_3 = L6_2.force_checker
      L0_3(L1_3, L2_3)
    end
    
    L7_2(L8_2, L9_2)
  end
end

L18_1.on_second_click = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.sort_priority
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.sort_priority
  L3_2 = L3_2(L4_2)
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.sort_time
    L2_2 = L2_2(L3_2)
    L4_2 = A1_2
    L3_2 = A1_2.sort_time
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 < L3_2
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.sort_priority
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.sort_priority
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 < L3_2
  return L2_2
end

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.accept_action
  if L1_2 == "red_envelope_share" then
    L1_2 = L10_1
    return L1_2
  else
    L1_2 = A0_2.text_params
    if L1_2 then
      L1_2 = A0_2.text_params
      L1_2 = L1_2.action
      if L1_2 == "first_donate_bonus" then
        L1_2 = L11_1
        return L1_2
    end
    else
      L1_2 = A0_2.text_params
      if L1_2 then
        L1_2 = A0_2.text_params
        L1_2 = L1_2.is_action
        if L1_2 == "daily_inbox_rewards" then
          L1_2 = L12_1
          return L1_2
      end
      else
        L1_2 = A0_2.text_params
        if L1_2 then
          L1_2 = A0_2.text_params
          L1_2 = L1_2.is_action
          if L1_2 == "guild_boss" then
            L1_2 = L13_1
            return L1_2
        end
        else
          L1_2 = A0_2.text_params
          if L1_2 then
            L1_2 = A0_2.text_params
            L1_2 = L1_2.is_action
            if L1_2 == "guild_battle_pass" then
              L1_2 = L14_1
              return L1_2
          end
          else
            L1_2 = L9_1
            return L1_2
          end
        end
      end
    end
  end
end

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "mail:fill_data"
  L1_2(L2_2)
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inbox
  L3_2 = L2_2
  L2_2 = L2_2.get_mail_list
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L7_1.mail_type
  L4_2 = L4_2.hero_donation_reward
  L3_2[L4_2] = "reward"
  L4_2 = L7_1.mail_type
  L4_2 = L4_2.default_reward
  L3_2[L4_2] = "reward"
  L4_2 = L7_1.mail_type
  L4_2 = L4_2.anonce
  L3_2[L4_2] = "permanent"
  L4_2 = L7_1.mail_type
  L4_2 = L4_2.invite_to_squad
  L3_2[L4_2] = "invite"
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.get_user_profile_data
  L6_2 = "unreaded_mails"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = "[mail]"
  L7_2 = "unreaded mails:"
  L8_2 = L0_1.tostring
  L9_2 = L4_2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.quests_daily
  L6_2 = L5_2
  L5_2 = L5_2.get_visible_quests
  L7_2 = L1_2
  L8_2 = "inbox"
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L15_1
    L12_2 = {}
    L13_2 = L10_2.id
    L12_2.id = L13_2
    L13_2 = TRSTR
    L14_2 = "quest.daily."
    L15_2 = L10_2.id
    L16_2 = ".name"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2[L14_2]
    L12_2.header = L13_2
    L13_2 = L0_1.format
    L14_2 = TRSTR
    L15_2 = "quest.daily."
    L16_2 = L10_2.id
    L17_2 = ".descr"
    L15_2 = L15_2 .. L16_2 .. L17_2
    L14_2 = L14_2[L15_2]
    L15_2 = L8_1.build_description_fields
    L16_2 = L10_2.def
    L15_2 = L15_2(L16_2)
    if not L15_2 then
      L15_2 = {}
    end
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.text = L13_2
    L12_2.quest = L10_2
    L12_2.type = "quest"
    L12_2.tab = A0_2
    L11_2 = L11_2(L12_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.elements
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L6_2 = require
  L7_2 = "window.mail.fake_mails"
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.get
  L7_2 = L2_1.instance
  L6_2 = L6_2(L7_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L16_1
    L13_2 = {}
    L14_2 = L11_2.header
    L13_2.header = L14_2
    L14_2 = L11_2.text
    L13_2.text = L14_2
    L14_2 = L11_2.created_at
    L13_2.created_at = L14_2
    L14_2 = L11_2.remove_at
    L13_2.remove_at = L14_2
    L14_2 = L11_2.accept_button
    L13_2.accept_button = L14_2
    L14_2 = L11_2.accept_action
    L13_2.accept_action = L14_2
    L14_2 = L11_2.build_icon_cb
    L13_2.build_icon_cb = L14_2
    L14_2 = L11_2.mail_id
    L13_2.mail_id = L14_2
    L13_2.type = "fake"
    L13_2.tab = A0_2
    L12_2 = L12_2(L13_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.elements
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L7_2 = {}
  L8_2 = pairs
  L9_2 = L2_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.text_params
    if not L13_2 then
      L13_2 = {}
    end
    L14_2 = L2_1.instance
    L15_2 = L14_2
    L14_2 = L14_2.get_user_name
    L14_2 = L14_2(L15_2)
    L13_2.user_name = L14_2
    L14_2 = L13_2.chest_icon
    if L14_2 then
      L14_2 = TRSTR
      L15_2 = "chest."
      L16_2 = tostring
      L17_2 = L13_2.chest_icon
      L16_2 = L16_2(L17_2)
      L17_2 = ".name"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L14_2 = L14_2[L15_2]
    end
    L13_2.chest_name = L14_2
    L14_2 = L13_2.card_id
    if L14_2 then
      L14_2 = L0_1.format
      L15_2 = {}
      L16_2 = TRSTR
      L17_2 = "bonus_cards."
      L18_2 = L13_2.card_id
      L19_2 = ".name"
      L17_2 = L17_2 .. L18_2 .. L19_2
      L16_2 = L16_2[L17_2]
      L17_2 = L13_2.days
      L15_2.days = L17_2
      L15_2[1] = L16_2
      L14_2 = L14_2(L15_2)
    end
    L13_2.card_name = L14_2
    L14_2 = L13_2.league_num
    if L14_2 then
      L14_2 = TRSTR
      L15_2 = "challenge.league."
      L16_2 = L13_2.league_num
      L17_2 = ".name"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L14_2 = L14_2[L15_2]
      if L14_2 then
        goto lbl_185
      end
    end
    L14_2 = nil
    ::lbl_185::
    L13_2.league_name = L14_2
    L14_2 = log
    L14_2 = L14_2.debug
    L15_2 = "[mail]"
    L16_2 = L12_2.id
    L17_2 = "text_params:"
    L18_2 = L0_1.tostringf
    L19_2 = L12_2
    L18_2, L19_2 = L18_2(L19_2)
    L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
    L14_2 = L20_1
    L15_2 = L12_2
    L14_2 = L14_2(L15_2)
    L15_2 = L14_2
    L16_2 = {}
    L17_2 = L12_2.id
    L16_2.id = L17_2
    L16_2.text_params = L13_2
    L17_2 = L0_1.format
    L18_2 = TRSTR
    L19_2 = L12_2.title
    L18_2 = L18_2[L19_2]
    L19_2 = L13_2
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.header = L17_2
    L16_2.options = L12_2
    L17_2 = L0_1.format
    L18_2 = TRSTR
    L19_2 = L12_2.text
    L18_2 = L18_2[L19_2]
    L19_2 = L13_2
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.text = L17_2
    L17_2 = L12_2.type
    if not L17_2 then
      L17_2 = "-"
    end
    L17_2 = L3_2[L17_2]
    if not L17_2 then
      L17_2 = "info"
    end
    L16_2.type = L17_2
    L16_2.tab = A0_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.guild_icon
    if L17_2 then
      L17_2 = json
      L17_2 = L17_2.decode
      L18_2 = L12_2.text_params
      L18_2 = L18_2.guild_icon
      L17_2 = L17_2(L18_2)
    end
    L16_2.guild_icon = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.item_icon
    L16_2.item_icon = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.chest_icon
    L16_2.chest_icon = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.chest_amount
    L16_2.chest_amount = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.avatar_icon
    L16_2.avatar_icon = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.subscribe
    if L17_2 then
      L17_2 = L12_2.text_params
      L17_2 = L17_2.subscribe_id
    end
    L16_2.is_subscribe = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.quantum_converter
    L16_2.is_quantum_converter = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.card_id
    if not L17_2 then
      L17_2 = 0
    end
    L16_2.card_id = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.is_action
    L16_2.is_action = L17_2
    L17_2 = L12_2.text_params
    L17_2 = L17_2.image_icon
    L16_2.image_icon = L17_2
    L15_2 = L15_2(L16_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A0_2.elements
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
    L16_2 = L0_1.is_element_in_table
    L17_2 = L4_2
    L18_2 = L15_2.id
    L16_2 = L16_2(L17_2, L18_2)
    L15_2.unreaded = L16_2
    L16_2 = L15_2.unreaded
    if L16_2 then
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L7_2
      L18_2 = L15_2.id
      L16_2(L17_2, L18_2)
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = A0_2.elements
  L10_2 = L19_1
  L8_2(L9_2, L10_2)
  L8_2 = L2_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.set_user_profile_data
  L10_2 = "unreaded_mails"
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

L18_1.fill_data = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.check_inbox
  return L1_2(L2_2)
end

L18_1.get_need_notification = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.elements
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_window_close
    L6_2(L7_2)
  end
end

L18_1.on_close = L21_1
return L18_1
