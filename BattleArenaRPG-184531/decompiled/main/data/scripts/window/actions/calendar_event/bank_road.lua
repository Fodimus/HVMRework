local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.icon"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.vip.vip_shop_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.rewards_info_popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L12_1 = L12_1()
L13_1 = "winter"

function L14_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.window = A1_2
  A0_2.popup = A2_2
  L3_2 = {}
  A0_2.rewards = L3_2
end

L12_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_road
  L1_2(L2_2)
end

L12_1.fill = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.calendar_event
  L4_2 = L3_2
  L3_2 = L3_2.get_pass_to_buy
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.start_thread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      A0_2._lock_close = true
      L0_3 = L1_1.donate
      L0_3 = L0_3.by_id
      L1_3 = L3_2.donate_id
      L0_3 = L0_3[L1_3]
      L1_3 = L10_1.purchas_item_select
      L2_3 = L0_3
      L3_3 = A0_2
      L4_3 = nil
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_pass_button
        L1_3(L2_3)
      end
      A0_2._lock_close = nil
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
    end
    
    L4_2(L5_2, L6_2)
  end
end

L12_1.on_purchase = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.calendar_event
  L6_2 = L4_2
  L5_2 = L4_2.get_info
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L13_1
  L7_2 = L5_2.def
  if L7_2 then
    L7_2 = L5_2.def
    L7_2 = L7_2.reskin
    if L7_2 then
      L7_2 = L5_2.def
      L6_2 = L7_2.reskin
    end
  end
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "trophy_bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/actions/bg_"
  L11_2 = L6_2
  L12_2 = ".nxi"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "reward"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/actions/calendar_event_"
  L11_2 = L6_2
  L12_2 = "_pass_icon.nxi"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "reward_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L8_2.name = "/images/animations/legend_item_back.nxa"
  L8_2.scale = 0.4
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "reward_animation"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.object = nil
  L11_2 = A0_2
  L10_2 = A0_2.add_anim
  L12_2 = L7_2
  L13_2 = L8_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = A0_2
  L10_2 = A0_2.update_pass_button
  L10_2(L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.update_reward_road
  L10_2(L11_2)
end

L12_1.fill_road = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "pass_bnt"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.calendar_event
  L6_2 = L5_2
  L5_2 = L5_2.get_pass_to_buy
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = L2_2
    L6_2 = L2_2.changeWidgetSkin
    L8_2 = "nx_common_gold_button"
    L6_2(L7_2, L8_2)
    L6_2 = L4_1
    L7_2 = L6_2
    L6_2 = L6_2.get_localized_price
    L8_2 = L5_2.donate
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.caption = L6_2
  else
    L7_2 = L2_2
    L6_2 = L2_2.changeWidgetSkin
    L8_2 = "nx_common_gray_button"
    L6_2(L7_2, L8_2)
    L6_2 = TRSTR
    L6_2 = L6_2["collection.rewards"]
    L2_2.caption = L6_2
  end
end

L12_1.update_pass_button = L14_1
L14_1 = 30

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.calendar_event
  L6_2 = L4_2
  L5_2 = L4_2.get_pass_to_buy
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = L4_2
    L6_2 = L4_2.get_info
    L8_2 = L2_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = 1
    L8_2 = L6_2.active
    if L8_2 then
      L8_2 = ipairs
      L9_2 = L1_1.calendar_event_pass
      L9_2 = L9_2.by_donate_id_sorted
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L3_2.ds
        L13_2 = L13_2.donate
        L14_2 = L12_2.donate_id
        L13_2 = L13_2[L14_2]
        L13_2 = L13_2.last_purchased_at
        L14_2 = L6_2.start_at
        if L13_2 < L14_2 then
          L7_2 = L11_2
          break
        end
      end
    end
    L9_2 = L1_2
    L8_2 = L1_2.findWidget
    L10_2 = "header"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = TRSTR
    L10_2 = L10_2["calendar_event.pass_header"]
    L11_2 = {}
    L11_2.multi = 2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.caption = L9_2
    L9_2 = L1_2
    L8_2 = L1_2.findWidget
    L10_2 = "title"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = TRSTR
    L10_2 = "calendar_event."
    L11_2 = L7_2
    L12_2 = "pass_title"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L8_2.caption = L9_2
    L9_2 = L4_2
    L8_2 = L4_2.get_rewards
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      return
    end
    L10_2 = L1_2
    L9_2 = L1_2.findWidget
    L11_2 = "trophy_rewards"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.destroyAllChilds
    L10_2(L11_2)
    L10_2 = {}
    A0_2.rewards = L10_2
    L10_2 = L3_2.ds
    L10_2 = L10_2.donate
    L11_2 = L5_2.donate_id
    L10_2 = L10_2[L11_2]
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.rewards
    L13_2 = {}
    L13_2.string_type = "gems"
    L14_2 = L3_1.reward_type
    L14_2 = L14_2.gems
    L13_2.type = L14_2
    L14_2 = L10_2.def
    L14_2 = L14_2.gems
    L13_2.amount = L14_2
    L13_2.pass_index = L7_2
    L11_2(L12_2, L13_2)
    L11_2 = L13_1
    L12_2 = L6_2.def
    if L12_2 then
      L12_2 = L6_2.def
      L12_2 = L12_2.reskin
      if L12_2 then
        L12_2 = L6_2.def
        L11_2 = L12_2.reskin
      end
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.rewards
    L14_2 = {}
    L14_2.string_type = "day_restore"
    L15_2 = L5_2.days
    L14_2.amount = L15_2
    L15_2 = application
    L15_2 = L15_2.resources
    L16_2 = L15_2
    L15_2 = L15_2.GetDelayedImage
    L17_2 = "gamedata/art/actions/calendar_event_"
    L18_2 = L11_2
    L19_2 = "_days.nxi"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.icon = L15_2
    L14_2.pass_index = L7_2
    L12_2(L13_2, L14_2)
    L12_2 = {}
    L13_2 = 0
    L14_2 = pairs
    L15_2 = L8_2.by_id_sorted
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = 1
      L20_2 = L3_2.ds
      L20_2 = L20_2.calendar_event_rewards
      L21_2 = L20_2
      L20_2 = L20_2.get
      L22_2 = L18_2.id
      L20_2 = L20_2(L21_2, L22_2)
      L19_2 = L5_2.multiplicator
      L21_2 = L20_2.taken_multiplicator
      if L21_2 ~= 0 then
        L21_2 = L18_2.reward_amount
        L21_2 = L21_2 * L19_2
        if L21_2 then
          goto lbl_141
        end
      end
      L21_2 = 0
      ::lbl_141::
      L22_2 = L18_2.reward_type
      L22_2 = L12_2[L22_2]
      if L22_2 then
        L22_2 = ipairs
        L23_2 = A0_2.rewards
        L22_2, L23_2, L24_2 = L22_2(L23_2)
        for L25_2, L26_2 in L22_2, L23_2, L24_2 do
          L27_2 = L26_2.type
          L28_2 = L18_2.reward_type
          if L27_2 == L28_2 then
            L27_2 = L26_2.amount
            L27_2 = L27_2 + L21_2
            L26_2.amount = L27_2
          end
        end
      else
        L13_2 = L13_2 + 1
        L22_2 = {}
        L22_2.item_id = L13_2
        L23_2 = L3_1.extra_reward_type
        L23_2 = L23_2._tostring
        L24_2 = L18_2.reward_type
        L23_2 = L23_2[L24_2]
        L22_2.string_type = L23_2
        L23_2 = L18_2.reward_type
        L22_2.type = L23_2
        L23_2 = L18_2.reward_id
        L22_2.id = L23_2
        L22_2.amount = L21_2
        L23_2 = L18_2.reward_variants
        L22_2.variants = L23_2
        L23_2 = L18_2.reward_tag
        L22_2.tag = L23_2
        L22_2.pass_index = L7_2
        L23_2 = L22_2.type
        L12_2[L23_2] = L22_2
        L23_2 = table
        L23_2 = L23_2.insert
        L24_2 = A0_2.rewards
        L25_2 = L22_2
        L23_2(L24_2, L25_2)
      end
    end
    L14_2 = 0
    L15_2 = ipairs
    L16_2 = A0_2.rewards
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.amount
      if L20_2 ~= 0 then
        L14_2 = L14_2 + 1
      end
    end
    L15_2 = L9_2.size
    L15_2 = L15_2.width
    L15_2 = L15_2 / 2
    L16_2 = L14_1
    L17_2 = L14_2 / 2
    L16_2 = L16_2 * L17_2
    L15_2 = L15_2 - L16_2
    A0_2.rewards_start_pos = L15_2
    L16_2 = ipairs
    L17_2 = A0_2.rewards
    L16_2, L17_2, L18_2 = L16_2(L17_2)
    for L19_2, L20_2 in L16_2, L17_2, L18_2 do
      L21_2 = L20_2.amount
      if L21_2 ~= 0 then
        L22_2 = A0_2
        L21_2 = A0_2.fill_trophy_reward
        L23_2 = L9_2
        L24_2 = L20_2
        L25_2 = {}
        L26_2 = L15_2
        L27_2 = 0
        L25_2[1] = L26_2
        L25_2[2] = L27_2
        L21_2(L22_2, L23_2, L24_2, L25_2)
        L20_2.x_coord = L15_2
        L21_2 = L14_1
        L15_2 = L15_2 + L21_2
      end
    end
  end
end

L12_1.update_reward_road = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.createWidget
  L6_2 = "AnimatedWidget"
  L7_2 = "PanelEmpty"
  L8_2 = MyGUI
  L8_2 = L8_2.IntCoord
  L9_2 = 0
  L10_2 = 0
  L11_2 = 40
  L12_2 = 40
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = MyGUI
  L9_2 = L9_2.Align
  L9_2 = L9_2()
  L10_2 = ""
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = nil
  L6_2 = A2_2.amount
  L6_2 = L6_2 == 0
  L7_2 = A2_2.icon
  if L7_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.LayoutManager
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.loadLayout
    L9_2 = "ui/treasure/reward_item_small.layout"
    L10_2 = ""
    L11_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L5_2 = L7_2[1]
    L8_2 = L5_2
    L7_2 = L5_2.findWidget
    L9_2 = "reward_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.size
    L9_2 = {}
    L10_2 = L8_2.width
    L10_2 = L10_2 * 0.75
    L11_2 = L8_2.height
    L11_2 = L11_2 * 0.75
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2.size = L9_2
    L9_2 = A2_2.icon
    L7_2.image = L9_2
    L7_2.visible = true
    L10_2 = L5_2
    L9_2 = L5_2.findWidget
    L11_2 = "x_value"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = true
    L10_2 = {}
    L11_2 = -11
    L12_2 = 18
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.position = L10_2
  else
    L7_2 = L6_1.fill_event_reward
    L8_2 = L4_2
    L9_2 = A2_2
    L10_2 = {}
    L10_2.is_mini_30 = true
    L10_2.disabled = L6_2
    L10_2.hide_tick = true
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L5_2 = L7_2
  end
  if L6_2 then
    L7_2 = "#969696"
    if L7_2 then
      goto lbl_74
    end
  end
  L7_2 = ""
  ::lbl_74::
  if L5_2 then
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "x_value"
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.changeWidgetSkin
    L11_2 = "ng_label"
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.setProperty
    L11_2 = "FontName"
    L12_2 = "ng_main_8_ol"
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = L8_2
    L9_2 = L8_2.setProperty
    L11_2 = "TextOutlineColour"
    L12_2 = "#000000"
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = L8_2
    L9_2 = L8_2.setProperty
    L11_2 = "TextAlign"
    L12_2 = "Right Bottom"
    L9_2(L10_2, L11_2, L12_2)
    L8_2.visible = true
    L9_2 = L7_2
    L10_2 = "x"
    L11_2 = L5_1.int_to_string
    L12_2 = A2_2.amount
    L11_2 = L11_2(L12_2)
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2.caption = L9_2
  end
  if L4_2 then
    L4_2.position = A3_2
    L8_2 = L8_1.setup_button_click
    L9_2 = L4_2
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L4_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
  end
end

L12_1.fill_trophy_reward = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = A2_2.string_type
  if L4_2 ~= "day_restore" then
    L4_2 = L6_1.get_popup_reward_info
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
    L4_2 = A2_2.type
    L5_2 = L3_1.extra_reward_type
    L5_2 = L5_2.paragon_mana
    if L4_2 ~= L5_2 then
      L4_2 = A2_2.type
      L5_2 = L3_1.extra_reward_type
      L5_2 = L5_2.titan_soul_stone_rnd
      if L4_2 ~= L5_2 then
        L4_2 = A2_2.type
        L5_2 = L3_1.extra_reward_type
        L5_2 = L5_2.legend_titan_soul_stone_rnd
      end
    end
    if L4_2 == L5_2 then
      L4_2 = L11_1.get_reward_info
      L5_2 = A2_2
      L4_2 = L4_2(L5_2)
      L3_2 = L4_2
    end
  else
    L3_2.color = ""
    L4_2 = TRSTR
    L4_2 = L4_2["calendar_event.day_restore_name"]
    L3_2.title = L4_2
    L4_2 = L0_1.format
    L5_2 = TRSTR
    L5_2 = L5_2["calendar_event.day_restore_descr"]
    L6_2 = {}
    L7_2 = A2_2.amount
    L6_2.days = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.description = L4_2
  end
  L4_2 = A2_2.status
  if L4_2 ~= "taken" then
    L4_2 = A2_2.status
    if L4_2 ~= "can_take" then
      L4_2 = "#F2DB22"
      L5_2 = L0_1.format
      L6_2 = TRSTR
      L6_2 = L6_2["calendar_event.bank_reward_descr"]
      L7_2 = {}
      L8_2 = TRSTR
      L9_2 = "calendar_event."
      L10_2 = A2_2.pass_index
      L11_2 = "pass_title"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L8_2 = L8_2[L9_2]
      L7_2.name = L8_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2 = L4_2 .. L5_2
      L3_2.status = L4_2
    end
  end
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L12_1.show_popup = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A3_2.chests
  if L4_2 then
    L4_2 = A3_2.chests
    L4_2 = #L4_2
    if 0 < L4_2 then
      L4_2 = {}
      L5_2 = {}
      L6_2 = ipairs
      L7_2 = A3_2.chests
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L10_2.rewards
        L12_2 = {}
        L12_2.scale = 0.18
        L13_2 = L8_1.absolute_center
        L14_2 = A0_2.window
        L14_2 = L14_2.root
        L15_2 = L14_2
        L14_2 = L14_2.findWidget
        L16_2 = "trophy"
        L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L12_2.chest_pos = L13_2
        L13_2 = L10_2.type
        L12_2.type = L13_2
        L13_2 = L10_2.level
        L12_2.league = L13_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L4_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L5_2
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      end
      L7_2 = A0_2
      L6_2 = A0_2.multi_animate_open
      L8_2 = L5_2
      L9_2 = A2_2
      L10_2 = L4_2
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "trophy_rewards"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L8_1.drop_rewards
  L6_2 = L4_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L12_1.drop_rewards = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "trophy_rewards"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.absolutePosition
  L4_2 = 2
  L5_2 = L3_2.left
  L6_2 = A0_2.rewards
  if L6_2 then
    L6_2 = L3_2.left
    L7_2 = A0_2.rewards_start_pos
    L5_2 = L6_2 + L7_2
    L6_2 = 0
    L7_2 = false
    L8_2 = ipairs
    L9_2 = A0_2.rewards
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.amount
      if L13_2 ~= 0 then
        L13_2 = L12_2.type
        if L13_2 == A1_2 then
          L4_2 = L6_2
          break
        end
        L6_2 = L6_2 + 1
      end
      L13_2 = L12_2.amount
      if L13_2 == 0 then
        L13_2 = L12_2.type
        if L13_2 == A1_2 then
          L7_2 = true
          break
        end
      end
    end
    if L7_2 then
      L4_2 = L6_2
    end
  end
  L6_2 = {}
  L7_2 = L14_1
  L7_2 = L4_2 * L7_2
  L7_2 = L5_2 + L7_2
  L8_2 = L14_1
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L8_2 = L3_2.top
  L8_2 = L8_2 + 15
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  return L6_2
end

L12_1.get_reward_pos = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.offers_shop.multy_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L12_1.multi_animate_open = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.Clear
  L4_2(L5_2)
  L4_2 = A2_2.need_pulse
  if L4_2 then
    L4_2 = L9_1.pulse_widget
    L5_2 = L3_2
    L6_2 = nil
    L7_2 = 1.1
    L8_2 = 2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = A2_2.no_bliss
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "reward_animation"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.inheritsPick = true
    L5_2 = Sandbox
    L5_2 = L5_2.ContainerBlend
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.GetTransformModificator
    L6_2 = L6_2(L7_2)
    L7_2 = L4_2.width
    L8_2 = L4_2.height
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = L7_2 * 0.5
    L11_2 = L8_2 * 0.5
    L9_2 = L9_2(L10_2, L11_2)
    L6_2.Translate = L9_2
    L9_2 = L7_1.load_skeleton_animation
    L10_2 = {}
    L11_2 = A2_2.name
    L10_2.skelet = L11_2
    L11_2 = A2_2.scale
    L10_2.scale = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = L3_2.Thread
    L11_2 = L10_2
    L10_2 = L10_2.AddThread
    L12_2 = L9_2.controller
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = "Loop"
    L13_2 = true
    L10_2(L11_2, L12_2, L13_2)
    L4_2.object = L5_2
    L11_2 = L5_2
    L10_2 = L5_2.AddObject
    L12_2 = L9_2.container
    L10_2(L11_2, L12_2)
  end
end

L12_1.add_anim = L15_1
return L12_1
