local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_shop_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.actions.special_actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.season_battle.reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.defs"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = require
L15_1 = "ui.modal_base"
L14_1, L15_1 = L14_1(L15_1)
L13_1 = L13_1(L14_1, L15_1)
L13_1.name = "festive_presale_window"

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/guild/festive_event/presale_window.layout"
  A0_2.action_name = "festive_presale"
  A0_2.time = 0
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.action_name
  L1_2 = L8_1[L1_2]
  L3_2 = L1_2
  L2_2 = L1_2.get
  L2_2 = L2_2(L3_2)
  A0_2.action_info = L2_2
  L2_2 = A0_2.action_info
  L2_2 = L2_2.active
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L2_2 = A0_2._donate_def
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.action_info
  L2_2 = L2_2.def
  L2_2 = L2_2.reskin
  A0_2._reskin = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "wnd_caption_root"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L2_2.width
  L4_2 = L4_2 * 0.5
  L5_2 = L2_2.height
  L5_2 = L5_2 * 0.5
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.Origin = L3_2
  L3_2 = L2_2.Transform
  L3_2.Scale = 1.8
  L5_2 = A0_2
  L4_2 = A0_2.update_time
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_window
  L4_2(L5_2)
end

L13_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "event_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.action_info
  L2_2 = L2_2.event_start_at
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 - L3_2
  if L2_2 < 1 then
    L2_2 = 0
    A0_2.need_close = true
  end
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["action.festive_event_presale.event_timer"]
  L6_2 = L3_1.timediff_tostring
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L4_2.timer = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L1_2.caption = L3_2
end

L13_1.update_time = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.action_name
  L1_2 = L8_1[L1_2]
  L3_2 = L1_2
  L2_2 = L1_2.get
  L2_2 = L2_2(L3_2)
  A0_2.action_info = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_time
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_window
  L2_2(L3_2)
end

L13_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  A0_2.packs = L1_2
  L1_2 = A0_2.action_info
  L1_2 = L1_2.action_data
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2.donate_id
  A0_2._donate_id = L2_2
  L2_2 = L12_1.donate
  L2_2 = L2_2.by_id
  L3_2 = A0_2._donate_id
  L2_2 = L2_2[L3_2]
  A0_2._donate_def = L2_2
  L2_2 = A0_2._donate_def
  L2_2 = L2_2.sale
  A0_2.benefit = L2_2
  L2_2 = 1
  A0_2._free_pack = 2
  A0_2._donate_pack = L2_2
  L2_2 = 1
  L3_2 = 2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = {}
    L6_2.pack_id = L5_2
    L7_2 = L1_2.rewards
    L6_2.rewards = L7_2
    L7_2 = A0_2._donate_pack
    if L5_2 == L7_2 then
      L7_2 = A0_2._donate_id
      L6_2.donate_id = L7_2
      L7_2 = A0_2._donate_def
      L6_2.donate_def = L7_2
    end
    L7_2 = A0_2.packs
    L7_2[L5_2] = L6_2
  end
end

L13_1.fill_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["action.festive_event_presale.wnd_title"]
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "wnd_descr"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["action.festive_event_presale.wnd_text"]
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bg_art"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/festive_event/"
  L7_2 = A0_2._reskin
  L8_2 = "/presale_decor.nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "plus_art"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/actions/plus.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "lock"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/actions/lock.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "counter_image"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/festive_event/"
  L7_2 = A0_2._reskin
  L8_2 = "/elements_rnd.nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = ipairs
  L4_2 = A0_2.packs
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "pack_"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L10_2 = A0_2
      L9_2 = A0_2.load_pack_widget
      L11_2 = L8_2
      L12_2 = L7_2
      L13_2 = L6_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_counter
  L3_2(L4_2)
end

L13_1.setup_window = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "glow"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/actions/pet_sale_glow.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "pack_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/festive_event/"
  L7_2 = A0_2._reskin
  L8_2 = "/pack_2.nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "benefit_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "x_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.benefit
  L7_2 = "x"
  L8_2 = L6_2
  L7_2 = L7_2 .. L8_2
  L5_2.caption = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "benefit"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["newbie_offer.benefit"]
  L11_2 = L6_2 * 100
  L9_2.count = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "donate_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "free_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2.donate_id
  if L9_2 and L7_2 then
    L7_2.visible = true
    L9_2 = L4_1
    L10_2 = L9_2
    L9_2 = L9_2.get_localized_price
    L11_2 = A0_2._donate_def
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L7_2
    L10_2 = L7_2.findWidget
    L12_2 = "buy_bnt"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.caption = L9_2
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "vip_points"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L0_1.format
    L13_2 = {}
    L14_2 = TRSTR
    L14_2 = L14_2["vip_shop.base_gems_format"]
    L15_2 = A0_2._donate_def
    L15_2 = L15_2.vip_points
    L13_2.points = L15_2
    L13_2[1] = L14_2
    L12_2 = L12_2(L13_2)
    L11_2.caption = L12_2
  else
    L9_2 = A2_2.donate_id
    if not L9_2 and L8_2 then
      L8_2.visible = true
    end
  end
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "rewards_container"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = ipairs
  L11_2 = A2_2.rewards
  L11_2 = L11_2.by_num_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.type
    L16_2 = L5_1.extra_reward_type
    L16_2 = L16_2.festive_item
    if L15_2 == L16_2 then
      L16_2 = L9_2
      L15_2 = L9_2.findWidget
      L17_2 = "element_icon"
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = L9_2
      L16_2 = L9_2.findWidget
      L18_2 = "element_value"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = application
      L17_2 = L17_2.resources
      L18_2 = L17_2
      L17_2 = L17_2.GetDelayedImage
      L19_2 = "gamedata/art/festive_event/"
      L20_2 = A0_2._reskin
      L21_2 = "/elements_rnd.nxi"
      L19_2 = L19_2 .. L20_2 .. L21_2
      L17_2 = L17_2(L18_2, L19_2)
      L15_2.image = L17_2
      L17_2 = "x"
      L18_2 = L14_2.amount
      L17_2 = L17_2 .. L18_2
      L16_2.caption = L17_2
      L18_2 = L15_2
      L17_2 = L15_2.eventMouseButtonPressed
      
      function L19_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = {}
        L1_3.color = "#ffffff"
        L2_3 = TRSTR
        L3_3 = "festive.rnd_pack."
        L4_3 = A0_2._reskin
        L3_3 = L3_3 .. L4_3
        L2_3 = L2_3[L3_3]
        L1_3.title = L2_3
        L2_3 = TRSTR
        L3_3 = "festive_element.collect_all_elements."
        L4_3 = A0_2._reskin
        L3_3 = L3_3 .. L4_3
        L2_3 = L2_3[L3_3]
        L1_3.description = L2_3
        L2_3 = "#0fe7ff"
        L3_3 = TRSTR
        L3_3 = L3_3["action.festive_event_presale.popup_descr"]
        L2_3 = L2_3 .. L3_3
        L1_3.status = L2_3
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.show_festive_popup
        L4_3 = A0_3
        L5_3 = L1_3
        L2_3(L3_3, L4_3, L5_3)
      end
      
      L17_2(L18_2, L19_2)
    else
      L15_2 = L14_2.type
      L16_2 = L5_1.reward_type
      L16_2 = L16_2.gems
      if L15_2 == L16_2 then
        L15_2 = L1_1.instance
        L15_2 = L15_2.model
        L15_2 = L15_2.user
        L16_2 = L15_2
        L15_2 = L15_2.get_vip_bonus_gems
        L17_2 = L14_2.amount
        L15_2 = L15_2(L16_2, L17_2)
        L17_2 = L9_2
        L16_2 = L9_2.findWidget
        L18_2 = "gems_icon"
        L16_2 = L16_2(L17_2, L18_2)
        L18_2 = L9_2
        L17_2 = L9_2.findWidget
        L19_2 = "gems_value"
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = application
        L18_2 = L18_2.resources
        L19_2 = L18_2
        L18_2 = L18_2.GetDelayedImage
        L20_2 = "gamedata/art/actions/action_gems.nxi"
        L18_2 = L18_2(L19_2, L20_2)
        L16_2.image = L18_2
        L18_2 = "x"
        L19_2 = L7_1.int_to_string
        L20_2 = L15_2
        L19_2 = L19_2(L20_2)
        L18_2 = L18_2 .. L19_2
        L17_2.caption = L18_2
        L19_2 = L16_2
        L18_2 = L16_2.eventMouseButtonPressed
        
        function L20_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = {}
          L1_3.color = "#ffffff"
          L2_3 = TRSTR
          L2_3 = L2_3.gems
          L1_3.title = L2_3
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.show_festive_popup
          L4_3 = A0_3
          L5_3 = L1_3
          L2_3(L3_3, L4_3, L5_3)
        end
        
        L18_2(L19_2, L20_2)
        L19_2 = L16_2
        L18_2 = L16_2.setUserString
        L20_2 = "create_fireworks"
        L21_2 = "gems"
        L18_2(L19_2, L20_2, L21_2)
        L19_2 = L16_2
        L18_2 = L16_2.setUserString
        L20_2 = "item_amount"
        L21_2 = L15_2
        L18_2(L19_2, L20_2, L21_2)
      end
    end
  end
  L11_2 = A0_2
  L10_2 = A0_2.update_pack_widget
  L12_2 = A2_2.pack_id
  L10_2(L11_2, L12_2)
end

L13_1.load_pack_widget = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.packs
  L2_2 = L2_2[A1_2]
  L3_2 = L1_1.instance
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pack_"
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "donate_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "free_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.festive_event
  L9_2 = L7_2
  L8_2 = L7_2.can_buy_presale
  L10_2 = A0_2.action_info
  L10_2 = L10_2.season_id
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.can_take_free
  L11_2 = A0_2.action_info
  L11_2 = L11_2.season_id
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.donate_id
  if L10_2 and L5_2 then
    L11_2 = L5_2
    L10_2 = L5_2.findWidget
    L12_2 = "buy_bnt"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L5_2
    L11_2 = L5_2.findWidget
    L13_2 = "buyed"
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.visible = L8_2
    L12_2 = not L8_2
    L11_2.visible = L12_2
  else
    L10_2 = L2_2.donate_id
    if not L10_2 and L6_2 then
      L11_2 = L6_2
      L10_2 = L6_2.findWidget
      L12_2 = "get_bnt"
      L10_2 = L10_2(L11_2, L12_2)
      L12_2 = L6_2
      L11_2 = L6_2.findWidget
      L13_2 = "rewarded"
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L6_2
      L12_2 = L6_2.findWidget
      L14_2 = "lock"
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.visible = L8_2
      L13_2 = L9_2 or L13_2
      if not L9_2 then
        L13_2 = L8_2
      end
      L10_2.visible = L13_2
      L13_2 = not L9_2 and L13_2
      L11_2.visible = L13_2
    end
  end
end

L13_1.update_pack_widget = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.update_counter
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.packs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.update_pack_widget
    L8_2 = L5_2.pack_id
    L6_2(L7_2, L8_2)
  end
end

L13_1.update_window = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.festive_popup
  if L1_2 then
    L1_2 = A0_2.festive_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 <= L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_time
    L2_2(L3_2)
  end
  L2_2 = A0_2.need_close
  if L2_2 then
    L2_2 = A0_2.lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L13_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  L1_2 = A0_2._donate_pack
  L2_2 = A0_2.packs
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L3_2 = L2_2.donate_id
    if L3_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.festive_event
  L5_2 = A0_2.action_name
  L5_2 = L8_1[L5_2]
  L7_2 = L5_2
  L6_2 = L5_2.get
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.active
  if not L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.close
    L7_2(L8_2)
    return
  end
  L8_2 = L4_2
  L7_2 = L4_2.can_buy_presale
  L9_2 = L6_2.season_id
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.update_window
    L8_2(L9_2)
    return
  end
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    A0_2.lock_close = true
    L0_3 = A0_2._donate_def
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "pack_"
    L4_3 = L1_2
    L3_3 = L3_3 .. L4_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L6_1.purchas_item_select
    L3_3 = L0_3
    L4_3 = A0_2
    L5_3 = L1_3
    L6_3 = true
    L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_pack_widget
    L4_3 = L1_2
    L2_3(L3_3, L4_3)
    A0_2.lock_close = false
  end
  
  L8_2(L9_2, L10_2)
end

L13_1.on_buy_bnt_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  L1_2 = A0_2._free_pack
  L2_2 = A0_2.packs
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L3_2 = L2_2.donate_id
    if not L3_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.festive_event
  L5_2 = A0_2.action_name
  L5_2 = L8_1[L5_2]
  L7_2 = L5_2
  L6_2 = L5_2.get
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.can_buy_presale
  L9_2 = L6_2.season_id
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.on_buy_bnt_MouseButtonClick
    L8_2(L9_2)
    return
  end
  L9_2 = L4_2
  L8_2 = L4_2.can_take_free
  L10_2 = L6_2.season_id
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L10_2 = A0_2
    L9_2 = A0_2.update_window
    L9_2(L10_2)
    return
  end
  L10_2 = A0_2
  L9_2 = A0_2.start_thread
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    A0_2.lock_close = true
    L0_3 = L9_1.festive_take_presale_reward
    L1_3 = {}
    L0_3 = L0_3(L1_3)
    L1_3 = L3_2
    L2_3 = L1_3
    L1_3 = L1_3.execute_drop
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "pack_"
      L5_3 = L1_2
      L4_3 = L4_3 .. L5_3
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.drop_rewards
      L5_3 = L2_3
      L6_3 = L1_3
      L7_3 = nil
      L8_3 = nil
      L9_3 = L0_3
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      L3_3 = L5_2
      L4_3 = L3_3
      L3_3 = L3_3.get
      L3_3 = L3_3(L4_3)
      A0_2.action_info = L3_3
      L3_3 = A0_2._donate_id
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.fill_data
      L4_3(L5_3)
      L4_3 = A0_2._donate_id
      if L3_3 ~= L4_3 then
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.setup_window
        L4_3(L5_3)
      end
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_window
    L2_3(L3_3)
    A0_2.lock_close = false
  end
  
  L9_2(L10_2, L11_2)
end

L13_1.on_get_bnt_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = L2_1.drop_rewards
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "rewards_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
  L6_2 = A5_2.festive_items
  if L6_2 then
    L6_2 = require
    L7_2 = "window.guild.festive_event.elements_opening_modal"
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2
    L8_2 = A5_2.festive_items
    L9_2 = A2_2
    L10_2 = false
    L11_2 = A0_2._reskin
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L9_2 = L7_2
    L8_2 = L7_2.show
    L8_2(L9_2)
  end
end

L13_1.drop_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.festive_popup
  if not L3_2 then
    L3_2 = L10_1
    L4_2 = A0_2.root
    L5_2 = nil
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.festive_popup = L3_2
  end
  L3_2 = A0_2.festive_popup
  L4_2 = L3_2
  L3_2 = L3_2.update_info
  L5_2 = A2_2
  L6_2 = nil
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.festive_popup
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L13_1.show_festive_popup = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_window
  L2_2(L3_2)
end

L13_1.process_events = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_wnd_root_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = 0
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.festive_event
  L4_2 = L2_2
  L3_2 = L2_2.used_presale
  L5_2 = A0_2.action_info
  L5_2 = L5_2.season_id
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_all_elements_count
    L3_2 = L3_2(L4_2)
    L1_2 = L3_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "counter"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "x"
  L5_2 = L7_1.int_to_string
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
end

L13_1.update_counter = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.notification_popup
  if not L2_2 then
    L2_2 = L11_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/baloon_title.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.notification_popup = L2_2
  end
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["action.festive_event_presale.popup_descr"]
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.on_counter_panel_MouseButtonClick = L14_1
return L13_1
