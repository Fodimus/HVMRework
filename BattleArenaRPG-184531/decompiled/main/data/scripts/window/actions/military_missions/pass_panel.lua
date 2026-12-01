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
L12_1.icon = "gamedata/art/military_missions/pass_glory.nxi"
L12_1.text = "military_missions.glory_reward"
L13_1 = L3_1.military_settings
L13_1 = L13_1.pass_coins_mult
L12_1.value = L13_1
L13_1 = L3_1.military_settings
L13_1 = L13_1.advanced_coins_mult
L12_1.value_ad = L13_1
L12_1.sign = "x"
L11_1.glory = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/pass_attack.nxi"
L12_1.text = "military_missions.attacks_reward_descr"
L13_1 = L3_1.military_settings
L13_1 = L13_1.pass_add_attacks
L12_1.value = L13_1
L13_1 = L3_1.military_settings
L13_1 = L13_1.advanced_pass_add_attacks
L12_1.value_ad = L13_1
L12_1.sign = "+"
L11_1.attack = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L12_1.text = "military_missions.endless_bank_reward_descr"
L12_1.text_ad = "military_missions.endless_bank_multi_descr"
L13_1 = L3_1.military_settings
L13_1 = L13_1.advanced_pass_endless_bank_multiplier
L12_1.value_ad = L13_1
L12_1.sign = "x"
L11_1.endless_bank = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.layout = "ui/actions/military_missions/pass_info_panel.layout"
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2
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
  L5_2 = L5_2.military_missions
  L7_2 = L5_2
  L6_2 = L5_2.has_donate_pass
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.has_advance_donate_pass
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.hide
    L8_2(L9_2)
    return
  end
  L9_2 = A0_2
  L8_2 = A0_2.show
  L8_2(L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_pass_donate_id
  L8_2 = L8_2(L9_2)
  if L6_2 then
    L10_2 = L5_2
    L9_2 = L5_2.get_advanced_pass_donate_id
    L9_2 = L9_2(L10_2)
    L8_2 = L9_2
  end
  L2_2.visible = L6_2
  L9_2 = not L6_2
  L1_2.visible = L9_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "common_light"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L1_2.visible
  L9_2.visible = L10_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "advance_light"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.visible
  L9_2.visible = L10_2
  L9_2 = A0_2.pass
  if L9_2 then
    L9_2 = A0_2.pass
    if L9_2 == L8_2 then
      return
    end
  end
  A0_2.pass = L8_2
  if L6_2 then
    L9_2 = "icon_pass_advanced"
    if L9_2 then
      goto lbl_64
    end
  end
  L9_2 = "icon_pass"
  ::lbl_64::
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "pass_icon"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = application
  L11_2 = L11_2.resources
  L12_2 = L11_2
  L11_2 = L11_2.GetDelayedImage
  L13_2 = "gamedata/art/military_missions/"
  L14_2 = L9_2
  L15_2 = ".nxi"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.image = L11_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "title"
  L11_2 = L11_2(L12_2, L13_2)
  if L6_2 then
    L12_2 = TRSTR
    L12_2 = L12_2["military_missions.pass_name_advanced"]
    if L12_2 then
      goto lbl_89
    end
  end
  L12_2 = TRSTR
  L12_2 = L12_2["military_missions.pass_name"]
  ::lbl_89::
  L11_2.caption = L12_2
  if L6_2 then
    L12_2 = "#ffea70"
    if L12_2 then
      goto lbl_96
    end
  end
  L12_2 = "#ffffff"
  ::lbl_96::
  L14_2 = L11_2
  L13_2 = L11_2.setProperty
  L15_2 = "TextColour"
  L16_2 = L12_2
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L3_1.donate
  L13_2 = L13_2.by_id
  L13_2 = L13_2[L8_2]
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "activate"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L4_1
  L16_2 = L15_2
  L15_2 = L15_2.get_localized_price
  L17_2 = L13_2
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.caption = L15_2
  L15_2 = L5_1.setup_button_click
  L16_2 = L14_2
  
  function L17_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_pass
    L2_3 = A0_2.root
    L3_3 = L8_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L15_2(L16_2, L17_2)
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "rewards_container"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L15_2
  L16_2 = L15_2.destroyAllChilds
  L16_2(L17_2)
  L16_2 = 0
  L17_2 = 0
  L18_2 = {}
  L19_2 = L13_2.gems
  if L19_2 then
    L19_2 = L13_2.gems
    if 0 < L19_2 then
      L19_2 = A0_2.root
      L20_2 = L19_2
      L19_2 = L19_2.findWidget
      L21_2 = "vip_text"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L0_1.format
      L21_2 = {}
      L22_2 = TRSTR
      L22_2 = L22_2["vip_shop.base_gems_format"]
      L23_2 = L7_1.int_to_string
      L24_2 = L13_2.vip_points
      L23_2 = L23_2(L24_2)
      L21_2.points = L23_2
      L21_2[1] = L22_2
      L20_2 = L20_2(L21_2)
      L19_2.caption = L20_2
      L20_2 = L3_2.model
      L20_2 = L20_2.donate
      L21_2 = L13_2.id
      L20_2 = L20_2[L21_2]
      L21_2 = L20_2
      L20_2 = L20_2.gems_all
      L22_2 = L4_2
      L20_2 = L20_2(L21_2, L22_2)
      L22_2 = L15_2
      L21_2 = L15_2.createWidget
      L23_2 = "TextWidget"
      L24_2 = "nx_label_h3"
      L25_2 = MyGUI
      L25_2 = L25_2.IntCoord
      L26_2 = L16_2
      L27_2 = L17_2
      L28_2 = 57
      L29_2 = 20
      L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
      L26_2 = MyGUI
      L26_2 = L26_2.Align
      L26_2 = L26_2()
      L27_2 = ""
      L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
      L23_2 = L21_2
      L22_2 = L21_2.setProperty
      L24_2 = "TextAlign"
      L25_2 = "Center"
      L22_2(L23_2, L24_2, L25_2)
      L21_2.inheritsPick = false
      L21_2.needMouse = true
      L22_2 = TRSTR
      L22_2 = L22_2.icon_gems
      L23_2 = "x"
      L24_2 = L7_1.int_to_string
      L25_2 = L20_2
      L24_2 = L24_2(L25_2)
      L22_2 = L22_2 .. L23_2 .. L24_2
      L21_2.caption = L22_2
      L22_2 = L5_1.setup_button_click
      L23_2 = L21_2
      
      function L24_2(A0_3)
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
      
      L22_2(L23_2, L24_2)
      L18_2[1] = L21_2
      L23_2 = L21_2
      L22_2 = L21_2.setUserString
      L24_2 = "create_fireworks"
      L25_2 = "gems"
      L22_2(L23_2, L24_2, L25_2)
      L23_2 = L21_2
      L22_2 = L21_2.setUserString
      L24_2 = "item_amount"
      L25_2 = L20_2
      L22_2(L23_2, L24_2, L25_2)
      L22_2 = L5_1.center_widgets_in_container_h
      L23_2 = L15_2
      L24_2 = L18_2
      L25_2 = nil
      L22_2(L23_2, L24_2, L25_2)
      L17_2 = L17_2 + 24
    end
  end
  L19_2 = {}
  L18_2 = L19_2
  L19_2 = {}
  L20_2 = "glory"
  L21_2 = "attack"
  L22_2 = "endless_bank"
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  L19_2[3] = L22_2
  L20_2 = ipairs
  L21_2 = L19_2
  L20_2, L21_2, L22_2 = L20_2(L21_2)
  for L23_2, L24_2 in L20_2, L21_2, L22_2 do
    L25_2 = L11_1[L24_2]
    if L6_2 then
      L26_2 = L25_2.value_ad
      if L26_2 then
        goto lbl_219
      end
    end
    L26_2 = L25_2.value
    ::lbl_219::
    if L6_2 then
      L27_2 = L25_2.text_ad
      if L27_2 then
        goto lbl_225
      end
    end
    L27_2 = L25_2.text
    ::lbl_225::
    L29_2 = L15_2
    L28_2 = L15_2.createWidget
    L30_2 = "Widget"
    L31_2 = "PanelEmpty"
    L32_2 = MyGUI
    L32_2 = L32_2.IntCoord
    L33_2 = 0
    L34_2 = L17_2
    L35_2 = 40
    L36_2 = 24
    L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2)
    L33_2 = MyGUI
    L33_2 = L33_2.Align
    L33_2 = L33_2()
    L34_2 = ""
    L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
    L29_2 = L6_1.create_image_widget
    L30_2 = L28_2
    L31_2 = {}
    L31_2.w = 24
    L31_2.h = 24
    L29_2 = L29_2(L30_2, L31_2)
    L30_2 = nil
    if L26_2 then
      L31_2 = {}
      L31_2.count = L26_2
      L30_2 = L31_2
    end
    L31_2 = L5_1.setup_button_click
    L32_2 = L28_2
    
    function L33_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L27_2
      L4_3.name_key = L5_3
      L5_3 = L30_2
      L4_3.key_params = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L31_2(L32_2, L33_2)
    L31_2 = 0
    L33_2 = L28_2
    L32_2 = L28_2.createWidget
    L34_2 = "TextWidget"
    L35_2 = "nx_label_h3"
    L36_2 = MyGUI
    L36_2 = L36_2.IntCoord
    L37_2 = 24
    L38_2 = 2
    L39_2 = 20
    L40_2 = 20
    L36_2 = L36_2(L37_2, L38_2, L39_2, L40_2)
    L37_2 = MyGUI
    L37_2 = L37_2.Align
    L37_2 = L37_2()
    L38_2 = ""
    L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2, L37_2, L38_2)
    L34_2 = L32_2
    L33_2 = L32_2.setProperty
    L35_2 = "TextAlign"
    L36_2 = "Left VCenter"
    L33_2(L34_2, L35_2, L36_2)
    if L26_2 then
      L33_2 = L25_2.sign
      L34_2 = L26_2
      L33_2 = L33_2 .. L34_2
      L32_2.caption = L33_2
    end
    L33_2 = L32_2.textSize
    L31_2 = L33_2.width
    L33_2 = application
    L33_2 = L33_2.resources
    L34_2 = L33_2
    L33_2 = L33_2.GetDelayedImage
    L35_2 = L25_2.icon
    L33_2 = L33_2(L34_2, L35_2)
    L29_2.image = L33_2
    if L24_2 == "endless_bank" then
      L33_2 = MyGUI
      L33_2 = L33_2.IntSize
      L34_2 = L29_2.size
      L34_2 = L34_2.width
      L34_2 = L34_2 * 0.8
      L35_2 = L29_2.size
      L35_2 = L35_2.height
      L35_2 = L35_2 * 0.8
      L33_2 = L33_2(L34_2, L35_2)
      L29_2.size = L33_2
      L33_2 = MyGUI
      L33_2 = L33_2.IntPoint
      L34_2 = 2
      L35_2 = 2
      L33_2 = L33_2(L34_2, L35_2)
      L29_2.position = L33_2
    end
    L33_2 = MyGUI
    L33_2 = L33_2.IntSize
    L34_2 = 24 + L31_2
    L35_2 = L28_2.height
    L33_2 = L33_2(L34_2, L35_2)
    L28_2.size = L33_2
    L33_2 = table
    L33_2 = L33_2.insert
    L34_2 = L18_2
    L35_2 = L28_2
    L33_2(L34_2, L35_2)
  end
  L20_2 = L5_1.center_widgets_in_container_h
  L21_2 = L15_2
  L22_2 = L18_2
  L23_2 = nil
  L20_2(L21_2, L22_2, L23_2)
end

L10_1.fill = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.military_missions
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.military_missions
  L5_2 = L3_2.active
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.has_advance_donate_pass
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = true
      return L5_2
    end
  end
  L5_2 = false
  return L5_2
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
