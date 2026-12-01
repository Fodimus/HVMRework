local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()
L7_1.widgetType = 1
L7_1.size = 56

function L8_1(A0_2, A1_2, A2_2)
  A0_2._tab = A1_2
  A0_2._model = A2_2
end

L7_1._init = L8_1

function L8_1(A0_2)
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

L7_1.get_info = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/titans/quest_cell.layout"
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
  L3_2 = L4_1.setup_button_click
  L4_2 = L2_2
  
  function L5_2()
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
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.widget
  return L3_2
end

L7_1.create_widget = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2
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
  L4_2 = L4_2.titans_pve
  L6_2 = L4_2
  L5_2 = L4_2.get_active_season
  L5_2, L6_2 = L5_2(L6_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L11_2 = "titans_pve.quest."
  L12_2 = L2_2.id
  L13_2 = ".name"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L11_2 = L2_2.variant
  L9_2.num = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "text"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L12_2 = "titans_pve.quest."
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
  L10_2 = L7_2
  L9_2 = L7_2.getUserString
  L11_2 = "MaxWidht"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2 = L9_2(L10_2, L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2)
  L9_2 = math
  L9_2 = L9_2.min
  L10_2 = L7_2.textSize
  L10_2 = L10_2.width
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  if L6_2 then
    L10_2 = L6_2.to
    if L10_2 then
      goto lbl_64
    end
  end
  L10_2 = 0
  ::lbl_64::
  L12_2 = L3_2
  L11_2 = L3_2.server_time
  L11_2 = L11_2(L12_2)
  L11_2 = L10_2 - L11_2
  if L11_2 < 0 then
    L11_2 = 0
  end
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
  L18_2 = L4_2
  L17_2 = L4_2.get_modifier
  L20_2 = L3_2
  L19_2 = L3_2.server_time
  L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2 = L19_2(L20_2)
  L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2)
  L18_2 = "#ffffff"
  if 1 < L17_2 then
    L18_2 = "#67EF54"
  end
  L19_2 = ipairs
  L20_2 = L2_2.rewards
  L19_2, L20_2, L21_2 = L19_2(L20_2)
  for L22_2, L23_2 in L19_2, L20_2, L21_2 do
    L24_2 = L1_1.reward_type
    L24_2 = L24_2._tostring
    L25_2 = L23_2.type
    L24_2 = L24_2[L25_2]
    L25_2 = A0_2._model
    L25_2 = L25_2.apply_modifier
    L26_2 = L23_2.amount
    L27_2 = L17_2
    L25_2 = L25_2(L26_2, L27_2)
    L26_2 = true
    L27_2 = nil
    if L24_2 == "none" then
      L24_2 = "titans_progress"
      L27_2 = "titans_progress"
      L26_2 = nil
    else
      L28_2 = L5_1.get_reward_icon
      L29_2 = L23_2.type
      L28_2 = L28_2(L29_2)
      L27_2 = L28_2
    end
    if L27_2 then
      L29_2 = L15_2
      L28_2 = L15_2.createWidget
      L30_2 = "ImageWidget"
      L31_2 = "ng_common_image_keep_aspect"
      L32_2 = MyGUI
      L32_2 = L32_2.IntCoord
      L33_2 = L16_2
      L34_2 = 1
      L35_2 = 18
      L36_2 = 18
      L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2)
      L33_2 = MyGUI
      L33_2 = L33_2.Align
      L33_2 = L33_2()
      L34_2 = L24_2
      L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
      L29_2 = images
      L29_2 = L29_2.icons
      L29_2 = L29_2.currency
      L29_2 = L29_2[L27_2]
      L28_2.image = L29_2
      L30_2 = L15_2
      L29_2 = L15_2.createWidget
      L31_2 = "TextBox"
      L32_2 = "nx_label_h3"
      L33_2 = MyGUI
      L33_2 = L33_2.IntCoord
      L34_2 = L16_2 + 18
      L35_2 = 0
      L36_2 = 30
      L37_2 = 20
      L33_2 = L33_2(L34_2, L35_2, L36_2, L37_2)
      L34_2 = MyGUI
      L34_2 = L34_2.Align
      L34_2 = L34_2()
      L35_2 = "amount"
      L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2, L34_2, L35_2)
      L31_2 = L29_2
      L30_2 = L29_2.setProperty
      L32_2 = "TextAlign"
      L33_2 = "Left VCenter"
      L30_2(L31_2, L32_2, L33_2)
      L30_2 = L18_2
      L31_2 = " "
      L32_2 = L25_2
      L30_2 = L30_2 .. L31_2 .. L32_2
      L29_2.caption = L30_2
      if L26_2 then
        L31_2 = L28_2
        L30_2 = L28_2.setUserString
        L32_2 = "create_fireworks"
        L33_2 = L27_2
        L30_2(L31_2, L32_2, L33_2)
        L31_2 = L28_2
        L30_2 = L28_2.setUserString
        L32_2 = "item_amount"
        L33_2 = L25_2
        L30_2(L31_2, L32_2, L33_2)
      end
      L16_2 = L16_2 + 40
    end
  end
  L19_2 = TRSTR
  L19_2 = L19_2.award
  L14_2.caption = L19_2
  L19_2 = MyGUI
  L19_2 = L19_2.IntSize
  L20_2 = L14_2.textSize
  L20_2 = L20_2.width
  L21_2 = L14_2.height
  L19_2 = L19_2(L20_2, L21_2)
  L14_2.size = L19_2
  L19_2 = L2_2.state
  L20_2 = L1_1.quest_state
  L20_2 = L20_2.complete
  L19_2 = L19_2 == L20_2
  L21_2 = L1_2
  L20_2 = L1_2.findWidget
  L22_2 = "bg"
  L20_2 = L20_2(L21_2, L22_2)
  L20_2.selected = L19_2
  L21_2 = L1_2
  L20_2 = L1_2.findWidget
  L22_2 = "notification"
  L20_2 = L20_2(L21_2, L22_2)
  L20_2.visible = L19_2
  L21_2 = L1_2
  L20_2 = L1_2.findWidget
  L22_2 = "button"
  L20_2 = L20_2(L21_2, L22_2)
  L20_2.visible = L19_2
  L21_2 = L1_2
  L20_2 = L1_2.findWidget
  L22_2 = "progress"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L2_2.progress
  L22_2 = L2_2.progress_target
  L21_2 = L21_2 / L22_2
  L21_2 = L21_2 * 1000
  if 0 < L21_2 and L21_2 < 1 then
    L21_2 = 1
  end
  L20_2.progressRange = 1000
  L20_2.progressPosition = L21_2
  L23_2 = L20_2
  L22_2 = L20_2.findWidget
  L24_2 = "progress_label"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = L3_1.int_to_string
  L24_2 = L2_2.progress
  L23_2 = L23_2(L24_2)
  L24_2 = "/"
  L25_2 = L3_1.int_to_string
  L26_2 = L2_2.progress_target
  L25_2 = L25_2(L26_2)
  L23_2 = L23_2 .. L24_2 .. L25_2
  L22_2.caption = L23_2
  L22_2 = L2_2.state
  L23_2 = L1_1.quest_state
  L23_2 = L23_2.inactive
  L22_2 = L22_2 == L23_2
  L23_2 = not L19_2 and L23_2
  L20_2.visible = L23_2
  L24_2 = L1_2
  L23_2 = L1_2.findWidget
  L25_2 = "status"
  L23_2 = L23_2(L24_2, L25_2)
  L23_2.visible = L22_2
  if L22_2 then
    L24_2 = L1_2
    L23_2 = L1_2.findWidget
    L25_2 = "bg"
    L23_2 = L23_2(L24_2, L25_2)
    L23_2.colour = "#969696"
    L24_2 = L1_2
    L23_2 = L1_2.findWidget
    L25_2 = "status"
    L23_2 = L23_2(L24_2, L25_2)
    L24_2 = L2_2.state
    L25_2 = L1_1.quest_state
    L25_2 = L25_2.taken
    if L24_2 == L25_2 then
      L24_2 = TRSTR
      L24_2 = L24_2["quest.taken"]
      if L24_2 then
        goto lbl_283
      end
    end
    L24_2 = TRSTR
    L24_2 = L24_2["challenge.finished"]
    ::lbl_283::
    L23_2.caption = L24_2
  end
  L23_2 = {}
  L24_2 = L20_2.left
  L25_2 = 18
  L23_2[1] = L24_2
  L23_2[2] = L25_2
  L20_2.position = L23_2
end

L7_1.update_widget = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.widget
  if not L1_2 then
    return
  end
  L2_2 = 0.2
  L3_2 = L6_1.build_sequency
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

L7_1.anim_hide = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.widget
  if not L1_2 then
    return
  end
  L2_2 = 0.2
  L3_2 = L6_1.build_sequency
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

L7_1.anim_show = L8_1
return L7_1
