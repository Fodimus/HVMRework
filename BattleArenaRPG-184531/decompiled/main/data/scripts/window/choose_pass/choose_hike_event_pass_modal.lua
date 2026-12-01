local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_pass_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_info_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "choose_hike_pass_modal"
L12_1 = {}
L13_1 = {}
L13_1.icon = "gamedata/art/hike_event/common/hike_tickets.nxi"
L13_1.text = "hike_event.pass_window.plus_tickets"
L13_1.text_common = "hike_event.pass_window.plus_tickets"
L13_1.value_ad = 2
L13_1.value = 1
L13_1.sign = "x"
L12_1.tickets = L13_1
L13_1 = {}
L13_1.icon = "gamedata/art/hike_event/common/green_badge.nxi"
L13_1.text = "hike_event.pass_window.more_hikes"
L13_1.text_common = "hike_event.pass_window.more_hikes"
L12_1.more_hikes = L13_1
L13_1 = {}
L13_1.icon = "gamedata/art/hike_event/common/icon_benefit_2.nxi"
L13_1.text = "hike_event.pass_window.more_rewards"
L13_1.text_common = "hike_event.pass_window.more_rewards"
L14_1 = L3_1.hike_event_settings
L14_1 = L14_1.pass_mult
L13_1.value = L14_1
L13_1.sign = "x"
L12_1.more_rewards = L13_1
L13_1 = {}
L13_1.icon = "gamedata/art/hike_event/common/icon_benefit_2.nxi"
L13_1.text = "hike_event.pass_window.double_time"
L13_1.text_common = "hike_event.pass_window.double_time"
L14_1 = L3_1.hike_event_settings
L14_1 = L14_1.pass_mult
L13_1.value = L14_1
L13_1.sign = "x"
L12_1.double_time = L13_1
L13_1 = {}
L13_1.icon = "gamedata/art/hike_event/common/clock.nxi"
L13_1.text = "hike_event.pass_window.speed_up"
L13_1.text_common = "hike_event.pass_window.speed_up"
L12_1.speed_up = L13_1
L13_1 = {}
L13_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L13_1.text_common = "military_missions.endless_bank_reward_descr"
L13_1.text = "military_missions.endless_bank_reward_descr"
L13_1.text_ad = "military_missions.endless_bank_multi_descr"
L14_1 = L3_1.hike_event_settings
L14_1 = L14_1.advanced_pass_endless_bank_multiplier
L13_1.value_ad = L14_1
L13_1.sign = "x"
L12_1.endless_bank = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_with_rewards.layout"
  L1_2 = {}
  L2_2 = "gems"
  L3_2 = "hike_tickets"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.resources_for_drop = L1_2
  L1_2 = {}
  A0_2.drop_widgets_cont = L1_2
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "hike_event"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  A0_2.season_def = L2_2
  L3_2 = L5_1
  L4_2 = A0_2.root
  L5_2 = "hike_event"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_next_donate_id
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._pass_level = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.set_action_time
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.init_gui
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = ipairs
  L2_2 = {}
  L3_2 = "common_pass"
  L4_2 = "advance_pass"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "pass_back"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L7_2.left
    L10_2 = -20
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "delayed_pass_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L8_2.left
    L11_2 = 42
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L6_2.visible = false
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = 296
    L11_2 = L6_2.top
    L9_2 = L9_2(L10_2, L11_2)
    L6_2.position = L9_2
    L10_2 = L6_2
    L9_2 = L6_2.findWidget
    L11_2 = "title"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 107
    L12_2 = L9_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 4
    L12_2 = L9_2.top
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
  end
  L1_2 = A0_2._pass_level
  if L1_2 then
    L1_2 = A0_2._pass_level
    L3_2 = A0_2
    L2_2 = A0_2.pass_donate_id
    L2_2 = L2_2(L3_2)
    if L1_2 == L2_2 then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "common_pass"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.visible = true
    else
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "advance_pass"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.visible = true
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "vs_text"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = TRSTR
  L2_2 = L2_2["fortune.pass_mail.title"]
  L1_2.caption = L2_2
end

L11_1.init_gui = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.hike_event
  return L1_2
end

L11_1.get_model = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.season_def
  L1_2 = L1_2.end_at
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._action_end_time = L1_2
end

L11_1.set_action_time = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L3_1.hike_event_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L11_1.pass_donate_id = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L3_1.hike_event_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L11_1.advance_pass_donate_id = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = {}
  L5_2 = L3_1.donate
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = L4_1.extra_reward_type
  L9_2 = L9_2.gems
  L8_2.type = L9_2
  L9_2 = L3_2.model
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.get_vip_bonus_gems
  L11_2 = L5_2.gems
  if not L11_2 then
    L11_2 = 0
  end
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.amount = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = L3_1.hike_event_pass
  L6_2 = L6_2.by_donate_id
  L7_2 = A0_2._pass_level
  L6_2 = L6_2[L7_2]
  L7_2 = ipairs
  L8_2 = L6_2.rewards
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L4_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L2_2.rewards = L4_2
  return L2_2
end

L11_1.pass_rewards = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = nil
  L3_2 = "common"
  L4_2 = A0_2.season_def
  if L4_2 then
    L4_2 = A0_2.season_def
    L4_2 = L4_2.def
    L3_2 = L4_2.reskin
  end
  L5_2 = A0_2
  L4_2 = A0_2.advance_pass_donate_id
  L4_2 = L4_2(L5_2)
  if A1_2 == L4_2 then
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/hike_event/common/icon_pass_advanced.nxi"
    L4_2 = L4_2(L5_2, L6_2)
    L2_2 = L4_2
  else
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/hike_event/common/icon_pass.nxi"
    L4_2 = L4_2(L5_2, L6_2)
    L2_2 = L4_2
  end
  L4_2 = L2_2
  L5_2 = true
  return L4_2, L5_2
end

L11_1.pass_icon = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hike_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_next_donate_id
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2._pass_level
    if not L5_2 or not L4_2 then
      L5_2 = false
      return L5_2
    end
    L5_2 = A0_2._pass_level
    if L4_2 ~= L5_2 then
      L5_2 = false
      return L5_2
    end
    L5_2 = true
    return L5_2
  end
  L4_2 = false
  return L4_2
end

L11_1.is_buy_available = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_pass
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L11_1.buyed_pass_id = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L3_2 = L1_2.size
  L3_2 = L3_2.width
  L4_2 = L1_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 * 2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.size = L2_2
  L2_2 = TRSTR
  L2_2 = L2_2["season_battle.pass.reward_header"]
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reward_subheader"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "common_pass_shadow"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advance_pass_shadow"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.visible = false
  L3_2.visible = false
  L5_2 = A0_2
  L4_2 = A0_2.fill_pass_rewards
  L4_2(L5_2)
end

L11_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.hike_event
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.hike_event
  L7_2 = L5_2
  L6_2 = L5_2.has_pass
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.active
  if L7_2 then
    L8_2 = L1_2
    L7_2 = L1_2.destroyAllChilds
    L7_2(L8_2)
    L7_2 = 0
    L8_2 = 40
    L9_2 = 1
    L11_2 = A0_2
    L10_2 = A0_2.collect_road_rewards
    L12_2 = L4_2.def
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L10_2
    L13_2 = {}
    L13_2.name = "endless_bank"
    L13_2.priority = 1
    L11_2(L12_2, L13_2)
    if L6_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L10_2
      L13_2 = {}
      L13_2.name = "double_time"
      L13_2.priority = 4
      L11_2(L12_2, L13_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L10_2
      L13_2 = {}
      L13_2.name = "more_hikes"
      L13_2.priority = 3
      L11_2(L12_2, L13_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L10_2
      L13_2 = {}
      L13_2.name = "more_rewards"
      L13_2.priority = 4
      L11_2(L12_2, L13_2)
    end
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L10_2
    L13_2 = {}
    L13_2.name = "speed_up"
    L13_2.priority = 5
    L11_2(L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.sort
    L12_2 = L10_2
    
    function L13_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L11_2(L12_2, L13_2)
    L11_2 = ipairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = L1_2
      L16_2 = L1_2.createWidget
      L18_2 = "Widget"
      L19_2 = "PanelEmpty"
      L20_2 = MyGUI
      L20_2 = L20_2.IntCoord
      L21_2 = 0
      L22_2 = L7_2
      L23_2 = 230
      L24_2 = L8_2
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
      L21_2 = MyGUI
      L21_2 = L21_2.Align
      L21_2 = L21_2()
      L22_2 = ""
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
      L18_2 = L16_2
      L17_2 = L16_2.createWidget
      L19_2 = "TextWidget"
      L20_2 = "ng_label_autosize"
      L21_2 = MyGUI
      L21_2 = L21_2.IntCoord
      L22_2 = 44
      L23_2 = 0
      L24_2 = 170
      L25_2 = 40
      L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
      L22_2 = MyGUI
      L22_2 = L22_2.Align
      L22_2 = L22_2()
      L23_2 = ""
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L17_2.wordWrap = true
      L17_2.textAlign = "Left VCenter"
      L17_2.fontName = "ng_main_11"
      L18_2 = L15_2.name
      if L18_2 then
        L18_2 = L15_2.name
        L18_2 = L12_1[L18_2]
        L16_2.inheritsPick = true
        L19_2 = L6_1.create_image_widget
        L20_2 = L16_2
        L21_2 = {}
        L21_2.w = L8_2
        L21_2.h = L8_2
        L19_2 = L19_2(L20_2, L21_2)
        L19_2.inheritsPick = false
        if L6_2 then
          L20_2 = L18_2.text_ad
          if L20_2 then
            goto lbl_131
          end
        end
        L20_2 = L18_2.text_common
        ::lbl_131::
        if L6_2 then
          L21_2 = L18_2.value_ad
          if L21_2 then
            goto lbl_137
          end
        end
        L21_2 = L18_2.value
        ::lbl_137::
        L22_2 = nil
        if L21_2 then
          L23_2 = {}
          L23_2.count = L21_2
          L22_2 = L23_2
        end
        L23_2 = L7_1.setup_button_click
        L24_2 = L19_2
        
        function L25_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.on_reward_click
          L3_3 = A0_3
          L4_3 = {}
          L5_3 = L20_2
          L4_3.name_key = L5_3
          L5_3 = L22_2
          L4_3.key_params = L5_3
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L23_2(L24_2, L25_2)
        L23_2 = L15_2.name
        if L23_2 ~= "endless_bank" then
          L23_2 = L15_2.name
          if L23_2 ~= "speed_up" then
            goto lbl_169
          end
        end
        L23_2 = MyGUI
        L23_2 = L23_2.IntSize
        L24_2 = L19_2.size
        L24_2 = L24_2.width
        L24_2 = L24_2 * 0.8
        L25_2 = L19_2.size
        L25_2 = L25_2.height
        L25_2 = L25_2 * 0.8
        L23_2 = L23_2(L24_2, L25_2)
        L19_2.size = L23_2
        L23_2 = MyGUI
        L23_2 = L23_2.IntPoint
        L24_2 = 3
        L25_2 = 4
        L23_2 = L23_2(L24_2, L25_2)
        L19_2.position = L23_2
        ::lbl_169::
        L23_2 = L0_1.format
        L24_2 = TRSTR
        L24_2 = L24_2[L20_2]
        L25_2 = {}
        L25_2.count = L21_2
        L23_2 = L23_2(L24_2, L25_2)
        L17_2.caption = L23_2
        if L6_2 then
          L23_2 = L18_2.icon_ad
          if L23_2 then
            goto lbl_182
          end
        end
        L23_2 = L18_2.icon
        ::lbl_182::
        L24_2 = application
        L24_2 = L24_2.resources
        L25_2 = L24_2
        L24_2 = L24_2.GetDelayedImage
        L26_2 = L23_2
        L24_2 = L24_2(L25_2, L26_2)
        L19_2.image = L24_2
      else
        L18_2 = L6_1.prepear_reward_data
        L19_2 = L15_2
        L18_2 = L18_2(L19_2)
        L19_2 = MyGUI
        L19_2 = L19_2.LayoutManager
        L19_2 = L19_2.getInstancePtr
        L19_2 = L19_2()
        L20_2 = L19_2
        L19_2 = L19_2.loadLayout
        L21_2 = "ui/treasure/reward_empty.layout"
        L22_2 = ""
        L23_2 = L1_2
        L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L19_2 = L19_2[1]
        L20_2 = L6_1.fill_event_reward
        L21_2 = L19_2
        L22_2 = L18_2
        L23_2 = {}
        L23_2.is_small = true
        L20_2 = L20_2(L21_2, L22_2, L23_2)
        if L20_2 then
          L21_2 = {}
          L22_2 = 0
          L23_2 = L7_2
          L21_2[1] = L22_2
          L21_2[2] = L23_2
          L19_2.position = L21_2
          L19_2.inheritsPick = false
          L21_2 = L7_1.setup_button_click
          L22_2 = L19_2
          
          function L23_2()
            local L0_3, L1_3, L2_3, L3_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.on_reward_click
            L2_3 = L19_2
            L3_3 = L18_2
            L0_3(L1_3, L2_3, L3_3)
          end
          
          L21_2(L22_2, L23_2)
        end
        L21_2 = L8_1.get_reward_info
        L22_2 = L18_2
        L21_2 = L21_2(L22_2)
        if L21_2 then
          L22_2 = L21_2.color
          L23_2 = L21_2.title
          L22_2 = L22_2 .. L23_2
          L23_2 = L18_2.string_type
          if L23_2 == "skin" then
            L22_2 = L21_2.title
          end
          L17_2.caption = L22_2
        end
      end
      L18_2 = L7_2 + L8_2
      L7_2 = L18_2 + L9_2
    end
  end
end

L11_1.fill_pass_rewards = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = A1_2.road
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.road
    L4_2 = L4_2.list
    L4_2 = L4_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.donate
      if L8_2 then
        L8_2 = L7_2.donate
        L8_2 = L8_2.id
        L9_2 = A0_2._pass_level
        if L8_2 == L9_2 then
          L8_2 = L7_2.reward_type
          L9_2 = L4_1.extra_reward_type
          L9_2 = L9_2.relic
          if L8_2 == L9_2 then
            L8_2 = L0_1.copy_table
            L9_2 = L7_2
            L8_2 = L8_2(L9_2)
            L8_2.priority = 0
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L2_2
            L11_2 = L8_2
            L9_2(L10_2, L11_2)
          else
            L8_2 = L7_2.reward_type
            L9_2 = L4_1.extra_reward_type
            L9_2 = L9_2.skin
            if L8_2 == L9_2 then
              L8_2 = L0_1.copy_table
              L9_2 = L7_2
              L8_2 = L8_2(L9_2)
              L8_2.priority = 0
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = L2_2
              L11_2 = L8_2
              L9_2(L10_2, L11_2)
            end
          end
        end
      end
    end
  end
  return L2_2
end

L11_1.collect_road_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.reward_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.reward_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L11_1.on_reward_click = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2
  L4_2 = L11_1.baseclass
  L4_2 = L4_2.fill_pass
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = "hike_event"
  L9_2 = L4_2
  L8_2 = L4_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2 = L8_2(L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.position
  L8_2 = L8_2.left
  L9_2 = 118
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L7_2 = TRSTR
  L7_2 = L7_2["vip_tree_pass.moment_reward"]
  L6_2.caption = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "title"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.advance_pass_donate_id
  L8_2 = L8_2(L9_2)
  L8_2 = A2_2 == L8_2
  if L8_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["hike_event.pass_name_advanced"]
    if L9_2 then
      goto lbl_45
    end
  end
  L9_2 = TRSTR
  L9_2 = L9_2["hike_event.pass_name"]
  ::lbl_45::
  L7_2.caption = L9_2
  L9_2 = A0_2.drop_widgets_cont
  L9_2 = L9_2[A1_2]
  if L9_2 then
    L9_2 = MyGUI
    L9_2 = L9_2.Gui
    L9_2 = L9_2.getInstancePtr
    L9_2 = L9_2()
    L10_2 = L9_2
    L9_2 = L9_2.destroyWidget
    L11_2 = A0_2.drop_widgets_cont
    L11_2 = L11_2[A1_2]
    L9_2(L10_2, L11_2)
  end
  L10_2 = A1_2
  L9_2 = A1_2.createWidget
  L11_2 = "Widget"
  L12_2 = "PanelEmpty"
  L13_2 = MyGUI
  L13_2 = L13_2.IntCoord
  L14_2 = 0
  L15_2 = 130
  L16_2 = A1_2.width
  L17_2 = 80
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L14_2 = MyGUI
  L14_2 = L14_2.Align
  L14_2 = L14_2()
  L15_2 = ""
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = A0_2.drop_widgets_cont
  L10_2[A1_2] = L9_2
  L9_2.inheritsPick = true
  L11_2 = A0_2
  L10_2 = A0_2.pass_rewards
  L12_2 = A2_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = 0
  L12_2 = 10
  L13_2 = {}
  L14_2 = ipairs
  L15_2 = L10_2.rewards
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L4_1.reward_type
    L19_2 = L19_2._tostring
    L20_2 = L18_2.type
    L19_2 = L19_2[L20_2]
    L21_2 = L9_2
    L20_2 = L9_2.createWidget
    L22_2 = "TextWidget"
    L23_2 = "nx_label_h3"
    L24_2 = MyGUI
    L24_2 = L24_2.IntCoord
    L25_2 = L11_2
    L26_2 = L12_2
    L27_2 = 57
    L28_2 = 20
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
    L25_2 = MyGUI
    L25_2 = L25_2.Align
    L25_2 = L25_2()
    L26_2 = ""
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L22_2 = L20_2
    L21_2 = L20_2.setProperty
    L23_2 = "TextAlign"
    L24_2 = "Center"
    L21_2(L22_2, L23_2, L24_2)
    L20_2.inheritsPick = false
    L20_2.needMouse = true
    L21_2 = "icon_"
    L22_2 = L19_2
    L21_2 = L21_2 .. L22_2
    if L19_2 ~= "gems" then
      L22_2 = "icon_"
      L23_2 = L19_2
      L24_2 = "_"
      L25_2 = L5_2.def
      L25_2 = L25_2.reskin
      L21_2 = L22_2 .. L23_2 .. L24_2 .. L25_2
    end
    L22_2 = TRSTR
    L22_2 = L22_2[L21_2]
    L23_2 = "x"
    L24_2 = L9_1.int_to_string
    L25_2 = L18_2.amount
    L24_2 = L24_2(L25_2)
    L22_2 = L22_2 .. L23_2 .. L24_2
    L20_2.caption = L22_2
    L11_2 = L11_2 + 57
    L22_2 = L7_1.setup_button_click
    L23_2 = L20_2
    
    function L24_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L18_2.id
      L4_3.id = L5_3
      L5_3 = L18_2.type
      L4_3.type = L5_3
      L5_3 = L4_1.extra_reward_type
      L5_3 = L5_3._tostring
      L6_3 = L18_2.type
      L5_3 = L5_3[L6_3]
      L4_3.string_type = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L22_2(L23_2, L24_2)
    L13_2[L17_2] = L20_2
  end
  L14_2 = L7_1.center_widgets_in_container_h
  L15_2 = L9_2
  L16_2 = L13_2
  L17_2 = nil
  L14_2(L15_2, L16_2, L17_2)
  L12_2 = L12_2 + 24
  L14_2 = {}
  L13_2 = L14_2
  L14_2 = {}
  L15_2 = ipairs
  L16_2 = L14_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L12_1[L19_2]
    if L8_2 then
      L21_2 = L20_2.value_ad
      if L21_2 then
        goto lbl_159
      end
    end
    L21_2 = L20_2.value
    ::lbl_159::
    if L8_2 then
      L22_2 = L20_2.text_ad
      if L22_2 then
        goto lbl_165
      end
    end
    L22_2 = L20_2.text
    ::lbl_165::
    L24_2 = L9_2
    L23_2 = L9_2.createWidget
    L25_2 = "Widget"
    L26_2 = "PanelEmpty"
    L27_2 = MyGUI
    L27_2 = L27_2.IntCoord
    L28_2 = 0
    L29_2 = L12_2
    L30_2 = 40
    L31_2 = L12_2
    L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
    L28_2 = MyGUI
    L28_2 = L28_2.Align
    L28_2 = L28_2()
    L29_2 = ""
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
    L24_2 = L6_1.create_image_widget
    L25_2 = L23_2
    L26_2 = {}
    L26_2.w = 24
    L26_2.h = 24
    L24_2 = L24_2(L25_2, L26_2)
    L23_2.inheritsPick = false
    L23_2.needMouse = true
    L25_2 = nil
    if L21_2 then
      L26_2 = {}
      L26_2.count = L21_2
      L25_2 = L26_2
    end
    L26_2 = L7_1.setup_button_click
    L27_2 = L23_2
    
    function L28_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L22_2
      L4_3.name_key = L5_3
      L5_3 = L25_2
      L4_3.key_params = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L26_2(L27_2, L28_2)
    L26_2 = 0
    L27_2 = nil
    L28_2 = L20_2.skip_short
    if not L28_2 then
      L29_2 = L23_2
      L28_2 = L23_2.createWidget
      L30_2 = "TextWidget"
      L31_2 = "nx_label_h3"
      L32_2 = MyGUI
      L32_2 = L32_2.IntCoord
      L33_2 = 24
      L34_2 = 2
      L35_2 = 20
      L36_2 = 20
      L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2)
      L33_2 = MyGUI
      L33_2 = L33_2.Align
      L33_2 = L33_2()
      L34_2 = ""
      L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
      L27_2 = L28_2
      L29_2 = L27_2
      L28_2 = L27_2.setProperty
      L30_2 = "TextAlign"
      L31_2 = "Left VCenter"
      L28_2(L29_2, L30_2, L31_2)
      if L21_2 then
        L28_2 = L20_2.sign
        L29_2 = L21_2
        L28_2 = L28_2 .. L29_2
        L27_2.caption = L28_2
      end
      L28_2 = L27_2.textSize
      L26_2 = L28_2.width
    end
    L28_2 = application
    L28_2 = L28_2.resources
    L29_2 = L28_2
    L28_2 = L28_2.GetDelayedImage
    L30_2 = L20_2.icon
    L28_2 = L28_2(L29_2, L30_2)
    L24_2.image = L28_2
    L28_2 = MyGUI
    L28_2 = L28_2.IntSize
    L29_2 = 24 + L26_2
    L30_2 = L23_2.height
    L28_2 = L28_2(L29_2, L30_2)
    L23_2.size = L28_2
    if L19_2 == "endless_bank" then
      L28_2 = MyGUI
      L28_2 = L28_2.IntSize
      L29_2 = L24_2.size
      L29_2 = L29_2.width
      L29_2 = L29_2 * 0.8
      L30_2 = L24_2.size
      L30_2 = L30_2.height
      L30_2 = L30_2 * 0.8
      L28_2 = L28_2(L29_2, L30_2)
      L24_2.size = L28_2
      L28_2 = MyGUI
      L28_2 = L28_2.IntPoint
      L29_2 = 0
      L30_2 = 3
      L28_2 = L28_2(L29_2, L30_2)
      L24_2.position = L28_2
      if L27_2 then
        L28_2 = MyGUI
        L28_2 = L28_2.IntPoint
        L29_2 = 20
        L30_2 = 2
        L28_2 = L28_2(L29_2, L30_2)
        L27_2.position = L28_2
      end
    end
    L28_2 = table
    L28_2 = L28_2.insert
    L29_2 = L13_2
    L30_2 = L23_2
    L28_2(L29_2, L30_2)
  end
  L15_2 = L7_1.center_widgets_in_container_h
  L16_2 = L9_2
  L17_2 = L13_2
  L18_2 = nil
  L15_2(L16_2, L17_2, L18_2)
end

L11_1.fill_pass = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.setup_buy_button
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.buyed_pass_id
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "activate_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = not L3_2
  L4_2.enabled = L6_2
  L4_2.visible = true
  if not L3_2 then
    L4_2.enabled = true
  elseif L3_2 and L3_2 == A2_2 then
    L4_2.visible = false
    L5_2.visible = true
  else
    L7_2 = A0_2
    L6_2 = A0_2.advance_pass_donate_id
    L6_2 = L6_2(L7_2)
    if L3_2 == L6_2 then
      L4_2.enabled = false
      L6_2 = L2_1.instance
      L7_2 = L6_2
      L6_2 = L6_2.server_time
      L6_2 = L6_2(L7_2)
      L8_2 = A0_2
      L7_2 = A0_2.get_model
      L7_2 = L7_2(L8_2)
      L8_2 = L7_2
      L7_2 = L7_2.has_donate_pass
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L4_2.visible = false
        L5_2.visible = true
        L7_2 = TRSTR
        L7_2 = L7_2["hammer.pass.bough"]
        L5_2.caption = L7_2
      else
        L4_2.visible = true
      end
    else
      L4_2.enabled = true
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "vip_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.visible
  L6_2.visible = L7_2
end

L11_1.setup_buy_button = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = A0_2.drop_widgets_cont
  L6_2 = L6_2[A1_2]
  if L6_2 then
    L7_2 = L7_1.drop_rewards
    L8_2 = L6_2
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = L11_1.baseclass
  L7_2 = L7_2.drop_rewards
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L12_2 = A4_2
  L13_2 = A5_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end

L11_1.drop_rewards = L13_1
return L11_1
