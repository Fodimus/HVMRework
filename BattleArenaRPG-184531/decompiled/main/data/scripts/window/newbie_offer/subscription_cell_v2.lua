local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.item_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.icon"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.newbie_offer.subscription_cell"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L8_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.layout = "ui/newbie_offer/subscription_cell_v2.layout"
  L3_2 = A0_2
  L2_2 = A0_2.update_layout
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A0_2 then
    L2_2 = A0_2.daily_rewards
    if L2_2 then
      goto lbl_8
    end
  end
  L2_2 = nil
  do return L2_2 end
  ::lbl_8::
  L2_2 = ipairs
  L3_2 = A0_2.daily_rewards
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.type
    if L7_2 == A1_2 then
      return L6_2
    end
  end
  L2_2 = A0_2.daily_rewards
  L2_2 = L2_2[A1_2]
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L10_1
  L4_2 = A1_2
  L5_2 = L3_1.newbie_offer_reward
  L5_2 = L5_2.resource
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.amount
    if L4_2 then
      goto lbl_18
    end
    L4_2 = L3_2.count
    if L4_2 then
      goto lbl_18
    end
    L4_2 = 0
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = 0
  ::lbl_18::
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 1
  end
  L5_2 = L4_2 * L5_2
  if 0 < L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.findWidget
    L8_2 = "caption"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L1_1.int_to_string
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L8_2 = TRSTR
    L8_2 = L8_2.icon_gems
    L7_2 = L7_2 .. L8_2
    L6_2.caption = L7_2
  end
  return L5_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.visible = A1_2
  L2_2 = A0_2.Transform
  if L2_2 then
    L2_2 = A0_2.Thread
    if L2_2 then
      L2_2 = A0_2.Thread
      L3_2 = L2_2
      L2_2 = L2_2.Clear
      L2_2(L3_2)
      if A1_2 then
        L2_2 = L7_1.pulse_widget
        L3_2 = A0_2
        L4_2 = nil
        L5_2 = 1.16
        L6_2 = 1.4
        L2_2(L3_2, L4_2, L5_2, L6_2)
      end
    end
  end
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "elements_frame"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = L0_1.iif
  L6_2 = A1_2
  L7_2 = "purple_frame_passive"
  L8_2 = "purple_frame_active"
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.reward_taken
  if A1_2 <= L3_2 then
    L3_2 = "recieved"
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.daily_reward_available
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = "available"
    return L3_2
  end
  L3_2 = "tomorrow"
  return L3_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "description_timer"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "description_timer_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L6_1.timediff_tostring
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = A1_2
  L7_2 = 0
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2.caption = L4_2
  L2_2.visible = true
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "rewards_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "buy_container"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.visible = A1_2
  L2_2.enabled = A1_2
  L4_2 = not A1_2
  L3_2.visible = L4_2
  L4_2 = not A1_2
  L3_2.enabled = L4_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "rewards_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "reward_glow_layer"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "reward_hero_glow"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "reward_chest_glow"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/newbie_packs/yellow_glow.nxi"
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.image = L8_2
  L7_2.image = L8_2
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "reward_hero_item"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "reward_hero_amount"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L4_2
  L11_2 = L4_2.findWidget
  L13_2 = "reward_hero_check_green_icon"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L4_2
  L12_2 = L4_2.findWidget
  L14_2 = "reward_chest_item"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L4_2
  L13_2 = L4_2.findWidget
  L15_2 = "reward_chest_amount"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L4_2
  L14_2 = L4_2.findWidget
  L16_2 = "reward_chest_check_green_icon"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L10_1
  L16_2 = A1_2
  L17_2 = L3_1.newbie_offer_reward
  L17_2 = L17_2.action_quantum
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L10_1
  L17_2 = A1_2
  L18_2 = L3_1.newbie_offer_reward
  L18_2 = L18_2.chest
  L16_2 = L16_2(L17_2, L18_2)
  if L15_2 then
    L17_2 = L15_2.amount
    if not L17_2 then
      L17_2 = 0
    end
    L15_2.amount = 0
    L18_2 = L2_1.fill_layout
    L19_2 = L9_2
    L20_2 = L15_2
    L21_2 = A2_2
    L18_2(L19_2, L20_2, L21_2)
    L15_2.amount = L17_2
    L9_2.visible = true
    L10_2.visible = true
    L18_2 = "x"
    L19_2 = L17_2
    L18_2 = L18_2 .. L19_2
    L10_2.caption = L18_2
    L19_2 = L10_2
    L18_2 = L10_2.setProperty
    L20_2 = "TextOutlineColour"
    if A2_2 then
      L21_2 = "#38270a"
      if L21_2 then
        goto lbl_75
      end
    end
    L21_2 = "#000000"
    ::lbl_75::
    L18_2(L19_2, L20_2, L21_2)
  else
    L9_2.visible = false
    L10_2.visible = false
  end
  L17_2 = A2_2 or L17_2
  if A2_2 then
    L17_2 = L9_2.visible
  end
  L11_2.visible = L17_2
  L17_2 = L12_1
  L18_2 = L6_2
  L19_2 = A3_2 or L19_2
  if A3_2 then
    L19_2 = L9_2.visible
  end
  L17_2(L18_2, L19_2)
  if L16_2 then
    L17_2 = L4_1.chest_types
    L17_2 = L17_2.by_type
    L18_2 = L16_2.subtype
    L17_2 = L17_2[L18_2]
    if L17_2 then
      L17_2 = L4_1.chest_types
      L17_2 = L17_2.by_type
      L18_2 = L16_2.subtype
      L17_2 = L17_2[L18_2]
      L18_2 = "icon_chest_"
      L19_2 = L17_2.drop_line
      L18_2 = L18_2 .. L19_2
      L19_2 = images
      L19_2 = L19_2.icons
      L19_2 = L19_2[L18_2]
      L12_2.image = L19_2
      L19_2 = L0_1.iif
      L20_2 = A2_2
      L21_2 = "#777777"
      L22_2 = "#ffffff"
      L19_2 = L19_2(L20_2, L21_2, L22_2)
      L12_2.colour = L19_2
      L12_2.visible = true
      L13_2.visible = true
      L19_2 = "x"
      L20_2 = L16_2.amount
      if not L20_2 then
        L20_2 = 0
      end
      L19_2 = L19_2 .. L20_2
      L13_2.caption = L19_2
      L20_2 = L13_2
      L19_2 = L13_2.setProperty
      L21_2 = "TextOutlineColour"
      if A2_2 then
        L22_2 = "#38270a"
        if L22_2 then
          goto lbl_131
        end
      end
      L22_2 = "#000000"
      ::lbl_131::
      L19_2(L20_2, L21_2, L22_2)
  end
  else
    L12_2.visible = false
    L13_2.visible = false
  end
  L17_2 = A2_2 or L17_2
  if A2_2 then
    L17_2 = L12_2.visible
  end
  L14_2.visible = L17_2
  L17_2 = L12_1
  L18_2 = L7_2
  L19_2 = A3_2 or L19_2
  if A3_2 then
    L19_2 = L12_2.visible
  end
  L17_2(L18_2, L19_2)
end

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "description"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "description_timer"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "rewards_left"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "rewards_left_progress"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "rewards_panel"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.findWidget
  L12_2 = "get_reward"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A0_2
  L11_2 = A0_2.findWidget
  L13_2 = "rewards_daily_text"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.findWidget
  L14_2 = "card_icon"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A1_2.reward_taken
  L14_2 = A3_2 > L13_2
  L15_2 = A2_2 == "recieved"
  L16_2 = math
  L16_2 = L16_2.min
  L17_2 = L13_2 + 1
  L18_2 = A3_2
  L16_2 = L16_2(L17_2, L18_2)
  L18_2 = A0_2
  L17_2 = A0_2.findWidget
  L19_2 = "caption_check_green_icon"
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = L9_2
  L18_2 = L9_2.changeWidgetSkin
  L20_2 = L0_1.iif
  L21_2 = L15_2
  L22_2 = "panel_line_purple_fill"
  L23_2 = "panel_line_active_purple"
  L20_2, L21_2, L22_2, L23_2, L24_2 = L20_2(L21_2, L22_2, L23_2)
  L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L6_2.visible = false
  if A2_2 == "available" then
    L18_2 = string
    L18_2 = L18_2.format
    L19_2 = "%d/%d"
    L20_2 = math
    L20_2 = L20_2.min
    L21_2 = L13_2 + 1
    L22_2 = A3_2
    L20_2 = L20_2(L21_2, L22_2)
    L21_2 = A3_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L5_2.caption = L18_2
  elseif A2_2 == "tomorrow" then
    L18_2 = L15_1
    L19_2 = A0_2
    L21_2 = A1_2
    L20_2 = A1_2.daily_reward_available_in
    L22_2 = A4_2
    L20_2, L21_2, L22_2, L23_2, L24_2 = L20_2(L21_2, L22_2)
    L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  else
    L18_2 = TRSTR
    L18_2 = L18_2["newbie_subscription.all_got_desc"]
    L5_2.caption = L18_2
  end
  L19_2 = L10_2
  L18_2 = L10_2.changeWidgetSkin
  L20_2 = L0_1.iif
  L21_2 = A2_2 == "available"
  L22_2 = "nx_common_green_button"
  L23_2 = "nx_common_gold_button"
  L20_2, L21_2, L22_2, L23_2, L24_2 = L20_2(L21_2, L22_2, L23_2)
  L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L18_2 = TRSTR
  L18_2 = L18_2["month_bonus_chest.get"]
  L10_2.caption = L18_2
  L10_2.visible = L14_2
  L18_2 = A2_2 == "available"
  L10_2.enabled = L18_2
  if L15_2 then
    L18_2 = TRSTR
    L18_2 = L18_2["newbie_offer.daily_reward_collected"]
    L11_2.caption = L18_2
  else
    L18_2 = L0_1.format
    L19_2 = {}
    L20_2 = TRSTR
    L20_2 = L20_2["newbie_offer.daily_reward"]
    L19_2.day = L16_2
    L19_2[1] = L20_2
    L18_2 = L18_2(L19_2)
    L11_2.caption = L18_2
  end
  L18_2 = L0_1.iif
  L19_2 = L15_2
  L20_2 = "#777777"
  L21_2 = "#ffffff"
  L18_2 = L18_2(L19_2, L20_2, L21_2)
  L12_2.colour = L18_2
  L7_2.visible = L15_2
  L18_2 = A2_2 == "available"
  L5_2.visible = L18_2
  if L15_2 then
    L18_2 = TRSTR
    L18_2 = L18_2["newbie_subscription.reward_recieved"]
    L7_2.caption = L18_2
    L18_2 = string
    L18_2 = L18_2.format
    L19_2 = "%d/%d"
    L20_2 = A3_2
    L21_2 = A3_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L8_2.caption = L18_2
    L8_2.visible = true
  else
    L18_2 = TRSTR
    L18_2 = L18_2["newbie_subscription.all_got_desc"]
    L7_2.caption = L18_2
    L8_2.visible = false
  end
  L19_2 = L7_2
  L18_2 = L7_2.setProperty
  L20_2 = "TextColour"
  L21_2 = L0_1.iif
  L22_2 = L15_2
  L23_2 = "#777777"
  L24_2 = "#ffea70"
  L21_2, L22_2, L23_2, L24_2 = L21_2(L22_2, L23_2, L24_2)
  L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L17_2.visible = L15_2
  L18_2 = L13_1
  L19_2 = A0_2
  L20_2 = L15_2
  L18_2(L19_2, L20_2)
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = L4_1.newbie_subscription
  L2_2 = L2_2.by_id
  L3_2 = A1_2.offer_id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.day_count
  L3_2 = L11_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 <= 0 then
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "caption"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["newbie_offer.future_reward"]
    L6_2.amount = L2_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["vip_shop.base_gems_format_short"]
  L7_2 = A1_2.donate
  L7_2 = L7_2.vip_points
  L5_2.points = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "buy_btn"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "card_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/purchase_icons/"
  L10_2 = A1_2.card_icon
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "buy_rewards_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "buy_description"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "buy_daily_text"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L10_1
  L11_2 = A1_2
  L12_2 = L3_1.newbie_offer_reward
  L12_2 = L12_2.resource
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L11_2 = L10_2.amount
    if L11_2 then
      goto lbl_68
    end
  end
  L11_2 = 0
  ::lbl_68::
  L12_2 = L1_1.int_to_string
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L13_2 = TRSTR
  L13_2 = L13_2.icon_gems
  L12_2 = L12_2 .. L13_2
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["newbie_offer.daily_reward_desc"]
  L14_2.count = L12_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L9_2.caption = L13_2
  L13_2 = A1_2.donate
  L13_2 = L13_2.localized_price
  L5_2.caption = L13_2
  L8_2.caption = L4_2
  L13_2 = L13_1
  L14_2 = A0_2
  L15_2 = false
  L13_2(L14_2, L15_2)
  L6_2.visible = true
  L6_2.colour = "#ffffff"
  L14_2 = A0_2
  L13_2 = A0_2.findWidget
  L15_2 = "caption_check_green_icon"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.visible = false
  L14_2 = A1_2.daily_rewards
  if L14_2 then
    L14_2 = L10_1
    L15_2 = A1_2
    L16_2 = L3_1.newbie_offer_reward
    L16_2 = L16_2.action_quantum
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L10_1
    L16_2 = A1_2
    L17_2 = L3_1.newbie_offer_reward
    L17_2 = L17_2.chest
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = A1_2.item
    if L14_2 then
      L17_2 = L14_2.amount
      if L17_2 then
        goto lbl_116
      end
    end
    L17_2 = 0
    ::lbl_116::
    L17_2 = L17_2 * L2_2
    L16_2.amount = L17_2
    L17_2 = A0_2
    L16_2 = A0_2.findWidget
    L18_2 = "hero_container"
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L2_1.fill_layout
    L18_2 = L16_2
    L19_2 = A1_2.item
    L17_2(L18_2, L19_2)
    L18_2 = L16_2
    L17_2 = L16_2.findSkinWidget
    L19_2 = "x_value"
    L17_2 = L17_2(L18_2, L19_2)
    L19_2 = L17_2
    L18_2 = L17_2.setProperty
    L20_2 = "FontName"
    L21_2 = "ng_main_11_ol"
    L18_2(L19_2, L20_2, L21_2)
    L19_2 = L7_2
    L18_2 = L7_2.findWidget
    L20_2 = "buy_reward_chest_item"
    L18_2 = L18_2(L19_2, L20_2)
    L20_2 = L7_2
    L19_2 = L7_2.findWidget
    L21_2 = "buy_reward_chest_amount"
    L19_2 = L19_2(L20_2, L21_2)
    if L15_2 then
      L20_2 = L4_1.chest_types
      L20_2 = L20_2.by_type
      L21_2 = L15_2.subtype
      L20_2 = L20_2[L21_2]
      if L20_2 then
        L20_2 = L4_1.chest_types
        L20_2 = L20_2.by_type
        L21_2 = L15_2.subtype
        L20_2 = L20_2[L21_2]
        L21_2 = "icon_chest_"
        L22_2 = L20_2.drop_line
        L21_2 = L21_2 .. L22_2
        L22_2 = images
        L22_2 = L22_2.icons
        L22_2 = L22_2[L21_2]
        L18_2.image = L22_2
        L18_2.visible = true
        L22_2 = "x"
        L23_2 = L15_2.amount
        if not L23_2 then
          L23_2 = 0
        end
        L23_2 = L23_2 * L2_2
        L22_2 = L22_2 .. L23_2
        L19_2.caption = L22_2
        L19_2.visible = true
    end
    else
      L18_2.visible = false
      L19_2.visible = false
    end
  end
  L14_2 = L9_1.fill_stars
  L15_2 = A0_2
  L16_2 = A1_2.offer_id
  L14_2(L15_2, L16_2)
  L14_2 = L16_1
  L15_2 = A0_2
  L16_2 = false
  L14_2(L15_2, L16_2)
end

L9_1.fill_layout_buy = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.newbie_subscriptions
  L3_2 = A1_2.offer_id
  L2_2 = L2_2[L3_2]
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.newbie_subscription
  L4_2 = L4_2.by_id
  L5_2 = A1_2.offer_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.day_count
  L5_2 = L14_1
  L6_2 = L2_2
  L7_2 = L4_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A1_2.status = L5_2
  L5_2 = A1_2.status
  L6_2 = L5_2 == "recieved"
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "card_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/purchase_icons/"
  L11_2 = A1_2.card_icon
  L12_2 = ".nxi"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L8_2 = L11_1
  L9_2 = A0_2
  L10_2 = A1_2
  L11_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 <= 0 then
    L10_2 = A0_2
    L9_2 = A0_2.findWidget
    L11_2 = "caption"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L13_2 = "newbie_subscription.reward_"
    L14_2 = L5_2
    L13_2 = L13_2 .. L14_2
    L12_2 = L12_2[L13_2]
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L9_2.caption = L10_2
  end
  L9_2 = A1_2.daily_rewards
  if L9_2 then
    L9_2 = L17_1
    L10_2 = A0_2
    L11_2 = A1_2
    L12_2 = L6_2
    L13_2 = L5_2 == "available"
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L9_2 = L18_1
  L10_2 = A0_2
  L11_2 = L2_2
  L12_2 = L5_2
  L13_2 = L4_2
  L14_2 = L3_2
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L16_1
  L10_2 = A0_2
  L11_2 = true
  L9_2(L10_2, L11_2)
end

L9_1.fill_layout_reward = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.newbie_subscriptions
  L3_2 = A1_2.offer_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.was_bought
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.newbie_subscription
  L4_2 = L4_2.by_id
  L5_2 = A1_2.offer_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.day_count
  L5_2 = L14_1
  L6_2 = L2_2
  L7_2 = L4_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A1_2.status
  if L5_2 ~= L6_2 then
    L6_2 = L9_1.fill_layout_reward
    L7_2 = A0_2
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  else
    L6_2 = A1_2.status
    if L6_2 == "tomorrow" then
      L7_2 = L2_2
      L6_2 = L2_2.daily_reward_available_in
      L8_2 = L3_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L15_1
      L8_2 = A0_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L9_1.update = L19_1
return L9_1
