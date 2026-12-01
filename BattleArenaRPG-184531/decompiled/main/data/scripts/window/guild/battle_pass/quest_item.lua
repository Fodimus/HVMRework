local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()
L8_1.widgetType = 1
L8_1.size = 56
L9_1 = "guild_bp_quest"

function L10_1(A0_2, A1_2, A2_2)
  A0_2._tab = A1_2
  A0_2._model = A2_2
end

L8_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._model
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L8_1.get_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/guild/battle_pass/quest_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.widget = L2_2
  L2_2 = A0_2.widget
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "ad_view_ad"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.setup_button_click
  L5_2 = L2_2
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_info
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = A0_2._tab
      L2_3 = L1_3
      L1_3 = L1_3.take_quest
      L3_3 = A0_2.widget
      L4_3 = L0_3
      L1_3(L2_3, L3_3, L4_3)
    end
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L4_1.setup_button_click
  L5_2 = L3_2
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.view_video
    L2_3 = L3_2
    L0_3(L1_3, L2_3)
    L0_3 = L2_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.has_ads_subsription
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.get_info
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L2_3 = A0_2._tab
        L3_3 = L2_3
        L2_3 = L2_3.take_quest
        L4_3 = A0_2.widget
        L5_3 = L1_3
        L2_3(L3_3, L4_3, L5_3)
      end
    end
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.widget
  return L4_2
end

L8_1.create_widget = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2
  L1_2 = A0_2.widget
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "bg"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.colour = "#ffffff"
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.guild_battle_pass
  L5_2 = L3_2.model
  L5_2 = L5_2.guild_battle_pass_daily_quests
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "name"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "timer"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L11_2 = "guild_bp.quest."
  L12_2 = L2_2.id
  L13_2 = ".name"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L11_2 = L2_2.variant
  L9_2.num = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L6_2.caption = L8_2
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "text"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L12_2 = "guild_bp.quest."
  L13_2 = L2_2.id
  L14_2 = ".descr"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2 = L11_2[L12_2]
  L12_2 = L3_1.int_to_string
  L13_2 = L2_2.progress_target
  L12_2 = L12_2(L13_2)
  L10_2.amount = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L8_2 = tonumber
  L10_2 = L6_2
  L9_2 = L6_2.getUserString
  L11_2 = "MaxWidht"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2 = L9_2(L10_2, L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2)
  L9_2 = math
  L9_2 = L9_2.min
  L10_2 = L6_2.textSize
  L10_2 = L10_2.width
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L6_2.left
  L11_2 = L11_2 + L9_2
  L11_2 = L11_2 + 10
  L12_2 = L7_2.top
  L10_2 = L10_2(L11_2, L12_2)
  L7_2.position = L10_2
  L11_2 = L5_2
  L10_2 = L5_2.get_next_reset_time
  L10_2 = L10_2(L11_2)
  L12_2 = L3_2
  L11_2 = L3_2.server_time
  L11_2 = L11_2(L12_2)
  L11_2 = L10_2 - L11_2
  if L11_2 < 0 then
    L11_2 = 0
  end
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["relic.cube_time"]
  L15_2 = L6_1.timediff_tostring
  L16_2 = L11_2
  L15_2 = L15_2(L16_2)
  L13_2.time = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L7_2.caption = L12_2
  L13_2 = L1_2
  L12_2 = L1_2.findWidget
  L14_2 = "daily_event_image"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L12_2
  L13_2 = L12_2.findSkinWidget
  L15_2 = "icon"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = application
  L14_2 = L14_2.resources
  L15_2 = L14_2
  L14_2 = L14_2.GetDelayedImage
  L16_2 = "gamedata/art/"
  L17_2 = L2_2.icon
  L16_2 = L16_2 .. L17_2
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.image = L14_2
  L15_2 = L1_2
  L14_2 = L1_2.findWidget
  L16_2 = "reward_lable"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L1_2
  L15_2 = L1_2.findWidget
  L17_2 = "rewards_container"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L15_2
  L16_2 = L15_2.destroyAllChilds
  L16_2(L17_2)
  L16_2 = 0
  L17_2 = ipairs
  L18_2 = L2_2.rewards
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = L1_1.reward_type
    L22_2 = L22_2._tostring
    L23_2 = L21_2.type
    L22_2 = L22_2[L23_2]
    L23_2 = "#ffffff"
    L24_2 = L21_2.amount
    L26_2 = L4_2
    L25_2 = L4_2.get_modifier
    L27_2 = L22_2
    L25_2 = L25_2(L26_2, L27_2)
    if L25_2 then
      L23_2 = "#67EF54"
      L27_2 = L4_2
      L26_2 = L4_2.apply_modifier
      L28_2 = L24_2
      L29_2 = L25_2
      L26_2 = L26_2(L27_2, L28_2, L29_2)
      L24_2 = L26_2
    end
    L26_2 = L5_1.get_reward_icon
    L27_2 = L21_2.type
    L26_2 = L26_2(L27_2)
    if L26_2 then
      L28_2 = L15_2
      L27_2 = L15_2.createWidget
      L29_2 = "ImageWidget"
      L30_2 = "ng_common_image_keep_aspect"
      L31_2 = MyGUI
      L31_2 = L31_2.IntCoord
      L32_2 = L16_2
      L33_2 = 1
      L34_2 = 18
      L35_2 = 18
      L31_2 = L31_2(L32_2, L33_2, L34_2, L35_2)
      L32_2 = MyGUI
      L32_2 = L32_2.Align
      L32_2 = L32_2()
      L33_2 = L22_2
      L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2, L32_2, L33_2)
      L28_2 = images
      L28_2 = L28_2.icons
      L28_2 = L28_2.currency
      L28_2 = L28_2[L26_2]
      L27_2.image = L28_2
      L29_2 = L15_2
      L28_2 = L15_2.createWidget
      L30_2 = "TextBox"
      L31_2 = "nx_label_h3"
      L32_2 = MyGUI
      L32_2 = L32_2.IntCoord
      L33_2 = L16_2 + 18
      L34_2 = 0
      L35_2 = 30
      L36_2 = 20
      L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2)
      L33_2 = MyGUI
      L33_2 = L33_2.Align
      L33_2 = L33_2()
      L34_2 = "amount"
      L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
      L30_2 = L28_2
      L29_2 = L28_2.setProperty
      L31_2 = "TextAlign"
      L32_2 = "Left VCenter"
      L29_2(L30_2, L31_2, L32_2)
      L29_2 = L23_2
      L30_2 = " "
      L31_2 = L24_2
      L29_2 = L29_2 .. L30_2 .. L31_2
      L28_2.caption = L29_2
      L16_2 = L16_2 + 40
    end
  end
  L17_2 = TRSTR
  L17_2 = L17_2.award
  L14_2.caption = L17_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntSize
  L18_2 = L14_2.textSize
  L18_2 = L18_2.width
  L19_2 = L14_2.height
  L17_2 = L17_2(L18_2, L19_2)
  L14_2.size = L17_2
  L17_2 = L2_2.state
  L18_2 = L1_1.quest_state
  L18_2 = L18_2.complete
  L17_2 = L17_2 == L18_2
  L19_2 = L1_2
  L18_2 = L1_2.findWidget
  L20_2 = "bg"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.selected = L17_2
  L19_2 = L1_2
  L18_2 = L1_2.findWidget
  L20_2 = "notification"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.visible = L17_2
  L19_2 = L1_2
  L18_2 = L1_2.findWidget
  L20_2 = "button"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.visible = L17_2
  L19_2 = L1_2
  L18_2 = L1_2.findWidget
  L20_2 = "progress"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = L2_2.progress
  L20_2 = L2_2.progress_target
  L19_2 = L19_2 / L20_2
  L19_2 = L19_2 * 1000
  if 0 < L19_2 and L19_2 < 1 then
    L19_2 = 1
  end
  L18_2.progressRange = 1000
  L18_2.progressPosition = L19_2
  L21_2 = L18_2
  L20_2 = L18_2.findWidget
  L22_2 = "progress_label"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L3_1.int_to_string
  L22_2 = L2_2.progress
  L21_2 = L21_2(L22_2)
  L22_2 = "/"
  L23_2 = L3_1.int_to_string
  L24_2 = L2_2.progress_target
  L23_2 = L23_2(L24_2)
  L21_2 = L21_2 .. L22_2 .. L23_2
  L20_2.caption = L21_2
  L20_2 = L2_2.state
  L21_2 = L1_1.quest_state
  L21_2 = L21_2.inactive
  L20_2 = L20_2 == L21_2
  L21_2 = not L17_2 and L21_2
  L18_2.visible = L21_2
  L22_2 = L1_2
  L21_2 = L1_2.findWidget
  L23_2 = "status"
  L21_2 = L21_2(L22_2, L23_2)
  L21_2.visible = L20_2
  if L20_2 then
    L22_2 = L1_2
    L21_2 = L1_2.findWidget
    L23_2 = "bg"
    L21_2 = L21_2(L22_2, L23_2)
    L21_2.colour = "#969696"
    L22_2 = L1_2
    L21_2 = L1_2.findWidget
    L23_2 = "status"
    L21_2 = L21_2(L22_2, L23_2)
    L22_2 = L2_2.state
    L23_2 = L1_1.quest_state
    L23_2 = L23_2.taken
    if L22_2 == L23_2 then
      L22_2 = TRSTR
      L22_2 = L22_2["quest.taken"]
      if L22_2 then
        goto lbl_282
      end
    end
    L22_2 = TRSTR
    L22_2 = L22_2["challenge.finished"]
    ::lbl_282::
    L21_2.caption = L22_2
  end
  L22_2 = L1_2
  L21_2 = L1_2.findWidget
  L23_2 = "ad_view_ad"
  L21_2 = L21_2(L22_2, L23_2)
  L21_2.visible = false
  L22_2 = {}
  L23_2 = L18_2.left
  L24_2 = 18
  L22_2[1] = L23_2
  L22_2[2] = L24_2
  L18_2.position = L22_2
  L22_2 = A0_2._model
  L23_2 = L22_2
  L22_2 = L22_2.is_video
  L22_2 = L22_2(L23_2)
  if L22_2 and not L17_2 and not L20_2 then
    L21_2.visible = true
    L22_2 = L3_2.video_ad
    L23_2 = L22_2
    L22_2 = L22_2.is_available
    L24_2 = L9_1
    L22_2 = L22_2(L23_2, L24_2)
    L21_2.stateSelected = L22_2
    L22_2 = L2_1.instance
    L23_2 = L22_2
    L22_2 = L22_2.has_ads_subsription
    L22_2 = L22_2(L23_2)
    if L22_2 then
      L23_2 = L0_1.format
      L24_2 = {}
      L25_2 = "#{icon_camera}"
      L26_2 = " "
      L27_2 = TRSTR
      L27_2 = L27_2["month_bonus_chest.get"]
      L25_2 = L25_2 .. L26_2 .. L27_2
      L24_2[1] = L25_2
      L23_2 = L23_2(L24_2)
      L21_2.caption = L23_2
    end
    L23_2 = {}
    L24_2 = L18_2.left
    L25_2 = 5
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L18_2.position = L23_2
  end
end

L8_1.update_widget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = L9_1
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "option_click"
    L7_2 = {}
    L7_2.mechanics = "video_adv"
    L8_2 = L9_1
    L7_2.k1 = L8_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_2.video_ad
    L5_2 = L4_2
    L4_2 = L4_2.show_ad
    L6_2 = L9_1
    L7_2 = {}
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = A0_2._tab
    L5_2 = L4_2
    L4_2 = L4_2.show_popup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["video_offer.not_available"]
    L4_2(L5_2, L6_2, L7_2)
  end
end

L8_1.view_video = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.widget
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.guild_battle_pass_daily_quests
  L6_2 = L4_2
  L5_2 = L4_2.get_next_reset_time
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2 = L6_2(L7_2)
  L6_2 = L5_2 - L6_2
  if L6_2 < 0 then
    L6_2 = 0
  end
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["relic.cube_time"]
  L10_2 = L6_1.timediff_tostring
  L11_2 = L6_2
  L10_2 = L10_2(L11_2)
  L8_2.time = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L2_2.caption = L7_2
end

L8_1.update_timer = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.widget
  if not L1_2 then
    return
  end
  L2_2 = 0.2
  L3_2 = L7_1.build_sequency
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerScaleY
  L8_2 = L1_2.Transform
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 1
  L6_2.End = 0.05
  L6_2[1] = L7_2
  L5_2.time = L2_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "bg"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.enabled = false
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "content"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = false
  end
  
  L5_2.on_end = L7_2
  L5_2[1] = L6_2
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerScaleY
  L9_2 = L1_2.Transform
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 0.05
  L7_2.End = 1
  L7_2[1] = L8_2
  L6_2.time = L2_2
  L6_2[1] = L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = L1_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L8_1.anim_hide = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.widget
  if not L1_2 then
    return
  end
  L2_2 = 0.2
  L3_2 = L7_1.build_sequency
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerScaleY
  L8_2 = L1_2.Transform
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 1
  L6_2.End = 0.05
  L6_2[1] = L7_2
  L5_2.time = L2_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "bg"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.enabled = true
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "content"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = true
  end
  
  L5_2.on_end = L7_2
  L5_2[1] = L6_2
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerScaleY
  L9_2 = L1_2.Transform
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 0.05
  L7_2.End = 1
  L7_2[1] = L8_2
  L6_2.time = L2_2
  L6_2[1] = L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = L1_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L8_1.anim_show = L10_1
return L8_1
