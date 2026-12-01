local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.actions.story_event.pass_panel"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_info_popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L8_1
L10_1 = L10_1(L11_1)
L11_1 = {}
L12_1 = {}
L12_1.icon = "gamedata/art/bingo_titans/pass_coins.nxi"
L12_1.text = "bingo_titans.coins_reward"
L12_1.text_ad = "bingo_titans.coins_reward"
L13_1 = L3_1.bingo_titans_settings
L13_1 = L13_1.normal_pass_reward_coef
L12_1.value = L13_1
L13_1 = L3_1.bingo_titans_settings
L13_1 = L13_1.advanced_pass_reward_coef
L12_1.value_ad = L13_1
L11_1.coins = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/bingo_titans/bingo_chest_normal.nxi"
L12_1.text = "bingo_titans.chest_access"
L12_1.text_ad = "bingo_titans.pass_benefit.chest_coef"
L12_1.value = nil
L13_1 = L3_1.bingo_titans_settings
L13_1 = L13_1.advanced_chest_coef
L12_1.value_ad = L13_1
L11_1.chest = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L12_1.text_common = "military_missions.endless_bank_reward_descr"
L12_1.text = "military_missions.endless_bank_reward_descr"
L12_1.text_ad = "military_missions.endless_bank_multi_descr"
L13_1 = L3_1.bingo_titans_settings
L13_1 = L13_1.advanced_pass_endless_bank_multiplier
L12_1.value_ad = L13_1
L12_1.sign = "x"
L12_1.priority = 12
L11_1.endless_bank = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.layout = "ui/actions/bingo_titans/pass_info_panel.layout"
  A0_2._window = A1_2
  A0_2.pass = nil
  L3_2 = A0_2
  L2_2 = A0_2.load
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.hide
  L2_2(L3_2)
end

L10_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2.position = A1_2
end

L10_1.set_root_position = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_back"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advance_back"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.bingo_titans
  L6_2 = L3_1.bingo_titans_settings
  L6_2 = L6_2.pass_donate_id
  L7_2 = L3_1.bingo_titans_settings
  L7_2 = L7_2.advanced_pass_donate_id
  L9_2 = L5_2
  L8_2 = L5_2.has_pass
  L10_2 = L4_2
  L11_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L5_2
  L9_2 = L5_2.has_pass
  L11_2 = L4_2
  L12_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  if L9_2 then
    L11_2 = A0_2
    L10_2 = A0_2.hide
    L10_2(L11_2)
    return
  end
  L11_2 = A0_2
  L10_2 = A0_2.show
  L10_2(L11_2)
  L10_2 = L7_2 or L10_2
  if not L8_2 or not L7_2 then
    L10_2 = L6_2
  end
  L2_2.visible = L8_2
  L11_2 = not L8_2
  L1_2.visible = L11_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "common_light"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L1_2.visible
  L11_2.visible = L12_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "advance_light"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L2_2.visible
  L11_2.visible = L12_2
  L11_2 = A0_2.pass
  if L11_2 then
    L11_2 = A0_2.pass
    if L11_2 == L10_2 then
      return
    end
  end
  A0_2.pass = L10_2
  if L8_2 then
    L11_2 = "icon_pass_advanced"
    if L11_2 then
      goto lbl_68
    end
  end
  L11_2 = "icon_pass_gold"
  ::lbl_68::
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "pass_icon"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L5_2
  L13_2 = L5_2.get_info
  L15_2 = L4_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.reskin
  if not L13_2 then
    L13_2 = "default"
  end
  L14_2 = application
  L14_2 = L14_2.resources
  L15_2 = L14_2
  L14_2 = L14_2.GetDelayedImage
  L16_2 = "gamedata/art/bingo_titans/"
  L17_2 = L13_2
  L18_2 = "/"
  L19_2 = L11_2
  L20_2 = ".nxi"
  L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2
  L14_2 = L14_2(L15_2, L16_2)
  L12_2.image = L14_2
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "title"
  L14_2 = L14_2(L15_2, L16_2)
  if L8_2 then
    L15_2 = TRSTR
    L15_2 = L15_2["bingo_titans.advanced_pass_name"]
    if L15_2 then
      goto lbl_102
    end
  end
  L15_2 = TRSTR
  L15_2 = L15_2["bingo_titans.common_pass_name"]
  ::lbl_102::
  L14_2.caption = L15_2
  if L8_2 then
    L15_2 = "#ffea70"
    if L15_2 then
      goto lbl_109
    end
  end
  L15_2 = "#ffffff"
  ::lbl_109::
  L17_2 = L14_2
  L16_2 = L14_2.setProperty
  L18_2 = "TextColour"
  L19_2 = L15_2
  L16_2(L17_2, L18_2, L19_2)
  L16_2 = L3_1.donate
  L16_2 = L16_2.by_id
  L16_2 = L16_2[L10_2]
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "activate"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = L4_1
  L19_2 = L18_2
  L18_2 = L18_2.get_localized_price
  L20_2 = L16_2
  L18_2 = L18_2(L19_2, L20_2)
  L17_2.caption = L18_2
  L18_2 = L5_1.setup_button_click
  L19_2 = L17_2
  
  function L20_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.is_buy_available
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.buy_pass
      L2_3 = A0_2.root
      L3_3 = L10_2
      L0_3(L1_3, L2_3, L3_3)
    end
  end
  
  L18_2(L19_2, L20_2)
  L18_2 = A0_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "rewards_container"
  L18_2 = L18_2(L19_2, L20_2)
  L20_2 = L18_2
  L19_2 = L18_2.destroyAllChilds
  L19_2(L20_2)
  L19_2 = 0
  L20_2 = {}
  L22_2 = A0_2
  L21_2 = A0_2.gem_reward
  L23_2 = L10_2
  L21_2 = L21_2(L22_2, L23_2)
  if L21_2 and 0 < L21_2 then
    L22_2 = A0_2.root
    L23_2 = L22_2
    L22_2 = L22_2.findWidget
    L24_2 = "vip_text"
    L22_2 = L22_2(L23_2, L24_2)
    if L22_2 then
      L23_2 = L0_1.format
      L24_2 = {}
      L25_2 = TRSTR
      L25_2 = L25_2["vip_shop.base_gems_format"]
      L26_2 = L7_1.int_to_string
      L27_2 = L16_2.vip_points
      L26_2 = L26_2(L27_2)
      L24_2.points = L26_2
      L24_2[1] = L25_2
      L23_2 = L23_2(L24_2)
      L22_2.caption = L23_2
    end
    L24_2 = L18_2
    L23_2 = L18_2.createWidget
    L25_2 = "TextWidget"
    L26_2 = "nx_label_h3"
    L27_2 = MyGUI
    L27_2 = L27_2.IntCoord
    L28_2 = 12
    L29_2 = L19_2
    L30_2 = 57
    L31_2 = 20
    L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
    L28_2 = MyGUI
    L28_2 = L28_2.Align
    L28_2 = L28_2()
    L29_2 = ""
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
    L25_2 = L23_2
    L24_2 = L23_2.setProperty
    L26_2 = "TextAlign"
    L27_2 = "Center"
    L24_2(L25_2, L26_2, L27_2)
    L23_2.inheritsPick = false
    L23_2.needMouse = true
    L24_2 = TRSTR
    L24_2 = L24_2.icon_gems
    L25_2 = "x"
    L26_2 = L7_1.int_to_string
    L27_2 = L21_2
    L26_2 = L26_2(L27_2)
    L24_2 = L24_2 .. L25_2 .. L26_2
    L23_2.caption = L24_2
    L24_2 = L5_1.setup_button_click
    L25_2 = L23_2
    
    function L26_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L2_1.extra_reward_type
      L5_3 = L5_3.gems
      L4_3.type = L5_3
      L4_3.string_type = "gems"
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L24_2(L25_2, L26_2)
    L20_2[1] = L23_2
    L25_2 = L23_2
    L24_2 = L23_2.setUserString
    L26_2 = "create_fireworks"
    L27_2 = "gems"
    L24_2(L25_2, L26_2, L27_2)
    L25_2 = L23_2
    L24_2 = L23_2.setUserString
    L26_2 = "item_amount"
    L27_2 = L21_2
    L24_2(L25_2, L26_2, L27_2)
    L24_2 = L5_1.center_widgets_in_container_h
    L25_2 = L18_2
    L26_2 = L20_2
    L27_2 = nil
    L24_2(L25_2, L26_2, L27_2)
    L19_2 = L19_2 + 24
  end
  if not L8_2 then
    L22_2 = 12
    if L22_2 then
      goto lbl_215
    end
  end
  L22_2 = 2
  ::lbl_215::
  L23_2 = {}
  L20_2 = L23_2
  L23_2 = {}
  L24_2 = "chest"
  L25_2 = "coins"
  L26_2 = "endless_bank"
  L23_2[1] = L24_2
  L23_2[2] = L25_2
  L23_2[3] = L26_2
  L24_2 = ipairs
  L25_2 = L23_2
  L24_2, L25_2, L26_2 = L24_2(L25_2)
  for L27_2, L28_2 in L24_2, L25_2, L26_2 do
    L29_2 = L11_1[L28_2]
    if L8_2 then
      L30_2 = L29_2.value_ad
      if L30_2 then
        goto lbl_233
      end
    end
    L30_2 = L29_2.value
    ::lbl_233::
    L32_2 = L18_2
    L31_2 = L18_2.createWidget
    L33_2 = "Widget"
    L34_2 = "PanelEmpty"
    L35_2 = MyGUI
    L35_2 = L35_2.IntCoord
    L36_2 = L22_2
    L37_2 = L19_2
    L38_2 = 24
    L39_2 = 21
    L35_2 = L35_2(L36_2, L37_2, L38_2, L39_2)
    L36_2 = MyGUI
    L36_2 = L36_2.Align
    L36_2 = L36_2()
    L37_2 = ""
    L31_2 = L31_2(L32_2, L33_2, L34_2, L35_2, L36_2, L37_2)
    L32_2 = L6_1.create_image_widget
    L33_2 = L31_2
    L34_2 = {}
    L34_2.w = 20
    L34_2.h = 20
    L32_2 = L32_2(L33_2, L34_2)
    L34_2 = L31_2
    L33_2 = L31_2.createWidget
    L35_2 = "TextWidget"
    L36_2 = "nx_label_h3"
    L37_2 = MyGUI
    L37_2 = L37_2.IntCoord
    L38_2 = 20
    L39_2 = 2
    L40_2 = 12
    L41_2 = 20
    L37_2 = L37_2(L38_2, L39_2, L40_2, L41_2)
    L38_2 = MyGUI
    L38_2 = L38_2.Align
    L38_2 = L38_2()
    L39_2 = ""
    L33_2 = L33_2(L34_2, L35_2, L36_2, L37_2, L38_2, L39_2)
    L35_2 = L33_2
    L34_2 = L33_2.setProperty
    L36_2 = "TextAlign"
    L37_2 = "Left VCenter"
    L34_2(L35_2, L36_2, L37_2)
    L31_2.inheritsPick = false
    L31_2.needMouse = true
    L34_2 = L5_1.setup_button_click
    L35_2 = L31_2
    
    function L36_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L8_2
      if L5_3 then
        L5_3 = L29_2.text_ad
        if L5_3 then
          goto lbl_12
        end
      end
      L5_3 = L29_2.text
      ::lbl_12::
      L4_3.name_key = L5_3
      L5_3 = {}
      L6_3 = L30_2
      L5_3.count = L6_3
      L4_3.key_params = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L34_2(L35_2, L36_2)
    if L30_2 then
      L34_2 = "x"
      L35_2 = L30_2
      L34_2 = L34_2 .. L35_2
      L33_2.caption = L34_2
    end
    L34_2 = application
    L34_2 = L34_2.resources
    L35_2 = L34_2
    L34_2 = L34_2.GetDelayedImage
    L36_2 = L29_2.icon
    L34_2 = L34_2(L35_2, L36_2)
    L32_2.image = L34_2
    L34_2 = L33_2.textSize
    L34_2 = L34_2.width
    L35_2 = MyGUI
    L35_2 = L35_2.IntSize
    L36_2 = 24 + L34_2
    L37_2 = L31_2.height
    L35_2 = L35_2(L36_2, L37_2)
    L31_2.size = L35_2
    L35_2 = L31_2.width
    L35_2 = L22_2 + L35_2
    L22_2 = L35_2 + 1
  end
  L24_2 = L5_1.center_widgets_in_container_h
  L25_2 = L18_2
  L26_2 = L20_2
  L27_2 = nil
  L24_2(L25_2, L26_2, L27_2)
end

L10_1.fill = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L1_1.instance
  L3_2 = L3_1.bingo_titans_pass
  L3_2 = L3_2.by_donate_id
  L3_2 = L3_2[A1_2]
  L4_2 = ipairs
  L5_2 = L3_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L2_1.extra_reward_type
    L10_2 = L10_2.gems
    if L9_2 == L10_2 then
      L9_2 = L2_2.model
      L9_2 = L9_2.user
      L10_2 = L9_2
      L9_2 = L9_2.get_vip_bonus_gems
      L11_2 = L8_2.amount
      return L9_2(L10_2, L11_2)
    end
  end
end

L10_1.gem_reward = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.bingo_titans
  L5_2 = L3_2
  L4_2 = L3_2.is_active
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.has_pass
    L6_2 = L2_2
    L7_2 = L3_1.bingo_titans_settings
    L7_2 = L7_2.advanced_pass_donate_id
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if not L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

L10_1.is_buy_available = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L9_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2._window
      L4_2 = L4_2.reward_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2._window
      L4_2 = L4_2.reward_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L10_1.on_reward_click = L12_1
return L10_1
