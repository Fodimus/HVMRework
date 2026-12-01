local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.resource_drop_label"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.icon"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.money_get"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "resonance_upgrade_modal"
L12_1.parent_visible = true

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/hero_info/resonance_upgrade_window.layout"
  A0_2.hero_id = A1_2
  A0_2.on_upgrade = A2_2
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "catalysts"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.catalyst_label = L1_2
  L1_2 = L9_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.error_msg_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero_id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.get_resonance_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L4_2 = L1_2
  L3_2 = L1_2.get_resonance_level
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.resonance_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[L3_2]
  L5_2 = L4_1.resonance_levels
  L5_2 = L5_2.by_level
  L6_2 = L3_2 + 1
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L5_2 = A0_2._upgrading
    if L5_2 then
      L5_2 = L4_2
    end
  end
  if not L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
    return
  end
  L6_2 = L3_2 == 0
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "current_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "next_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1.get_skill_icon
  L10_2 = "resonance_"
  L11_2 = A0_2.hero_id
  L12_2 = "_icon"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2(L10_2)
  L7_2.image = L9_2
  L10_2 = L7_2
  L9_2 = L7_2.findSkinWidget
  L11_2 = "frame"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.changeWidgetSkin
  L11_2 = "ng_hero_info_resonance_frame"
  L9_2(L10_2, L11_2)
  L10_2 = L7_2
  L9_2 = L7_2.findSkinWidget
  L11_2 = "frame"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.colour = "#ffffff"
  L9_2 = not L6_2
  L7_2.visible = L9_2
  L9_2 = L3_1.get_skill_icon
  L10_2 = "resonance_"
  L11_2 = A0_2.hero_id
  L12_2 = "_icon"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2(L10_2)
  L8_2.image = L9_2
  L10_2 = L8_2
  L9_2 = L8_2.findSkinWidget
  L11_2 = "frame"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.changeWidgetSkin
  L11_2 = "ng_hero_info_resonance_frame"
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.findSkinWidget
  L11_2 = "frame"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.colour = "#ffffff"
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  if L6_2 then
    L10_2 = 150
    if L10_2 then
      goto lbl_89
    end
  end
  L10_2 = 220
  ::lbl_89::
  L11_2 = L8_2.top
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.position = L9_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "effect_name"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L3_1.get_resonance_name
  L11_2 = A0_2.hero_id
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "current_level"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["resonance.level"]
  L11_2.level = L3_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L10_2 = not L6_2
  L9_2.visible = L10_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "next_level"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["resonance.level"]
  L14_2 = L5_2.level
  L12_2.level = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L10_2.caption = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  if L6_2 then
    L12_2 = 110
    if L12_2 then
      goto lbl_135
    end
  end
  L12_2 = 180
  ::lbl_135::
  L13_2 = L10_2.top
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.position = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.fill_stars
  L13_2 = "current_star_"
  L14_2 = L3_2
  L15_2 = not L6_2
  L11_2(L12_2, L13_2, L14_2, L15_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "current_chance"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["resonance.chance"]
  if L4_2 then
    L15_2 = L4_2.proc_chance
    if L15_2 then
      goto lbl_157
    end
  end
  L15_2 = 0
  ::lbl_157::
  L13_2.probability = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L12_2 = not L6_2
  L11_2.visible = L12_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "upgrade_arrow"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "next_chance"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = A0_2
  L14_2 = A0_2.fill_stars
  L16_2 = "next_star_"
  L17_2 = L5_2.level
  L18_2 = true
  L14_2(L15_2, L16_2, L17_2, L18_2)
  L14_2 = 1
  L15_2 = 5
  L16_2 = 1
  for L17_2 = L14_2, L15_2, L16_2 do
    L18_2 = A0_2.root
    L19_2 = L18_2
    L18_2 = L18_2.findWidget
    L20_2 = "next_star_"
    L21_2 = L17_2
    L20_2 = L20_2 .. L21_2
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = MyGUI
    L19_2 = L19_2.IntPoint
    if L6_2 then
      L20_2 = 156
      if L20_2 then
        goto lbl_194
      end
    end
    L20_2 = 226
    ::lbl_194::
    L21_2 = L17_2 - 1
    L21_2 = L21_2 * 7
    L20_2 = L20_2 + L21_2
    L21_2 = L18_2.top
    L19_2 = L19_2(L20_2, L21_2)
    L18_2.position = L19_2
  end
  L14_2 = L0_1.format
  L15_2 = {}
  L16_2 = TRSTR
  L16_2 = L16_2["resonance.chance"]
  L17_2 = L5_2.proc_chance
  L15_2.probability = L17_2
  L15_2[1] = L16_2
  L14_2 = L14_2(L15_2)
  L13_2.caption = L14_2
  L15_2 = L13_2
  L14_2 = L13_2.setProperty
  L16_2 = "TextColour"
  if L6_2 then
    L17_2 = "#ffffff"
    if L17_2 then
      goto lbl_218
    end
  end
  L17_2 = "#41e22b"
  ::lbl_218::
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = MyGUI
  L14_2 = L14_2.IntPoint
  if L6_2 then
    L15_2 = 110
    if L15_2 then
      goto lbl_227
    end
  end
  L15_2 = 180
  ::lbl_227::
  L16_2 = L13_2.top
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.position = L14_2
  L8_2.visible = true
  L14_2 = not L6_2
  L12_2.visible = L14_2
  L13_2.visible = true
  L14_2 = L1_2.def
  L14_2 = L14_2.resonance_atr
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "first_description"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = "#0fe7ff"
  L17_2 = TRSTR
  L17_2 = L17_2["resonance.description"]
  L18_2 = "#ffffff "
  L19_2 = L3_1.get_resonance_effect_descr
  L20_2 = L2_2.type
  L21_2 = L14_2[1]
  L22_2 = L14_2[2]
  L23_2 = L14_2[3]
  L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
  L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
  L15_2.caption = L16_2
  L15_2 = L4_2 or L15_2
  if L4_2 then
    L15_2 = L4_2.second_effect
  end
  L16_2 = not L15_2 and L16_2
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "next_additional_effect"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = not L16_2
  L18_2 = not L18_2
  L17_2.visible = L18_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  if L6_2 then
    L19_2 = 110
    if L19_2 then
      goto lbl_276
    end
  end
  L19_2 = 180
  ::lbl_276::
  L20_2 = L17_2.top
  L18_2 = L18_2(L19_2, L20_2)
  L17_2.position = L18_2
  L18_2 = L15_2 or L18_2
  if not L15_2 then
    L18_2 = L16_2
  end
  L19_2 = A0_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "second_description_panel"
  L19_2 = L19_2(L20_2, L21_2)
  if L18_2 then
    L20_2 = "#123647"
    if L20_2 then
      goto lbl_292
    end
  end
  L20_2 = "#0b2530"
  ::lbl_292::
  L19_2.colour = L20_2
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "second_description"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L3_1.get_resonance_effect_descr
  L22_2 = L2_2.second_type
  L23_2 = L14_2[4]
  L24_2 = L14_2[5]
  L25_2 = L14_2[6]
  L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
  L20_2.caption = L21_2
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "second_description"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L20_2
  L20_2 = L20_2.setProperty
  L22_2 = "TextColour"
  if L18_2 then
    L23_2 = "#ffffff"
    if L23_2 then
      goto lbl_316
    end
  end
  L23_2 = "#718897"
  ::lbl_316::
  L20_2(L21_2, L22_2, L23_2)
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "second_effect_lock"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = not L18_2
  L20_2.visible = L21_2
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "second_description_title"
  L20_2 = L20_2(L21_2, L22_2)
  if L18_2 then
    L21_2 = TRSTR
    L21_2 = L21_2["resonance.additional_effect"]
    if L21_2 then
      goto lbl_342
    end
  end
  L21_2 = L0_1.format
  L22_2 = {}
  L23_2 = TRSTR
  L23_2 = L23_2["resonance.additional_effect_level_locked"]
  L24_2 = L3_1.get_resonance_second_effect_level
  L24_2 = L24_2()
  L22_2.level = L24_2
  L22_2[1] = L23_2
  L21_2 = L21_2(L22_2)
  ::lbl_342::
  L20_2.caption = L21_2
  L21_2 = A0_2._upgrading
  if not L21_2 then
    L22_2 = A0_2
    L21_2 = A0_2.fill_upgrade_button
    L23_2 = L1_2
    L24_2 = L5_2
    L21_2(L22_2, L23_2, L24_2)
  end
end

L12_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.catalyst_label
  if L1_2 then
    L1_2 = A0_2.catalyst_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2._upgrading
  if L2_2 then
    return
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.can_upgrade_resonance
  L5_2 = false
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    if L4_2 then
      L5_2 = A0_2.error_msg_popup
      L6_2 = L5_2
      L5_2 = L5_2.show_on_widget
      L7_2 = A1_2
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["resonance.insufficient_level"]
      L11_2 = L4_2.level
      L9_2.level = L11_2
      L9_2[1] = L10_2
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2)
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    end
    return
  end
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.relic_socket_coins
  L6_2 = L4_2.catalyst_cost
  if L5_2 < L6_2 then
    L6_2 = L6_1.need_more_relic_socket_coins
    L7_2 = {}
    L8_2 = L4_2.catalyst_cost
    L7_2.cost = L8_2
    L8_2 = TRSTR
    L8_2 = L8_2["resonance.required_socket_coin.description"]
    L7_2.suffix = L8_2
    L6_2(L7_2)
    return
  end
  L6_2 = L4_1.resonance_levels
  L6_2 = L6_2.by_level
  L8_2 = L2_2
  L7_2 = L2_2.get_resonance_level
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2[L7_2]
  L7_2 = L2_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.execute
  L9_2 = L5_1.upgrade_resonance
  L10_2 = {}
  L11_2 = A0_2.hero_id
  L10_2.hero_id = L11_2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  if not L7_2 then
    return
  end
  A0_2._upgrading = true
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "upgrade"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.caption
  L10_2 = L7_2
  L9_2 = L7_2.changeWidgetSkin
  L11_2 = "nx_common_gray_button"
  L9_2(L10_2, L11_2)
  L7_2.caption = L8_2
  L7_2.enabled = false
  L9_2 = L10_1.animate_widget
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "catalysts"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = nil
  L12_2 = 1.1
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = application
  L9_2 = L9_2.stat
  L10_2 = L9_2
  L9_2 = L9_2.spent
  L11_2 = {}
  L11_2.currency = "relic_socket_coins"
  L12_2 = L4_2.catalyst_cost
  L11_2.amount = L12_2
  L12_2 = {}
  L13_2 = "upgrade_resonance"
  L15_2 = L2_2
  L14_2 = L2_2.get_resonance_level
  L14_2 = L14_2(L15_2)
  L12_2.k1 = L14_2
  L14_2 = A0_2.hero_id
  L12_2.k2 = L14_2
  L12_2[1] = L13_2
  L11_2.mechanics = L12_2
  L12_2 = L2_1.instance
  L12_2 = L12_2.model
  L12_2 = L12_2.user
  L12_2 = L12_2.resources
  L12_2 = L12_2.relic_socket_coins
  L11_2.value = L12_2
  L9_2(L10_2, L11_2)
  L9_2 = ui_event_sound
  L10_2 = "tap_gui"
  L9_2(L10_2)
  L9_2 = A0_2.on_upgrade
  if L9_2 then
    L9_2 = A0_2.on_upgrade
    L9_2()
  end
  L10_2 = A0_2
  L9_2 = A0_2.animate_upgrade
  L11_2 = L6_2
  L12_2 = L4_2
  L9_2(L10_2, L11_2, L12_2)
end

L12_1.on_upgrade_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L3_1.get_stars_level
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = A2_2
  L7_2 = 1
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L5_2 = "nx_common_item_star"
  if L4_2 == 2 then
    L5_2 = "nx_common_upgrade_star"
  elseif L4_2 == 3 then
    L5_2 = "nx_common_up_gold_star"
  end
  if 0 < A2_2 then
    L6_2 = L3_1.hero_stars_in_level
    L7_2 = A2_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_24
    end
  end
  L6_2 = 0
  ::lbl_24::
  L7_2 = 1
  L8_2 = 5
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = A1_2
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L11_2
    L12_2 = L11_2.changeWidgetSkin
    L14_2 = L5_2
    L12_2(L13_2, L14_2)
    L12_2 = L10_2 <= L6_2
    L11_2.enabled = L12_2
    L11_2.visible = A3_2
  end
end

L12_1.fill_stars = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L7_2 = {}
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = A1_2
  L11_2 = "_icon"
  L10_2 = L10_2 .. L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = A1_2
  L12_2 = "_level"
  L11_2 = L11_2 .. L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = A1_2
  L13_2 = "_chance"
  L12_2 = L12_2 .. L13_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2, L12_2)
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L7_2[7] = L14_2
  L7_2[8] = L15_2
  L7_2[9] = L16_2
  L7_2[10] = L17_2
  L7_2[11] = L18_2
  L8_2 = 1
  L9_2 = 5
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L7_2
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = A1_2
    L17_2 = "_star_"
    L18_2 = L11_2
    L16_2 = L16_2 .. L17_2 .. L18_2
    L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  if A1_2 == "next" then
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "next_additional_effect"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2.visible
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L7_2
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "next_additional_effect"
      L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2, L12_2)
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    end
  end
  if A6_2 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L7_2
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "upgrade_arrow"
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2, L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L8_2 = MyGUI
  L8_2 = L8_2.ControllerManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = ipairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L13_2.alpha = A2_2
    L15_2 = L8_2
    L14_2 = L8_2.createItem
    L16_2 = "ControllerFadeAlpha"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.alpha = A3_2
    L15_2 = 1 / A4_2
    L14_2.coef = L15_2
    L16_2 = L8_2
    L15_2 = L8_2.addItem
    L17_2 = L13_2
    L18_2 = L14_2
    L15_2(L16_2, L17_2, L18_2)
  end
  L9_2 = L0_1.pause
  L10_2 = A5_2 or L10_2
  if not A5_2 then
    L10_2 = A4_2
  end
  L9_2(L10_2)
end

L12_1.fade_upgrade_icon = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "upgrade_arrow"
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A1_2
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.fade_upgrade_icon
      L3_3 = "current"
      L4_3 = 1
      L5_3 = 0
      L6_3 = 0.27
      L7_3 = 0.18
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
      L1_3 = L10_1.animate_widget
      L2_3 = L0_3
      L3_3 = nil
      L4_3 = 1.5
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = L0_1.pause
      L2_3 = 0.18
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.start_thread
      
      function L3_3()
        local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4
        L0_4 = {}
        L1_4 = A2_2.proc_chance
        L2_4 = A1_2.proc_chance
        L1_4 = L1_4 - L2_4
        if 0 < L1_4 then
          L2_4 = table
          L2_4 = L2_4.insert
          L3_4 = L0_4
          L4_4 = L0_1.format
          L5_4 = {}
          L6_4 = TRSTR
          L6_4 = L6_4["resonance.chance"]
          L7_4 = "+"
          L8_4 = L7_1.number_to_string
          L9_4 = L1_4
          L8_4 = L8_4(L9_4)
          L7_4 = L7_4 .. L8_4
          L5_4.probability = L7_4
          L5_4[1] = L6_4
          L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4 = L4_4(L5_4)
          L2_4(L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4)
        end
        L2_4 = A2_2.second_effect
        if L2_4 then
          L2_4 = A1_2.second_effect
          if not L2_4 then
            L2_4 = table
            L2_4 = L2_4.insert
            L3_4 = L0_4
            L4_4 = TRSTR
            L4_4 = L4_4["resonance.additional_effect"]
            L2_4(L3_4, L4_4)
          end
        end
        L2_4 = A0_2
        L3_4 = L2_4
        L2_4 = L2_4.get_effects_scene
        L2_4 = L2_4(L3_4)
        L3_4 = {}
        L4_4 = L0_3.absolutePosition
        L4_4 = L4_4.left
        L5_4 = L0_3.width
        L5_4 = L5_4 / 2
        L4_4 = L4_4 + L5_4
        L5_4 = L0_3.absolutePosition
        L5_4 = L5_4.top
        L3_4[1] = L4_4
        L3_4[2] = L5_4
        L4_4 = ipairs
        L5_4 = L0_4
        L4_4, L5_4, L6_4 = L4_4(L5_4)
        for L7_4, L8_4 in L4_4, L5_4, L6_4 do
          L9_4 = L11_1.number_effect
          L10_4 = A0_2.thread
          L11_4 = L2_4
          L12_4 = nil
          L13_4 = L8_4
          L14_4 = L3_4
          L9_4(L10_4, L11_4, L12_4, L13_4, L14_4)
          L9_4 = #L0_4
          if L7_4 < L9_4 then
            L9_4 = L0_1.pause
            L10_4 = 0.45
            L9_4(L10_4)
          end
        end
      end
      
      L1_3(L2_3, L3_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fade_upgrade_icon
    L3_3 = "next"
    L4_3 = 1
    L5_3 = 0
    L6_3 = 0.27
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_data
    L1_3(L2_3)
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "next_additional_effect"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.alpha = 0
    L1_3 = A1_2
    if not L1_3 then
      L0_3.alpha = 0
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fade_upgrade_icon
    L3_3 = "current"
    L4_3 = 0
    L5_3 = 1
    L6_3 = 0.27
    L7_3 = 0.14
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fade_upgrade_icon
    L3_3 = "next"
    L4_3 = 0
    L5_3 = 1
    L6_3 = 0.27
    L7_3 = nil
    L8_3 = A1_2
    L8_3 = not L8_3
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
    A0_2._upgrading = false
    L1_3 = L4_1.resonance_levels
    L1_3 = L1_3.by_level
    L2_3 = A2_2.level
    L2_3 = L2_3 + 1
    L1_3 = L1_3[L2_3]
    if L1_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.fill_upgrade_button
      L4_3 = L2_1.instance
      L4_3 = L4_3.model
      L4_3 = L4_3.heroes
      L5_3 = A0_2.hero_id
      L4_3 = L4_3[L5_3]
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    else
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.close
      L2_3(L3_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L12_1.animate_upgrade = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2
  L3_2 = A1_2.get_resonance_level
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "upgrade"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.relic_socket_coins
  L6_2 = A1_2.stars
  L7_2 = A2_2.level
  L6_2 = L6_2 >= L7_2
  L7_2 = A2_2.catalyst_cost
  L7_2 = L5_2 >= L7_2
  L9_2 = L4_2
  L8_2 = L4_2.changeWidgetSkin
  if L6_2 and L7_2 then
    L10_2 = "nx_common_green_button"
    if L10_2 then
      goto lbl_32
    end
  end
  L10_2 = "nx_common_gray_button"
  ::lbl_32::
  L8_2(L9_2, L10_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  if L3_2 == 0 then
    L11_2 = "resonance.unlock_price"
    if L11_2 then
      goto lbl_42
    end
  end
  L11_2 = "resonance.upgrade_price"
  ::lbl_42::
  L10_2 = L10_2[L11_2]
  L11_2 = L7_1.int_to_string
  L12_2 = A2_2.catalyst_cost
  L11_2 = L11_2(L12_2)
  L9_2.amount = L11_2
  L11_2 = A2_2.level
  L9_2.level = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L4_2.caption = L8_2
  L8_2 = A0_2.catalyst_label
  L9_2 = L8_2
  L8_2 = L8_2.update_value
  L8_2(L9_2)
  L4_2.enabled = true
end

L12_1.fill_upgrade_button = L13_1
return L12_1
