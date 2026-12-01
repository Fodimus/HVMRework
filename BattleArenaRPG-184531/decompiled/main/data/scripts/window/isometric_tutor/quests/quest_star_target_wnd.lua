local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.animation"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.season_battle.reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.challenge.all_rewards_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.unit_utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.constants"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "quest_star_target"
L16_1 = 100005

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.model = A1_2
  L2_2 = A0_2.model
  L2_2 = L2_2.def
  A0_2.quest_def = L2_2
  A0_2.layout = "ui/tutorial/quest_star_window.layout"
  A0_2.time = 0
  A0_2.pointer = false
end

L15_1._init = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.model
  if not L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.scene
  if L2_2 then
    L2_2 = A0_2.scene
    L2_2 = L2_2.name
    if L2_2 == "IsometricQuestlScene" then
      A0_2.quest_scene = true
  end
  else
    L2_2 = A0_2.scene
    if L2_2 then
      L2_2 = A0_2.scene
      L2_2 = L2_2.name
      if L2_2 == "IsometricTutorialScene" then
        A0_2.tutorial_scene = true
      end
    end
  end
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.get_extra_data
  L4_2 = L1_2.def
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.unit_id
  L16_1 = L3_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_2.def
  L5_2 = L5_2.line_quest
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.rewards
    if L9_2 then
      L9_2 = ipairs
      L10_2 = L8_2.rewards
      L10_2 = L10_2.rewards
      L10_2 = L10_2.by_num_sorted
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L3_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    end
  end
  A0_2._rewards = L3_2
  L4_2 = L10_1
  L5_2 = A0_2.root
  L6_2 = "legend_packs"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.hero_popup = L4_2
  L4_2 = L11_1
  L5_2 = A0_2.root
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.all_rewards_popup = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.setup_window
  L4_2(L5_2)
  L4_2 = A0_2.pointer
  if L4_2 then
    L4_2 = L2_1.instance
    L4_2 = L4_2.advisor
    L5_2 = L4_2
    L4_2 = L4_2.show_pointer
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "go"
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  end
end

L15_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.setup_background_file
  L2_2 = "gamedata/art/isometric_tutorial/quest_star"
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "background_obj"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_progress
  L1_2(L2_2)
end

L15_1.setup_window = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L4_1.units
  L1_2 = L1_2.by_id
  L2_2 = L16_1
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.load_unit
  L4_2 = L16_1
  L2_2(L3_2, L4_2)
  L2_2 = L3_1.get_unit_name
  L3_2 = L16_1
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_name"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L3_2 = L6_1.get_ideal
  L4_2 = L16_1
  L5_2 = 1
  L6_2 = 1
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.stars = 1
  L4_2 = L5_1.fill_layout
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_cell_touch"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L7_2 = {}
  L4_2(L5_2, L6_2, L7_2)
end

L15_1.setup_hero = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_obj"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L8_1.create_delayed_container
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = -50
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.object = L3_2
  L4_2 = L9_1.load_skeleton_animation
  L5_2 = {}
  L5_2.skelet = "/images/animations/isometric_tutorial_quest_star.nxa"
  L5_2.shared = true
  L5_2.scale = 0.4
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.controller
  L5_2(L6_2, L7_2)
  L5_2 = L4_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "Idle"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  A0_2._skeleton = L4_2
  L6_2 = L3_2
  L5_2 = L3_2.AddObject
  L7_2 = L4_2.container
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.realign_anim
  L5_2(L6_2)
end

L15_1.load_unit = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2._skeleton
  if not L1_2 then
    return
  end
  L1_2 = {}
  L1_2.x = 22.28
  L1_2.y = -2
  L1_2.w = 627.72
  L1_2.h = 707.5
  L2_2 = 0.4
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.borders
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L3_2.left
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.top
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.width
  L6_2 = L6_2 + L4_2
  L7_2 = L3_2.right
  if not L7_2 then
    L7_2 = L4_2
  end
  L6_2 = L6_2 + L7_2
  L7_2 = A0_2.root
  L7_2 = L7_2.height
  L7_2 = L7_2 + L5_2
  L8_2 = L3_2.bottom
  if not L8_2 then
    L8_2 = L5_2
  end
  L7_2 = L7_2 + L8_2
  L8_2 = L1_2.x
  L8_2 = L8_2 * L2_2
  L9_2 = L1_2.y
  L9_2 = L9_2 * L2_2
  L10_2 = L1_2.y
  L11_2 = L1_2.h
  L10_2 = L10_2 + L11_2
  L10_2 = L10_2 * L2_2
  L10_2 = 320 - L10_2
  L11_2 = -L4_2
  L12_2 = L6_2 * 0.5
  L11_2 = L11_2 + L12_2
  L11_2 = L11_2 + 20
  L12_2 = math
  L12_2 = L12_2.max
  L13_2 = 1
  L14_2 = L6_2 * 0.5
  L14_2 = L14_2 + 20
  L14_2 = L14_2 - L8_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = math
  L13_2 = L13_2.max
  L14_2 = 1
  L15_2 = L7_2 - L9_2
  L15_2 = L15_2 - L10_2
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = math
  L14_2 = L14_2.min
  L15_2 = L1_2.w
  L15_2 = L12_2 / L15_2
  L16_2 = L1_2.h
  L16_2 = L13_2 / L16_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = -L5_2
  L15_2 = L15_2 + L9_2
  L16_2 = L1_2.h
  L16_2 = L16_2 * L14_2
  L16_2 = L13_2 - L16_2
  L16_2 = L16_2 * 0.5
  L15_2 = L15_2 + L16_2
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "hero_obj"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L16_2.absoluteLeft
  L18_2 = A0_2.root
  L18_2 = L18_2.absoluteLeft
  L17_2 = L17_2 - L18_2
  L18_2 = L16_2.absoluteTop
  L19_2 = A0_2.root
  L19_2 = L19_2.absoluteTop
  L18_2 = L18_2 - L19_2
  L19_2 = A0_2._skeleton
  L19_2 = L19_2.container
  L20_2 = L19_2
  L19_2 = L19_2.GetTransformModificator
  L19_2 = L19_2(L20_2)
  L19_2.Scale = L14_2
  L20_2 = L1_2.x
  L21_2 = L1_2.w
  L20_2 = L20_2 + L21_2
  L20_2 = L20_2 * L14_2
  L20_2 = L11_2 - L20_2
  L20_2 = L20_2 - L17_2
  L19_2.TranslateX = L20_2
  L20_2 = L1_2.y
  L20_2 = L20_2 * L14_2
  L20_2 = L15_2 - L20_2
  L20_2 = L20_2 - L18_2
  L19_2.TranslateY = L20_2
end

L15_1.realign_anim = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.resize_hero_back
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "background_obj"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.realign_anim
  L1_2(L2_2)
end

L15_1.on_screen_resize = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.get_user_campaign_stars
  L1_2 = L1_2(L2_2)
  L2_2 = 0
  L3_2 = 0
  L4_2 = A0_2.model
  L5_2 = L4_2
  L4_2 = L4_2.dump
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = L4_2.progress_data
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == "complete" then
      L3_2 = L3_2 + 1
    end
  end
  L5_2 = ipairs
  L6_2 = A0_2.quest_def
  L6_2 = L6_2.line_quest
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L8_2 <= L3_2
    L11_2 = L2_2
    L12_2 = L4_1
    L13_2 = L12_2
    L12_2 = L12_2.get_extra_data
    L14_2 = L9_2
    L12_2 = L12_2(L13_2, L14_2)
    L2_2 = L12_2.amount
    L13_2 = L12_2.amount
    L14_2 = L1_2 - L11_2
    L15_2 = L2_2 - L11_2
    L16_2 = A0_2.root
    L17_2 = L16_2
    L16_2 = L16_2.findWidget
    L18_2 = "progress_step_"
    L19_2 = L8_2
    L18_2 = L18_2 .. L19_2
    L16_2 = L16_2(L17_2, L18_2)
    if L16_2 then
      L17_2 = L14_2 / L15_2
      if 1 < L17_2 then
        L17_2 = 1
      end
      L19_2 = L16_2
      L18_2 = L16_2.findWidget
      L20_2 = "progress"
      L18_2 = L18_2(L19_2, L20_2)
      L20_2 = L18_2
      L19_2 = L18_2.findWidget
      L21_2 = "track"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = {}
      L21_2 = L18_2.width
      L21_2 = L17_2 * L21_2
      L22_2 = L19_2.left
      L21_2 = L21_2 - L22_2
      L22_2 = L19_2.height
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L19_2.size = L20_2
      if L10_2 then
        L21_2 = L16_2
        L20_2 = L16_2.findWidget
        L22_2 = "lable"
        L20_2 = L20_2(L21_2, L22_2)
        L20_2.caption = ""
      else
        L21_2 = L16_2
        L20_2 = L16_2.findWidget
        L22_2 = "lable"
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = L2_2
        L22_2 = TRSTR
        L22_2 = L22_2.icon_star
        L21_2 = L21_2 .. L22_2
        L20_2.caption = L21_2
      end
    end
    L18_2 = L16_2
    L17_2 = L16_2.findWidget
    L19_2 = "hex_counter_"
    L20_2 = L8_2
    L19_2 = L19_2 .. L20_2
    L17_2 = L17_2(L18_2, L19_2)
    if L17_2 then
      L19_2 = L17_2
      L18_2 = L17_2.eventMouseButtonClick
      
      function L20_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = L13_2
        L2_3 = L1_2
        if L1_3 > L2_3 then
          L1_3 = L0_1.format
          L2_3 = {}
          L3_3 = TRSTR
          L3_3 = L3_3["isometric_quest.line_star_wnd.popup_user_stars"]
          L4_3 = L1_2
          L2_3.have = L4_3
          L4_3 = L13_2
          L2_3.need = L4_3
          L2_3[1] = L3_3
          L1_3 = L1_3(L2_3)
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.show_popup
          L4_3 = A0_3
          L5_3 = L1_3
          L2_3(L3_3, L4_3, L5_3)
        else
          L1_3 = L10_2
          if L1_3 then
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.show_popup
            L3_3 = A0_3
            L4_3 = TRSTR
            L4_3 = L4_3["exercises.complete"]
            L1_3(L2_3, L3_3, L4_3)
          else
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.show_popup
            L3_3 = A0_3
            L4_3 = TRSTR
            L4_3 = L4_3["isometric_quest.line_star_wnd.popup_go_to_rune"]
            L1_3(L2_3, L3_3, L4_3)
          end
        end
      end
      
      L18_2(L19_2, L20_2)
    end
    L19_2 = L16_2
    L18_2 = L16_2.findWidget
    L20_2 = "item_animation"
    L18_2 = L18_2(L19_2, L20_2)
    if L18_2 then
      L19_2 = L8_1.create_legend_animation
      L20_2 = L16_2
      L21_2 = A0_2.thread
      L22_2 = {}
      L22_2.scale = 0.3
      L19_2(L20_2, L21_2, L22_2)
      L19_2 = L1_2 >= L13_2 and L8_2 > L3_2
      L18_2.visible = L19_2
      L19_2 = A0_2.pointer
      if not L19_2 then
        L19_2 = L18_2.visible
      end
      A0_2.pointer = L19_2
    end
    L20_2 = L16_2
    L19_2 = L16_2.findWidget
    L21_2 = "check"
    L19_2 = L19_2(L20_2, L21_2)
    if L19_2 then
      L19_2.visible = L10_2
    end
  end
  L5_2 = A0_2.model
  L5_2 = L5_2.state
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "go"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.tutorial_scene
  if L7_2 then
    L6_2.stateSelected = true
    L7_2 = TRSTR
    L7_2 = L7_2["season_battle_start.start"]
    L6_2.caption = L7_2
  else
    L6_2.stateSelected = false
    L7_2 = A0_2.quest_scene
    if L7_2 then
      A0_2.pointer = nil
      L7_2 = L13_1.quest_state
      L7_2 = L7_2.active
      L7_2 = L5_2 == L7_2
      L6_2.stateSelected = L7_2
      L7_2 = L13_1.quest_state
      L7_2 = L7_2.taken
      if L5_2 == L7_2 then
        L7_2 = TRSTR
        L7_2 = L7_2.take
        L6_2.caption = L7_2
        L6_2.stateSelected = true
      end
    else
      L7_2 = L13_1.quest_state
      L7_2 = L7_2.complete
      L7_2 = L5_2 == L7_2
      L6_2.stateSelected = L7_2
    end
  end
end

L15_1.update_progress = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 < 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L15_1.update = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2.rewards_unavailable = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_img"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "plus"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_name"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_cell_touch"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 88
  L4_2 = L1_2.top
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
end

L15_1.set_rewards_unavailable = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.started_at
  L5_2 = L3_2.def
  L5_2 = L5_2.line_time
  L4_2 = L4_2 + L5_2
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L5_2 = L4_2 - L5_2
  if L5_2 < 0 then
    L1_2.visible = false
    L6_2 = A0_2.rewards_unavailable
    if not L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.set_rewards_unavailable
      L6_2(L7_2)
    end
  else
    L6_2 = L7_1.timediff_tostring
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L2_2.caption = L6_2
  end
end

L15_1.update_timer = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.rewards_unavailable
  if L2_2 then
    L2_2 = {}
    L3_2 = L3_1.colors
    L3_2 = L3_2.insufficient
    L2_2.color = L3_2
    L3_2 = TRSTR
    L3_2 = L3_2["isometric_quest.temp_rewards.unavailable_title"]
    L2_2.title = L3_2
    L3_2 = TRSTR
    L3_2 = L3_2["isometric_quest.temp_rewards.unavailable_text"]
    L2_2.description = L3_2
    L3_2 = A0_2.hero_popup
    L4_2 = L3_2
    L3_2 = L3_2.update_info
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.hero_popup
    L3_2 = L3_2.root
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    return
  end
  L2_2 = A0_2.all_rewards_popup
  L3_2 = L2_2
  L2_2 = L2_2.update_info
  L4_2 = A0_2._rewards
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.all_rewards_popup
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "title"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = TRSTR
    L3_2 = L3_2["isometric_quest.temp_rewards.popup_title"]
    L2_2.caption = L3_2
  end
  L3_2 = A0_2.all_rewards_popup
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L15_1.on_chest_img_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 1
  L3_2 = {}
  L4_2 = L12_1.is_premium
  L5_2 = L16_1
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L3_1.get_legend_hero_color
    L5_2 = L5_2()
    if L5_2 then
      goto lbl_13
    end
  end
  L5_2 = "#ffffff"
  ::lbl_13::
  L3_2.color = L5_2
  L5_2 = L3_1.get_hero_name
  L6_2 = L16_1
  L5_2 = L5_2(L6_2)
  L3_2.title = L5_2
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["high_hero_packs.caption"]
  L8_2 = L2_2
  L9_2 = TRSTR
  L9_2 = L9_2.icon_star
  L8_2 = L8_2 .. L9_2
  L6_2.stars_count = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L3_2.description = L5_2
  L5_2 = A0_2.hero_popup
  L6_2 = L5_2
  L5_2 = L5_2.update_info
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.hero_popup
  L5_2 = L5_2.root
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
end

L15_1.on_hero_cell_touch_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L14_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_popup = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.all_rewards_popup
  if L1_2 then
    L1_2 = A0_2.all_rewards_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L2_1.instance
  L1_2 = L1_2.advisor
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.tutorial_scene
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  else
    L2_2 = A1_2.stateSelected
    if not L2_2 then
      L2_2 = A0_2.quest_scene
      if L2_2 then
        L2_2 = TRSTR
        L2_2 = L2_2["isometric_quest.line_star_wnd.popup_runes"]
        if L2_2 then
          goto lbl_19
        end
      end
      L2_2 = TRSTR
      L2_2 = L2_2["isometric_quest.line_star_wnd.popup_stars"]
      ::lbl_19::
      L4_2 = A0_2
      L3_2 = A0_2.show_popup
      L5_2 = A1_2
      L6_2 = L2_2
      L3_2(L4_2, L5_2, L6_2)
      return
    end
    L2_2 = require
    L3_2 = "ui.scene_manager"
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.quest_scene
    if L3_2 then
      L3_2 = A0_2.model
      L3_2 = L3_2.state
      L4_2 = L13_1.quest_state
      L4_2 = L4_2.taken
      if L3_2 == L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.close
        L3_2(L4_2)
      else
        L3_2 = L2_2.current_scene
        L4_2 = L3_2
        L3_2 = L3_2.drop_modals
        L3_2(L4_2)
        L4_2 = L2_2
        L3_2 = L2_2.present
        L5_2 = "CampaignScene"
        L3_2(L4_2, L5_2)
      end
    else
      L3_2 = L2_1.instance
      L3_2 = L3_2.isometric_tutorial
      L4_2 = L3_2
      L3_2 = L3_2.get_quests_map_progress_data
      L3_2 = L3_2(L4_2)
      L4_2 = L2_2.current_scene
      L5_2 = L4_2
      L4_2 = L4_2.drop_modals
      L4_2(L5_2)
      L5_2 = L2_2
      L4_2 = L2_2.present
      L6_2 = "IsometricQuestlScene"
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L15_1.on_go_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_close_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_user_campaign_stars
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["isometric_quest.line_star_wnd.user_stars"]
  L4_2.have = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.show_popup
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L15_1.on_star_hex_MouseButtonClick = L17_1
return L15_1
