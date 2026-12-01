local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.actions.hero_scene_class"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.modal_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.message_box"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.scene_manager"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.hero"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.battle.hero"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.hero_cell"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L4_1
L15_1 = L15_1(L16_1)
L15_1.parent_visible = false
L15_1.name = "action_upgrade_new_hero"
L16_1 = L0_1.class
L17_1 = L3_1
L16_1 = L16_1(L17_1)
L15_1.hero_scene_class = L16_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/upgrade_new_hero_window.layout"
  L1_2 = {}
  A0_2.hero = L1_2
  L1_2 = {}
  A0_2.old_hero = L1_2
  L1_2 = {}
  A0_2.new_hero = L1_2
  L1_2 = {}
  A0_2.power = L1_2
end

L15_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.upgrade_new_hero
  L4_2 = L2_2
  L3_2 = L2_2.get_hero_id
  L3_2 = L3_2(L4_2)
  A0_2.hero_id = L3_2
  L3_2 = A0_2.hero_id
  if not L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "["
    L5_2 = A0_2.name
    L6_2 = "]"
    L7_2 = " not found hero_id"
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_def
  L3_2 = L3_2(L4_2)
  A0_2.action_def = L3_2
  L3_2 = A0_2.action_def
  if not L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "["
    L5_2 = A0_2.name
    L6_2 = "]"
    L7_2 = " not found action_def"
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_reward_stars
  L3_2 = L3_2(L4_2)
  A0_2.stars = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.get_donate_def
  L3_2 = L3_2(L4_2)
  A0_2.donate_def = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "Caption"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.position
  L5_2 = L5_2.left
  L6_2 = 5
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["upgrade_new_hero.name"]
  L7_2 = A0_2.stars
  L8_2 = TRSTR
  L8_2 = L8_2["#{icon_star}"]
  L7_2 = L7_2 .. L8_2
  L5_2.stars_count = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.load_hero
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_benefit
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_pack
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_skills
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_buy_bnt
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.send_open_stat
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.save_show_info
  L4_2(L5_2)
end

L15_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = "level"
  L3_2 = "rank"
  L4_2 = "star"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2[L6_2]
    if L7_2 == 0 then
      A0_2[L6_2] = 1
    end
  end
end

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L12_1.get_ideal
  L3_2 = A0_2.hero_id
  L4_2 = L1_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._hero_model = L2_2
  L3_2 = L1_2.model
  L3_2 = L3_2.heroes
  L4_2 = A0_2.hero_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.dump
  L4_2 = L4_2(L5_2)
  L5_2 = L17_1
  L6_2 = L4_2
  L5_2(L6_2)
  L5_2 = A0_2.hero
  L5_2.old = L4_2
  L5_2 = L13_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  A0_2.old_hero = L5_2
  L5_2 = A0_2.power
  L6_2 = A0_2.old_hero
  L6_2 = L6_2.gs
  L5_2.old = L6_2
end

L15_1.fill_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = "upgrade_new_hero"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = {}
    L2_2 = L3_2
  end
  L3_2 = {}
  L4_2 = A0_2.hero_id
  L3_2.showed = L4_2
  L4_2 = L2_2.counter
  if not L4_2 then
    L4_2 = 0
  end
  L3_2.counter = L4_2
  L4_2 = L2_2.accept_day_time
  if not L4_2 then
    L4_2 = 0
  end
  L3_2.accept_day_time = L4_2
  L4_2 = L2_2.session_counter
  if not L4_2 then
    L4_2 = 0
  end
  L3_2.session_counter = L4_2
  L5_2 = L1_2
  L4_2 = L1_2.get_begin_of_local_day
  L6_2 = 0
  L7_2 = L3_2.accept_day_time
  if not L7_2 then
    L7_2 = 0
  end
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L1_2
  L5_2 = L1_2.get_begin_of_local_day
  L7_2 = 0
  L8_2 = L1_2.exec_time
  if not L8_2 then
    L9_2 = L1_2
    L8_2 = L1_2.server_time
    L8_2 = L8_2(L9_2)
  end
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L4_2 >= L5_2 then
    L6_2 = L3_2.counter
    L6_2 = L6_2 + 1
    L3_2.counter = L6_2
  else
    L3_2.counter = 1
  end
  L6_2 = L3_2.accept_day_time
  L7_2 = L1_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.last_login_at
  if L6_2 >= L7_2 then
    L6_2 = L3_2.session_counter
    L6_2 = L6_2 + 1
    L3_2.session_counter = L6_2
  else
    L3_2.session_counter = 1
  end
  L7_2 = L1_2
  L6_2 = L1_2.server_time
  L6_2 = L6_2(L7_2)
  L3_2.accept_day_time = L6_2
  L7_2 = L1_2
  L6_2 = L1_2.set_user_profile_data
  L8_2 = "upgrade_new_hero"
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
end

L15_1.save_show_info = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_scene_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.hero_scene_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.hero_scene = L2_2
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_hero_def
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_def
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_scale
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_scale
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.setup_hero
  L3_2(L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = L1_2.width
  L5_2 = L1_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.hero_scene
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_scene_click"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.size = L3_2
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "hero_container"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = 0
    L8_2 = 11
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.position = L6_2
  end
end

L15_1.load_hero = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L15_1.get_hero_def = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = 1.4
  return L1_2
end

L15_1.get_hero_scale = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "benefit"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["newbie_offer.benefit"]
  L6_2 = A0_2
  L5_2 = A0_2.get_benefit
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 * 100
  L3_2.count = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "x_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = "x"
  L4_2 = A0_2
  L3_2 = A0_2.get_benefit
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 .. L3_2
  L1_2.caption = L2_2
end

L15_1.set_benefit = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = L1_1.action_settings
  L1_2 = L1_2.action_upgrade_new_hero_x_value
  return L1_2
end

L15_1.get_benefit = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero_id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.soul_stone_id
  L2_2 = A0_2.stars
  L3_2 = L0_1.copy
  L4_2 = A0_2._hero_model
  L3_2 = L3_2(L4_2)
  L3_2.stars = L2_2
  L3_2.level = nil
  L4_2 = L14_1.fill_layout
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["upgrade_new_hero.stars"]
  L6_2.stars_count = L2_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "vip_points"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["upgrade_new_hero.vip_points"]
  L8_2 = A0_2.donate_def
  L8_2 = L8_2.vip_points
  L6_2.points = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L8_1.rank_to_color
  L5_2 = A0_2._hero_model
  L5_2 = L5_2.rank
  L4_2 = L4_2(L5_2)
  L5_2 = L8_1.rank_to_frame
  L6_2 = A0_2._hero_model
  L6_2 = L6_2.rank
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "upgrade_frame"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.colour = L4_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "upgrade_frame"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.multistate = L5_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "upgrade_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2
  L8_2 = L8_1.rank_to_name
  L9_2 = A0_2._hero_model
  L9_2 = L9_2.rank
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
end

L15_1.fill_pack = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "buy"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1
  L3_2 = L2_2
  L2_2 = L2_2.get_localized_price
  L4_2 = A0_2.donate_def
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.caption = L2_2
  L3_2 = A0_2.accepted
  L3_2 = not L3_2
  L1_2.stateSelected = L3_2
end

L15_1.fill_buy_bnt = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.on_purchase_item
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_item_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["pair_chest.bought"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L15_1.on_buy_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
end

L15_1.drop_rewards = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "buy"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.stateSelected = false
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L7_1.purchas_item_select
    L1_3 = A0_2.donate_def
    L2_3 = A0_2
    L3_3 = A0_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "pack_panel"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      A0_2.accepted = "donate"
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.save_hero
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_buy_bnt
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.try_close
      L0_3(L1_3)
    else
      L1_2.stateSelected = true
    end
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.on_purchase_item = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L17_1
  L5_2 = L3_2
  L4_2(L5_2)
  L4_2 = A0_2.hero
  L4_2.new = L3_2
  L4_2 = L13_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  A0_2.new_hero = L4_2
  L4_2 = A0_2.power
  L5_2 = A0_2.new_hero
  L5_2 = L5_2.gs
  L4_2.new = L5_2
end

L15_1.save_hero = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = {}
  L2_2 = L1_1.units
  L2_2 = L2_2.by_id
  L3_2 = A0_2.hero_id
  L2_2 = L2_2[L3_2]
  L3_2 = assert
  L4_2 = L1_1.skill_slots
  L4_2 = L4_2.by_id
  L5_2 = L2_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.groups
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = {}
    L8_2.idx = L7_2
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2.skill_id
    L8_2.id = L9_2
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2.icon
    L8_2.icon = L9_2
    L9_2 = L1_1.skills
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L8_2.def = L9_2
    L10_2 = L8_2.id
    L11_2 = L2_2.basic_skill
    L11_2 = L11_2.id
    if L10_2 ~= L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L1_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = 5
  L5_2 = 36
  L6_2 = {}
  L6_2.x = 25
  L6_2.y = 22
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "skills_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "skillpoints"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = ipairs
  L10_2 = L1_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = L8_2
    L14_2 = L8_2.createWidget
    L16_2 = "MaskImageWidget"
    L17_2 = "ng_common_skill_icon_small"
    L18_2 = MyGUI
    L18_2 = L18_2.IntCoord
    L19_2 = L4_2
    L20_2 = L5_2
    L21_2 = L6_2.x
    L22_2 = L6_2.y
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
    L19_2 = MyGUI
    L19_2 = L19_2.Align
    L19_2 = L19_2()
    L20_2 = "skill"
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    L15_2 = L8_1.get_skill_icon
    L16_2 = L13_2.icon
    L15_2 = L15_2(L16_2)
    L14_2.image = L15_2
    L15_2 = L12_2 % 2
    if L15_2 == 1 then
      L15_2 = L4_2 + 20
      L4_2 = L15_2 or L4_2
      if not L15_2 then
      end
    end
    L15_2 = L12_2 % 2
    if L15_2 == 1 then
      L15_2 = L5_2 + 12
      if L15_2 then
        goto lbl_89
        L5_2 = L15_2 or L5_2
      end
    end
    L5_2 = L5_2 - 24
    ::lbl_89::
    L16_2 = L14_2
    L15_2 = L14_2.eventMouseButtonPressed
    
    function L17_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_full_popup
      L2_3 = L14_2
      L3_3 = {}
      L4_3 = TRSTR
      L5_3 = "skill."
      L6_3 = L13_2.id
      L7_3 = ".name"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L3_3.name = L4_3
      L4_3 = TRSTR
      L5_3 = "skill."
      L6_3 = L13_2.id
      L7_3 = ".descr"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L15_2(L16_2, L17_2)
  end
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "level_lb"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2._hero_model
  L10_2 = L10_2.level
  L11_2 = TRSTR
  L11_2 = L11_2.LEVEL
  L12_2 = " "
  L13_2 = L10_2
  L11_2 = L11_2 .. L12_2 .. L13_2
  L9_2.caption = L11_2
  L12_2 = L7_2
  L11_2 = L7_2.findWidget
  L13_2 = "max_lb"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = "#0fe7ff"
  L13_2 = TRSTR
  L13_2 = L13_2["vip_info.maximum"]
  L12_2 = L12_2 .. L13_2
  L11_2.caption = L12_2
end

L15_1.fill_skills = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup2.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_full_popup = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.item_popup
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.item_popup = L3_2
  end
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_item_popup = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = "window_show"
  L2_2.k1 = "gems_purchase"
  L2_2.k2 = "upgrade_new_hero"
  L4_2 = L1_2.level
  L2_2.type = L4_2
  L4_2 = A0_2.hero_id
  L2_2.item = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.send_open_stat = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.try_close
  L1_2(L2_2)
end

L15_1.on_window_close_pressed = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.accepted
  if not L1_2 then
    L1_2 = L10_1.show
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["upgrade_new_hero.allert.title"]
    L2_2.title = L3_2
    L3_2 = TRSTR
    L3_2 = L3_2["upgrade_new_hero.allert.text"]
    L2_2.text = L3_2
    L2_2.disable_outside = true
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2.CLOSE
    L3_2.text = L4_2
    L3_2.red = true
    
    function L4_2()
      local L0_3, L1_3
      A0_2.accepted = true
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.try_close
      L0_3(L1_3)
    end
    
    L3_2.on = L4_2
    L2_2.ok = L3_2
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["upgrade_new_hero.allert.return"]
    L3_2.text = L4_2
    L2_2.cancel = L3_2
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L15_1.try_close = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.accepted
  if L1_2 == "donate" then
    L1_2 = {}
    L2_2 = A0_2.hero_id
    L1_2.hero_id = L2_2
    L2_2 = A0_2.hero
    L1_2.hero = L2_2
    L2_2 = A0_2.power
    L1_2.power = L2_2
    L2_2 = A0_2.old_hero
    L1_2.old_hero_model = L2_2
    L2_2 = A0_2.new_hero
    L1_2.new_hero_model = L2_2
    L2_2 = A0_2.stars
    L1_2.stars = L2_2
    L2_2 = require
    L3_2 = "alerts.upgrade_hero_result"
    L2_2 = L2_2(L3_2)
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L18_1
return L15_1
