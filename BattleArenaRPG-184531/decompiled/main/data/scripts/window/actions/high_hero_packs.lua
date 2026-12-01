local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_scene_class"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.vip.vip_shop_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.actions.special_actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.iap"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L2_1
L13_1 = L13_1(L14_1)
L13_1.parent_visible = false
L13_1.name = "high_hero_packs_window"
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L13_1.hero_scene_class = L14_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/high_hero_packs_window.layout"
  A0_2.action_name = "high_hero_packs"
  A0_2._time = 1
end

L13_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = L11_1.high_hero_packs
  L3_2 = L2_2
  L2_2 = L2_2.get
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.action = L1_2
  L1_2 = L10_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup2.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_benefit
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_skills
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pack
  L1_2(L2_2)
end

L13_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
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
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_scale
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_scale
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.setup_hero
  L3_2(L4_2)
end

L13_1.load_hero = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.action
  L2_2 = L2_2.def
  L2_2 = L2_2.item_id
  L3_2 = L5_1
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_with_stone
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L13_1.get_hero_def = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = 1.4
  return L1_2
end

L13_1.get_hero_scale = L15_1

function L15_1(A0_2)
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

L13_1.set_benefit = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L5_1.action_settings
  L1_2 = L1_2.action_high_hero_pack_x_value
  return L1_2
end

L13_1.get_benefit = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = A0_2.action
    L2_2 = L2_2.end_at
    L3_2 = L3_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 - L3_2
    if 0 < L2_2 then
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "timer"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L6_1.timediff_tostring
      L5_2 = L2_2
      L4_2 = L4_2(L5_2)
      L3_2.caption = L4_2
    else
      L4_2 = A0_2
      L3_2 = A0_2.close
      L3_2(L4_2)
    end
  end
end

L13_1.update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.high_hero_packs
  L3_2 = L2_2
  L2_2 = L2_2.get_curr_pack
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if L2_2 then
    L5_2 = {}
    L6_2 = L3_2.item_id
    L5_2.id = L6_2
    L6_2 = L3_2.item_count
    L5_2.amount = L6_2
    L6_2 = L7_1.fill_layout
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "soul_stone"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = L12_1
    L7_2 = L6_2
    L6_2 = L6_2.get_localized_price
    L8_2 = L4_2.def
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "buy"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.caption = L6_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "vip_points"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["vip_shop.base_gems_format"]
    L11_2 = L3_2.donate
    L11_2 = L11_2.vip_points
    L9_2.points = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.caption = L8_2
    L7_2 = A0_2.calc_stars_for_pack
    L8_2 = L3_2.id
    L9_2 = A0_2.action
    L9_2 = L9_2.def
    L9_2 = L9_2.pack
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "item_text"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["high_hero_packs.item.text"]
    L10_2.stars_count = L7_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "_Main"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["high_hero_packs.caption"]
    L12_2 = L7_2
    L13_2 = TRSTR
    L13_2 = L13_2["#{icon_star}"]
    L12_2 = L12_2 .. L13_2
    L10_2.stars_count = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
    L9_2 = A0_2
    L8_2 = A0_2.make_stars
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "skillpoints_label"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = "x"
    L10_2 = L0_1.tostring
    L11_2 = L3_2.skillpoints_count
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 .. L10_2
    L8_2.caption = L9_2
  else
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
  end
end

L13_1.fill_pack = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_purchase_item
  L1_2(L2_2)
end

L13_1.on_buy_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L9_1.drop_widget
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "soul_stone"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
end

L13_1.drop_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.high_hero_packs
  L3_2 = L2_2
  L2_2 = L2_2.get_curr_pack
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  if not L2_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[high_hero_packs] unavailable"
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L8_1.purchas_item_select
    L1_3 = L4_2.def
    L2_3 = A0_2
    L3_3 = A0_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "pack_panel"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_pack
      L0_3(L1_3)
    end
  end
  
  L5_2(L6_2, L7_2)
end

L13_1.on_purchase_item = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = L5_1
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_with_stone
  L4_2 = A0_2.action
  L4_2 = L4_2.def
  L4_2 = L4_2.item_id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = assert
  L4_2 = L5_1.skill_slots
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
    L9_2 = L5_1.skills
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
  L5_2 = 40
  L6_2 = ipairs
  L7_2 = L1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = MyGUI
    L11_2 = L11_2.LayoutManager
    L11_2 = L11_2.getInstancePtr
    L11_2 = L11_2()
    L12_2 = L11_2
    L11_2 = L11_2.loadLayout
    L13_2 = "ui/common/skill_icon.layout"
    L14_2 = ""
    L15_2 = A0_2.root
    L16_2 = L15_2
    L15_2 = L15_2.findWidget
    L17_2 = "skillpoints"
    L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2)
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L11_2 = L11_2[1]
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = L4_2
    L14_2 = L5_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
    L12_2 = L4_1.get_skill_icon
    L13_2 = L10_2.icon
    L12_2 = L12_2(L13_2)
    L11_2.image = L12_2
    L12_2 = L9_2 % 2
    if L12_2 == 1 then
      L12_2 = L4_2 + 19
      L4_2 = L12_2 or L4_2
      if not L12_2 then
      end
    end
    L12_2 = L9_2 % 2
    if L12_2 == 1 then
      L12_2 = L5_2 + 11
      if L12_2 then
        goto lbl_85
        L5_2 = L12_2 or L5_2
      end
    end
    L5_2 = L5_2 - 22
    ::lbl_85::
    L13_2 = L11_2
    L12_2 = L11_2.eventMouseButtonPressed
    
    function L14_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2.popup
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = L11_2
      L3_3 = {}
      L4_3 = TRSTR
      L5_3 = "skill."
      L6_3 = L10_2.id
      L7_3 = ".name"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L3_3.name = L4_3
      L4_3 = TRSTR
      L5_3 = "skill."
      L6_3 = L10_2.id
      L7_3 = ".descr"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L12_2(L13_2, L14_2)
  end
end

L13_1.fill_skills = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "stars"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = {}
  L3_2.width = 15
  L3_2.height = 15
  L4_2 = L3_2.width
  L4_2 = L4_2 * A1_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "left_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2.width
  L5_2 = L5_2 - L4_2
  L5_2 = L5_2 / 2
  L6_2 = 1
  L7_2 = A1_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = L2_2
    L10_2 = L2_2.createWidget
    L12_2 = "Widget"
    L13_2 = "nx_common_hero_star"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = L9_2 - 1
    L16_2 = L3_2.width
    L15_2 = L15_2 * L16_2
    L15_2 = L5_2 + L15_2
    L16_2 = 0
    L17_2 = L3_2.width
    L18_2 = L3_2.height
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2 = L15_2()
    L16_2 = "star_"
    L17_2 = L9_2
    L16_2 = L16_2 .. L17_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L10_2.inheritsPick = true
    L10_2.inheritsState = true
  end
end

L13_1.make_stars = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 0
  L3_2 = 1
  L4_2 = A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A1_2[L6_2]
    L7_2 = L7_2.item_count
    L2_2 = L2_2 + L7_2
  end
  L3_2 = L5_1.evolve_levels
  L3_2 = L3_2.by_id_sorted
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L8_2 = L8_2.summon_fragments
    if L2_2 < L8_2 then
      L8_2 = L7_2 - 1
      return L8_2
    end
  end
  L4_2 = #L3_2
  return L4_2
end

L13_1.calc_stars_for_pack = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = "window_show"
  L1_2.k1 = "gems_purchase"
  L3_2 = A0_2.action_name
  L1_2.k2 = L3_2
  L1_2[1] = L2_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "window"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.send_open_stat = L15_1
return L13_1
