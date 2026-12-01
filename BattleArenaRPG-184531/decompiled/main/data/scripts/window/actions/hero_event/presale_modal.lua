local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L10_1 = "window.season_battle.reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.defs"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.resource_drop_label"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.actions"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.money_get"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = require
L17_1 = "ui.modal_base"
L16_1, L17_1 = L16_1(L17_1)
L15_1 = L15_1(L16_1, L17_1)
L15_1.name = "hero_event_presale_window"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_event/presale_window.layout"
  A0_2.action_name = "hero_event_presale"
  A0_2.time = 0
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L15_1.baseclass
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
  L2_2 = L2_2.presale_reskin
  A0_2._reskin = L2_2
  A0_2.icon_reskin = ""
  L2_2 = A0_2._reskin
  if L2_2 ~= "common" then
    L2_2 = "_"
    L3_2 = A0_2._reskin
    L2_2 = L2_2 .. L3_2
    A0_2.icon_reskin = L2_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "attack_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.setUserString
  L6_2 = "icon"
  L7_2 = "icons.currency."
  L8_2 = "he_attack"
  L9_2 = A0_2.icon_reskin
  L7_2 = L7_2 .. L8_2 .. L9_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L12_1
  L5_2 = L2_2
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.he_attack_label = L4_2
  L4_2 = L13_1.configure_he_attack_presale_label
  L5_2 = A0_2.he_attack_label
  L6_2 = A0_2.action_info
  L6_2 = L6_2.season_id
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wnd_caption_root"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2.width
  L6_2 = L6_2 * 0.5
  L7_2 = L4_2.height
  L7_2 = L7_2 * 0.5
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Origin = L5_2
  L5_2 = L4_2.Transform
  L5_2.Scale = 1.8
  L7_2 = A0_2
  L6_2 = A0_2.update_time
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.setup_window
  L6_2(L7_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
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

L15_1.update_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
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

L15_1.on_show_modal = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.action_info
  L1_2 = L1_2.action_data
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2.donate_id
  A0_2._donate_id = L2_2
  L2_2 = L11_1.donate
  L2_2 = L2_2.by_id
  L3_2 = A0_2._donate_id
  L2_2 = L2_2[L3_2]
  A0_2._donate_def = L2_2
  L2_2 = A0_2._donate_def
  if L2_2 then
    L2_2 = A0_2._donate_def
    L2_2 = L2_2.sale
    A0_2.benefit = L2_2
    L2_2 = {}
    L2_2.pack_id = 1
    L3_2 = L1_2.rewards
    L2_2.rewards = L3_2
    L3_2 = A0_2._donate_id
    L2_2.donate_id = L3_2
    L3_2 = A0_2._donate_def
    L2_2.donate_def = L3_2
    A0_2.pack = L2_2
  end
end

L15_1.fill_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["action.hero_event_presale.title_top"]
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "wnd_descr"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["action.hero_event_presale.wnd_text"]
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pack_1"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.load_pack_widget
    L6_2 = L3_2
    L7_2 = A0_2.pack
    L4_2(L5_2, L6_2, L7_2)
  end
end

L15_1.setup_window = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bg_art"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/hero_event/"
  L8_2 = A0_2._reskin
  L9_2 = "/hero_event_presale_bg.nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/hero_event/"
  L7_2 = A0_2._reskin
  L8_2 = "/hero_event_presale_pack.nxi"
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
  L8_2 = A2_2.donate_id
  if L8_2 and L7_2 then
    L7_2.visible = true
    L8_2 = L4_1
    L9_2 = L8_2
    L8_2 = L8_2.get_localized_price
    L10_2 = A0_2._donate_def
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = "buy_bnt"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.caption = L8_2
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "vip_points"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["vip_shop.base_gems_format"]
    L14_2 = A0_2._donate_def
    L14_2 = L14_2.vip_points
    L12_2.points = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "rewards_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = ipairs
  L10_2 = A2_2.rewards
  L10_2 = L10_2.by_num_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.type
    L15_2 = L5_1.extra_reward_type
    L15_2 = L15_2.he_attack
    if L14_2 == L15_2 then
      L15_2 = L8_2
      L14_2 = L8_2.findWidget
      L16_2 = "element_icon"
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = L8_2
      L15_2 = L8_2.findWidget
      L17_2 = "element_value"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = images
      L16_2 = L16_2.icons
      L16_2 = L16_2.currency
      L17_2 = "he_attack_big"
      L18_2 = A0_2.icon_reskin
      L17_2 = L17_2 .. L18_2
      L16_2 = L16_2[L17_2]
      L14_2.image = L16_2
      L16_2 = "x"
      L17_2 = L13_2.amount
      L16_2 = L16_2 .. L17_2
      L15_2.caption = L16_2
      L17_2 = L14_2
      L16_2 = L14_2.eventMouseButtonPressed
      
      function L18_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = {}
        L1_3.color = "#ffffff"
        L2_3 = TRSTR
        L2_3 = L2_3.attackpoints
        L1_3.title = L2_3
        L2_3 = "#0fe7ff"
        L3_3 = TRSTR
        L3_3 = L3_3["action.festive_event_presale.popup_descr"]
        L2_3 = L2_3 .. L3_3
        L1_3.status = L2_3
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.show_he_popup
        L4_3 = A0_3
        L5_3 = L1_3
        L2_3(L3_3, L4_3, L5_3)
      end
      
      L16_2(L17_2, L18_2)
    else
      L14_2 = L13_2.type
      L15_2 = L5_1.reward_type
      L15_2 = L15_2.gems
      if L14_2 == L15_2 then
        L14_2 = L1_1.instance
        L14_2 = L14_2.model
        L14_2 = L14_2.user
        L15_2 = L14_2
        L14_2 = L14_2.get_vip_bonus_gems
        L16_2 = L13_2.amount
        L14_2 = L14_2(L15_2, L16_2)
        L16_2 = L8_2
        L15_2 = L8_2.findWidget
        L17_2 = "gems_icon"
        L15_2 = L15_2(L16_2, L17_2)
        L17_2 = L8_2
        L16_2 = L8_2.findWidget
        L18_2 = "gems_value"
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = application
        L17_2 = L17_2.resources
        L18_2 = L17_2
        L17_2 = L17_2.GetDelayedImage
        L19_2 = "gamedata/art/actions/action_gems.nxi"
        L17_2 = L17_2(L18_2, L19_2)
        L15_2.image = L17_2
        L17_2 = "x"
        L18_2 = L7_1.int_to_string
        L19_2 = L14_2
        L18_2 = L18_2(L19_2)
        L17_2 = L17_2 .. L18_2
        L16_2.caption = L17_2
        L18_2 = L15_2
        L17_2 = L15_2.eventMouseButtonPressed
        
        function L19_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = {}
          L1_3.color = "#ffffff"
          L2_3 = TRSTR
          L2_3 = L2_3.gems
          L1_3.title = L2_3
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.show_he_popup
          L4_3 = A0_3
          L5_3 = L1_3
          L2_3(L3_3, L4_3, L5_3)
        end
        
        L17_2(L18_2, L19_2)
        L18_2 = L15_2
        L17_2 = L15_2.setUserString
        L19_2 = "create_fireworks"
        L20_2 = "gems"
        L17_2(L18_2, L19_2, L20_2)
        L18_2 = L15_2
        L17_2 = L15_2.setUserString
        L19_2 = "item_amount"
        L20_2 = L14_2
        L17_2(L18_2, L19_2, L20_2)
      end
    end
  end
  L10_2 = A0_2
  L9_2 = A0_2.update_pack_widget
  L9_2(L10_2)
end

L15_1.load_pack_widget = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.pack
  L2_2 = L1_1.instance
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pack_1"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "donate_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.hero_event
  L7_2 = L5_2
  L6_2 = L5_2.can_buy_presale
  L8_2 = A0_2.action_info
  L8_2 = L8_2.season_id
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_2.donate_id
  if L7_2 and L4_2 then
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "buy_bnt"
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L4_2
    L8_2 = L4_2.findWidget
    L10_2 = "buyed"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.visible = L6_2
    L9_2 = not L6_2
    L8_2.visible = L9_2
  end
end

L15_1.update_pack_widget = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_pack_widget
  L1_2(L2_2)
end

L15_1.update_window = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.he_popup
  if L1_2 then
    L1_2 = A0_2.he_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.he_attack_label
  if L1_2 then
    L1_2 = A0_2.he_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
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

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  L1_2 = A0_2.pack
  if L1_2 then
    L2_2 = L1_2.donate_id
    if L2_2 then
      goto lbl_12
    end
  end
  do return end
  ::lbl_12::
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L4_2 = A0_2.action_name
  L4_2 = L8_1[L4_2]
  L6_2 = L4_2
  L5_2 = L4_2.get
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
    return
  end
  L7_2 = L3_2
  L6_2 = L3_2.can_buy_presale
  L8_2 = L5_2.season_id
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L8_2 = A0_2
    L7_2 = A0_2.update_window
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.start_thread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    A0_2.lock_close = true
    L0_3 = A0_2._donate_def
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "pack_1"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L6_1.purchas_item_select
    L3_3 = L0_3
    L4_3 = A0_2
    L5_3 = L1_3
    L6_3 = true
    L2_3(L3_3, L4_3, L5_3, L6_3)
    A0_2.lock_close = false
    L2_3 = L4_2
    L3_3 = L2_3
    L2_3 = L2_3.get
    L2_3 = L2_3(L3_3)
    A0_2.action_info = L2_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.fill_data
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.setup_window
    L2_3(L3_3)
  end
  
  L7_2(L8_2, L9_2)
end

L15_1.on_buy_bnt_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.drop_rewards
  L8_2 = L6_2
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L7_2 = A2_2.get_locker
  L9_2 = "he_attack"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A0_2.he_attack_label
    if L8_2 then
      L9_2 = L6_2
      L8_2 = L6_2.findWidget
      L10_2 = "element_icon"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L14_1.create_fireworks
      L10_2 = {}
      L11_2 = {}
      L12_2 = L8_2.absolutePosition
      L12_2 = L12_2.left
      L13_2 = L8_2.width
      L13_2 = L13_2 * 0.5
      L12_2 = L12_2 + L13_2
      L13_2 = L8_2.absolutePosition
      L13_2 = L13_2.top
      L14_2 = L8_2.height
      L14_2 = L14_2 * 0.5
      L13_2 = L13_2 + L14_2
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L10_2.start_pos = L11_2
      L11_2 = images
      L11_2 = L11_2.icons
      L11_2 = L11_2.currency
      L12_2 = "he_attack_big"
      L13_2 = A0_2.icon_reskin
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L10_2.icon = L11_2
      L10_2.modal = A0_2
      L11_2 = A0_2.he_attack_label
      L10_2.to_label = L11_2
      L10_2.locker = L7_2
      L12_2 = L7_2
      L11_2 = L7_2.get_diff
      L11_2 = L11_2(L12_2)
      L10_2.count = L11_2
      L9_2(L10_2)
      L10_2 = A2_2
      L9_2 = A2_2.remove_locker
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
  end
  else
    L9_2 = A2_2
    L8_2 = A2_2.free
    L8_2(L9_2)
  end
end

L15_1.drop_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.he_popup
  if not L3_2 then
    L3_2 = L9_1
    L4_2 = A0_2.root
    L5_2 = nil
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.he_popup = L3_2
  end
  L3_2 = A0_2.he_popup
  L4_2 = L3_2
  L3_2 = L3_2.update_info
  L5_2 = A2_2
  L6_2 = nil
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.he_popup
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L15_1.show_he_popup = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_window
  L2_2(L3_2)
end

L15_1.process_events = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_wnd_root_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.notification_popup
  if not L2_2 then
    L2_2 = L10_1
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

L15_1.on_attack_panel_MouseButtonClick = L16_1
return L15_1
