local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.waterfall_offer.offer_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.unit_utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.icon"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "waterfall_offer_level_modal"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["waterfall.level_offer.title"]
  L4_2 = A0_2._offer
  L4_2 = L4_2.id
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L10_1.title_text = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._offer
  L2_2 = L1_2
  L1_2 = L1_2.get_offer_def
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_with_stone
  L4_2 = A0_2._offer
  L4_2 = L4_2.soul_stone
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.hero_def = L2_2
  L3_2 = ""
  L4_2 = 1
  L5_2 = L1_2.stars
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2
    L9_2 = TRSTR
    L9_2 = L9_2.icon_star
    L3_2 = L8_2 .. L9_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "second_title"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "second_title"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "hero."
  L7_2 = L2_2.id
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L6_2 = " #ffffff"
  L7_2 = " "
  L8_2 = L3_2
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.caption = L5_2
  L4_2 = L8_1.is_premium
  L5_2 = L2_2.id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L4_1.get_legend_hero_color
    L4_2 = L4_2()
    if L4_2 then
      goto lbl_50
    end
  end
  L4_2 = "#ffffff"
  ::lbl_50::
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "second_title"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.textColour = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "sub_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = 270
  L8_2 = 174
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.size = L6_2
  L6_2 = {}
  L7_2 = L5_2.size
  L7_2 = L7_2.width
  L7_2 = 347 - L7_2
  L7_2 = L7_2 / 2
  L8_2 = L5_2.position
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/waterfall/level_back.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.load_hero
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "tap_hero"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
end

L10_1.update_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = A0_2._offer
  L3_2 = L2_2
  L2_2 = L2_2.get_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = L5_1.extra_reward_type
    L8_2 = L8_2._tostring
    L9_2 = L7_2.type
    L8_2 = not L8_2 and L8_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L1_2
    L11_2 = {}
    L12_2 = L7_2.id
    L11_2.id = L12_2
    L12_2 = L7_2.type
    L11_2.type = L12_2
    L12_2 = L7_2.amount
    L11_2.count = L12_2
    L11_2.resource_name = L8_2
    L9_2(L10_2, L11_2)
  end
  return L1_2
end

L10_1.get_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  A1_2.visible = true
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "hero_scene"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.skelet
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "tap_hero"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonClick
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = A2_2.id
    L0_3(L1_3, L2_3)
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L6_1.create_delayed_container
  L6_2 = {}
  L7_2 = {}
  L8_2 = 0
  L9_2 = -50
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = L4_1.get_skelet_fly_tr
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L8_2 = L3_2.height
  L8_2 = L7_2 * L8_2
  L9_2 = Sandbox
  L9_2 = L9_2.Vector2f
  L10_2 = L3_2.width
  L10_2 = L10_2 * 0.5
  L11_2 = L3_2.height
  L11_2 = L11_2 * 0.85
  L11_2 = L11_2 + L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.Translate = L9_2
  L9_2 = L3_1.load_skeleton_animation
  L10_2 = {}
  L10_2.skelet = L4_2
  L10_2.shared = true
  L11_2 = L2_1
  L12_2 = L11_2
  L11_2 = L11_2.get_animations_info
  L13_2 = L4_2
  L11_2 = L11_2(L12_2, L13_2)
  L11_2 = L11_2.scale
  L11_2 = L11_2 * 1.3
  L10_2.scale = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = A0_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  L12_2 = L9_2.controller
  L10_2(L11_2, L12_2)
  L10_2 = L9_2.controller
  L11_2 = L10_2
  L10_2 = L10_2.StartAnimation
  L12_2 = "Idle"
  L13_2 = 0
  L10_2(L11_2, L12_2, L13_2)
  A0_2.animation = L9_2
  L3_2.object = L5_2
  L11_2 = L5_2
  L10_2 = L5_2.AddObject
  L12_2 = L9_2.container
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.fill_skills
  L10_2(L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.fill_tags
  L10_2(L11_2)
end

L10_1.load_hero = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.copy_list
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    if L6_2 == "doctor" then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = L1_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  L2_2 = A0_2.tags_popup
  if not L2_2 then
    L2_2 = L7_1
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
    A0_2.tags_popup = L2_2
  end
  L2_2 = L6_1.setup_tags_panel
  L3_2 = L1_2
  L2_2(L3_2)
end

L10_1.fill_tags = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = assert
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = #L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = {}
    L7_2.idx = L6_2
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.skill_id
    L7_2.id = L8_2
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.icon
    L7_2.icon = L8_2
    L8_2 = L2_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L7_2.def = L8_2
    L9_2 = L7_2.id
    L10_2 = A0_2.hero_def
    L10_2 = L10_2.basic_skill
    L10_2 = L10_2.id
    if L9_2 ~= L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = A0_2.skill_popup
  if not L3_2 then
    L3_2 = L7_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup2.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.skill_popup = L3_2
  end
  L3_2 = L6_1.setup_skill_panel
  L4_2 = L1_2
  L3_2(L4_2)
end

L10_1.fill_skills = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = L2_1.units
    L2_2 = L2_2.by_id
    L2_2 = L2_2[A1_2]
    if L2_2 then
      L3_2 = L2_2.tap_preview_anim
      if L3_2 == "" then
        L3_2 = "Cheer"
        if L3_2 then
          goto lbl_16
        end
      end
      L3_2 = L2_2.tap_preview_anim
      ::lbl_16::
      L4_2 = A0_2.animation
      L4_2 = L4_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.StartAnimation
      L6_2 = L3_2
      L7_2 = 1
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A0_2.animation
      L4_2 = L4_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.AddAnimation
      L6_2 = "Idle"
      L7_2 = 0
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L10_1.on_hero_click = L11_1
return L10_1
