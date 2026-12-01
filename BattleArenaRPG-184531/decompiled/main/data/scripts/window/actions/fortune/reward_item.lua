local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.chest"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()
L9_1 = 199

function L10_1(A0_2, A1_2, A2_2)
  A0_2._window = A1_2
  A0_2._def = A2_2
end

L8_1._init = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/actions/fortune/reward_item.layout"
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.widget = L3_2
  A0_2._id = A2_2
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.setup_button_click
  L5_2 = L3_2
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._window
    L1_3 = L0_3
    L0_3 = L0_3.on_reward_clicked
    L2_3 = A0_2.widget
    L3_3 = A0_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "base"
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
  A0_2._tr = L5_2
  L5_2 = L4_2.Color
  A0_2._cl = L5_2
  A0_2._base = L4_2
  L5_2 = A0_2.widget
  return L5_2
end

L8_1.create_widget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = "#67EF54"
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = "#FFFFFF"
  ::lbl_7::
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "x_value"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.setProperty
    L6_2 = "TextColour"
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = MyGUI
    L4_2 = L4_2.LanguageManager
    L4_2 = L4_2.getOnlyText
    L5_2 = L3_2.caption
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.is_ready
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "base_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "ready_anim"
  L6_2 = L6_2(L7_2, L8_2)
  if L2_2 then
    L7_2 = L7_1.load_skeleton_animation
    L8_2 = {}
    L8_2.skelet = "/images/animations/fortune_item.nxa"
    L8_2.scale = 0.465
    L7_2 = L7_2(L8_2)
    L8_2 = Sandbox
    L8_2 = L8_2.Container
    L8_2 = L8_2()
    L6_2.object = L8_2
    L9_2 = {}
    L10_2 = L6_2.width
    L10_2 = L10_2 / 2
    L11_2 = L6_2.height
    L11_2 = L11_2 / 2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.Translate = L9_2
    L9_2 = L5_2.Thread
    L10_2 = L9_2
    L9_2 = L9_2.AddThread
    L11_2 = L7_2.controller
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.AddObject
    L11_2 = L7_2.container
    L9_2(L10_2, L11_2)
    if A1_2 then
      L9_2 = L7_2.controller
      L10_2 = L9_2
      L9_2 = L9_2.StartAnimation
      L11_2 = "Start"
      L12_2 = 1
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = L7_2.controller
      L10_2 = L9_2
      L9_2 = L9_2.AddAnimation
      L11_2 = "Loop"
      L12_2 = 0
      L9_2(L10_2, L11_2, L12_2)
    else
      L9_2 = L7_2.controller
      L10_2 = L9_2
      L9_2 = L9_2.StartAnimation
      L11_2 = "Loop"
      L12_2 = 0
      L9_2(L10_2, L11_2, L12_2)
    end
  else
    L6_2.object = nil
    L7_2 = L5_2.Thread
    L8_2 = L7_2
    L7_2 = L7_2.Clear
    L7_2(L8_2)
  end
  L7_2 = nil
  L9_2 = A0_2
  L8_2 = A0_2.have_pass
  L8_2 = L8_2(L9_2)
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "bonus_value"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L10_2 = A0_2._def
  L10_2 = L10_2.tag
  if L10_2 ~= "fortune_chest" then
    L11_2 = L4_2
    L10_2 = L4_2.destroyAllChilds
    L10_2(L11_2)
    L10_2 = A0_2._def
    L10_2 = L10_2.drop_type
    if L10_2 then
      if L2_2 then
        L11_2 = A0_2
        L10_2 = A0_2.create_ready_drop
        L12_2 = L4_2
        L10_2 = L10_2(L11_2, L12_2)
        L7_2 = L10_2
      else
        L11_2 = A0_2
        L10_2 = A0_2.create_drop
        L12_2 = L4_2
        L10_2 = L10_2(L11_2, L12_2)
        L7_2 = L10_2
      end
    else
      L10_2 = A0_2._def
      L10_2 = L10_2.type
      L11_2 = L3_1.extra_reward_type
      L11_2 = L11_2.pair_chest
      if L10_2 == L11_2 then
        L10_2 = {}
        L10_2.scale = 1.9
        L11_2 = {}
        L11_2.x = -2
        L11_2.y = -2
        L10_2.position = L11_2
        L10_2.disabled = false
        L11_2 = L2_1.create_pair_chest_item
        L12_2 = L4_2
        L13_2 = A0_2._def
        L14_2 = L10_2
        L15_2 = true
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
        L11_2.inheritsPick = true
        L12_2 = TRSTR
        L7_2 = L12_2.pair_chest
        if L8_2 then
          L9_2.visible = true
          L9_2.caption = "#67EF54x2"
        end
      else
        L10_2 = A0_2._def
        L10_2 = L10_2.type
        L11_2 = L3_1.extra_reward_type
        L11_2 = L11_2.skillpoints
        if L10_2 == L11_2 then
          L10_2 = L2_1.create_skillpoints
          L11_2 = L4_2
          L12_2 = A0_2._def
          L13_2 = {}
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L12_2 = L10_2
          L11_2 = L10_2.setUserString
          L13_2 = "drop_to"
          L14_2 = "heroes"
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = L10_1
          L12_2 = L10_2
          L13_2 = L8_2
          L11_2(L12_2, L13_2)
          L11_2 = TRSTR
          L7_2 = L11_2.skillpoints
        else
          L10_2 = L2_1.create_reward_item
          L11_2 = L4_2
          L12_2 = {}
          L12_2.x = 0
          L12_2.y = 0
          L13_2 = A0_2._def
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L11_2 = L10_1
          L12_2 = L10_2
          L13_2 = L8_2
          L11_2(L12_2, L13_2)
          L11_2 = L3_1.reward_type
          L11_2 = L11_2._tostring
          L12_2 = A0_2._def
          L12_2 = L12_2.type
          L11_2 = L11_2[L12_2]
          L12_2 = TRSTR
          L7_2 = L12_2[L11_2]
          L13_2 = L10_2
          L12_2 = L10_2.setUserString
          L14_2 = "create_fireworks"
          L15_2 = L11_2
          L12_2(L13_2, L14_2, L15_2)
          L13_2 = L10_2
          L12_2 = L10_2.setUserString
          L14_2 = "item_amount"
          L15_2 = A0_2._def
          L15_2 = L15_2.amount
          L12_2(L13_2, L14_2, L15_2)
          L12_2 = A0_2._def
          L12_2 = L12_2.type
          L13_2 = L3_1.reward_type
          L13_2 = L13_2.item
          if L12_2 == L13_2 then
            L12_2 = L6_1.get_rune_spark_name
            L13_2 = A0_2._def
            L13_2 = L13_2.id
            L12_2 = L12_2(L13_2)
            L7_2 = L12_2
          end
        end
      end
    end
  else
    L10_2 = A0_2._fortune_chest_anim
    if not L10_2 then
      L10_2 = A0_2.widget
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "fortune_chest_container"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L5_1
      L11_2 = L11_2()
      L13_2 = L11_2
      L12_2 = L11_2.load
      L14_2 = {}
      L14_2.type = "fortune_chest"
      L14_2.animation_name = "/images/chests.nxa#fortune_chest"
      L14_2.widget = L10_2
      L14_2.shadow = false
      L15_2 = {}
      L16_2 = L10_2.width
      L16_2 = L16_2 * 0.5
      L17_2 = L10_2.height
      L17_2 = L17_2 * 0.8
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L14_2.pos = L15_2
      L14_2.scale = 0.36
      L12_2(L13_2, L14_2)
      A0_2._fortune_chest_anim = L11_2
      L12_2 = A0_2._fortune_chest_anim
      L13_2 = L12_2
      L12_2 = L12_2.play
      L14_2 = "static"
      L12_2(L13_2, L14_2)
    end
    if L8_2 then
      L9_2.visible = true
      L9_2.caption = "#67EF54x2"
    end
    L10_2 = TRSTR
    L7_2 = L10_2["chest.fortune_chest.desc"]
  end
  A0_2.popup_text = L7_2
  L10_2 = A0_2._def
  L10_2 = L10_2.drop_type
  if L10_2 and A1_2 then
    L10_2 = A0_2.skin_anim
    if not L10_2 then
      L10_2 = A0_2.widget
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "anim_container"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = "casting.nxa"
      L12_2 = Sandbox
      L12_2 = L12_2.Container
      L12_2 = L12_2()
      L14_2 = L12_2
      L13_2 = L12_2.GetTransformModificator
      L13_2 = L13_2(L14_2)
      L14_2 = Sandbox
      L14_2 = L14_2.Vector2f
      L15_2 = L10_2.width
      L15_2 = L15_2 * 0.5
      L16_2 = L10_2.height
      L16_2 = L16_2 * 0.5
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.Translate = L14_2
      L14_2 = L7_1.load_skeleton_animation
      L15_2 = {}
      L15_2.scale = 0.1
      L15_2.shared = true
      L16_2 = "/images/animations/"
      L17_2 = L11_2
      L16_2 = L16_2 .. L17_2
      L15_2.skelet = L16_2
      L14_2 = L14_2(L15_2)
      L10_2.object = L12_2
      L16_2 = L12_2
      L15_2 = L12_2.AddObject
      L17_2 = L14_2.container
      L15_2(L16_2, L17_2)
      A0_2.skin_anim = L14_2
      L15_2 = A0_2._window
      L15_2 = L15_2.thread
      L16_2 = L15_2
      L15_2 = L15_2.AddThread
      L17_2 = A0_2.skin_anim
      L17_2 = L17_2.controller
      L15_2(L16_2, L17_2)
    end
    L10_2 = A0_2.skin_anim
    L10_2 = L10_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = "Start"
    L13_2 = 1
    L10_2(L11_2, L12_2, L13_2)
  end
end

L8_1.update_widget = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.fortune
  L2_2 = L1_2.rewards
  L2_2 = L2_2.next_reward
  L3_2 = A0_2._def
  L3_2 = L3_2.variant
  L3_2 = L2_2 == L3_2
  return L3_2
end

L8_1.is_ready = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.fortune
  L3_2 = L1_2
  L2_2 = L1_2.have_pass
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L8_1.have_pass = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.popup_text
  if not L1_2 then
    L1_2 = ""
  end
  return L1_2
end

L8_1.get_popup_text = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = A0_2._def
  L3_2 = L3_2.drop_type
  L4_2 = L3_1.drop_type
  L4_2 = L4_2.soul_stone
  L3_2 = L3_2 == L4_2
  if L3_2 then
    L4_2 = L1_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.fortune
    L5_2 = {}
    L6_2 = A0_2._def
    L6_2 = L6_2.drop_type
    L5_2.drop_type = L6_2
    L6_2 = A0_2._def
    L6_2 = L6_2.quality
    L5_2.quality = L6_2
    L6_2 = A0_2._def
    L6_2 = L6_2.amount
    L5_2.count = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.generate_reward
    L8_2 = L1_1.instance
    L9_2 = {}
    L9_2.drop_def = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L2_1.create_reward_item
    L8_2 = A1_2
    L9_2 = {}
    L9_2.x = 0
    L9_2.y = 0
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L6_1.get_item_full_descr
    L9_2 = L6_2.id
    L8_2 = L8_2(L9_2)
    L2_2 = L8_2
    L9_2 = L7_2
    L8_2 = L7_2.setUserString
    L10_2 = "drop_to"
    L11_2 = "heroes"
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L10_1
    L9_2 = L7_2
    L11_2 = A0_2
    L10_2 = A0_2.have_pass
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
  return L2_2
end

L8_1.create_ready_drop = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = nil
  L3_2 = A0_2._def
  L3_2 = L3_2.drop_type
  L4_2 = L3_1.drop_type
  L4_2 = L4_2.soul_stone
  L3_2 = L3_2 == L4_2
  if L3_2 then
    L4_2 = A0_2._def
    L4_2 = L4_2.drop_type
    L5_2 = L3_1.drop_type
    L5_2 = L5_2.legend_soul_stone
    L4_2 = L4_2 == L5_2
    L6_2 = A1_2
    L5_2 = A1_2.createWidget
    L7_2 = "Widget"
    L8_2 = "nx_item_drop_36x36"
    L9_2 = MyGUI
    L9_2 = L9_2.IntCoord
    L10_2 = 5
    L11_2 = 0
    L12_2 = 39
    L13_2 = 39
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = MyGUI
    L10_2 = L10_2.Align
    L10_2 = L10_2()
    L11_2 = ""
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L7_2 = L5_2
    L6_2 = L5_2.findSkinWidget
    L8_2 = "icon"
    L6_2 = L6_2(L7_2, L8_2)
    if L4_2 then
      L7_2 = images
      L7_2 = L7_2.icons
      L7_2 = L7_2.loot
      L7_2 = L7_2.icon_legend_sphere
      if L7_2 then
        goto lbl_56
      end
    end
    L7_2 = images
    L7_2 = L7_2.icons
    L7_2 = L7_2.loot
    L7_2 = L7_2.icon_sphere
    ::lbl_56::
    L6_2.image = L7_2
    L9_2 = L5_2
    L8_2 = L5_2.findSkinWidget
    L10_2 = "x_value"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = "x"
    L10_2 = A0_2._def
    L10_2 = L10_2.amount
    L9_2 = L9_2 .. L10_2
    L8_2.caption = L9_2
    L10_2 = L8_2
    L9_2 = L8_2.setProperty
    L11_2 = "FontName"
    L12_2 = "ng_main_14_ol"
    L9_2(L10_2, L11_2, L12_2)
    if L4_2 then
      L9_2 = TRSTR
      L9_2 = L9_2["fortune.popup.legend_soul_stone"]
      if L9_2 then
        goto lbl_77
        L2_2 = L9_2 or L2_2
      end
    end
    L9_2 = TRSTR
    L2_2 = L9_2["fortune.popup.soul_stone"]
    ::lbl_77::
    L10_2 = L5_2
    L9_2 = L5_2.setUserString
    L11_2 = "drop_to"
    L12_2 = "heroes"
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = L10_1
    L10_2 = L5_2
    L12_2 = A0_2
    L11_2 = A0_2.have_pass
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  return L2_2
end

L8_1.create_drop = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.widget
  L2_2.position = A1_2
end

L8_1.update_position = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = -20
  L3_2 = 0.7
  L4_2 = 0.5
  L5_2 = A0_2.widget
  L5_2 = L5_2.width
  L6_2 = A0_2._window
  L6_2 = L6_2.items
  L7_2 = A0_2._id
  L7_2 = L7_2 - 1
  L7_2 = L6_2[L7_2]
  L8_2 = 0
  if L7_2 then
    L9_2 = L7_2.widget
    L9_2 = L9_2.left
    L10_2 = L7_2.widget
    L10_2 = L10_2.width
    L11_2 = L7_2._tr
    L11_2 = L11_2.Scale
    L10_2 = L10_2 * L11_2
    L9_2 = L9_2 + L10_2
    L10_2 = L7_2._tr
    L10_2 = L10_2.Scale
    L10_2 = 1 - L10_2
    L10_2 = L10_2 * 0.5
    L11_2 = L7_2._base
    L11_2 = L11_2.width
    L10_2 = L10_2 * L11_2
    L11_2 = L9_2 + L10_2
    L12_2 = A0_2._window
    L12_2 = L12_2._item_step
    L8_2 = L11_2 + L12_2
  end
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L10_2 = A1_2.scroll
  L10_2 = L8_2 - L10_2
  L11_2 = nil
  if 0 <= L10_2 and L9_2 >= L10_2 then
    L12_2 = math
    L12_2 = L12_2.abs
    L13_2 = L9_1
    L13_2 = L10_2 - L13_2
    L14_2 = L9_1
    L13_2 = L13_2 / L14_2
    L12_2 = L12_2(L13_2)
    L12_2 = 0.5 * L12_2
    L11_2 = 0.5 - L12_2
  else
    L11_2 = 0
  end
  L12_2 = math
  L12_2 = L12_2.pi
  L12_2 = L11_2 * L12_2
  L13_2 = A0_2._tr
  L14_2 = math
  L14_2 = L14_2.abs
  L15_2 = 1 - L3_2
  L16_2 = math
  L16_2 = L16_2.sin
  L17_2 = L12_2
  L16_2 = L16_2(L17_2)
  L15_2 = L15_2 * L16_2
  L14_2 = L14_2(L15_2)
  L14_2 = L3_2 + L14_2
  L13_2.Scale = L14_2
  L13_2 = A0_2._cl
  L14_2 = math
  L14_2 = L14_2.abs
  L15_2 = 1 - L4_2
  L16_2 = math
  L16_2 = L16_2.sin
  L17_2 = L12_2
  L16_2 = L16_2(L17_2)
  L15_2 = L15_2 * L16_2
  L14_2 = L14_2(L15_2)
  L14_2 = L4_2 + L14_2
  L13_2.Alpha = L14_2
  L13_2 = A0_2._tr
  L13_2 = L13_2.Scale
  L13_2 = 1 - L13_2
  L13_2 = L13_2 * 0.5
  L14_2 = A0_2._base
  L14_2 = L14_2.width
  L13_2 = L13_2 * L14_2
  L14_2 = math
  L14_2 = L14_2.max
  L15_2 = L8_2 - L13_2
  L16_2 = 0
  L14_2 = L14_2(L15_2, L16_2)
  L8_2 = L14_2
  L15_2 = A0_2
  L14_2 = A0_2.update_position
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = L8_2
  L18_2 = 0
  L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
  L14_2(L15_2, L16_2, L17_2, L18_2)
  L14_2 = A0_2._tr
  L14_2 = L14_2.Scale
  L14_2 = L5_2 * L14_2
  L15_2 = L8_2 + L14_2
  L16_2 = A1_2.scroll
  L15_2 = L15_2 - L16_2
  L15_2 = L2_2 <= L15_2
  A0_2.is_visual = L15_2
  L15_2 = A0_2.is_visual
  return L15_2
end

L8_1.update_visual = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._def
  L3_2 = A0_2._def
  L3_2 = L3_2.amount
  L3_2 = L3_2 * A1_2
  L2_2.amount = L3_2
end

L8_1.update_data = L11_1
return L8_1
