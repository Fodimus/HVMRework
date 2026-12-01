local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.context"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.unit_utils"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "waterfall_offer_pet_modal"

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/waterfall_offer/offer_window_pet.layout"
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepear_rewards
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.select_units
  L3_2 = 1
  L1_2(L2_2, L3_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._offer
  L2_2 = L1_2
  L1_2 = L1_2.get_rewards
  L1_2, L2_2 = L1_2(L2_2)
  A0_2.rewards = L1_2
  A0_2.variants = L2_2
end

L12_1.set_data = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["waterfall.pet_offer.title"]
  return L1_2
end

L12_1.title_text = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "main_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/waterfall/pet_back.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "sub_bg_light"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sub_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/waterfall/separator.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "center_title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["waterfall.pet_offer.title2"]
  L3_2.caption = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "buy_info"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["waterfall.pet_offer.info"]
  L4_2.caption = L5_2
end

L12_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "sub_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L12_1.update_data = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A2_2 then
    return
  end
  L6_2 = L12_1.baseclass
  L6_2 = L6_2.drop_rewards
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L12_2 = A5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

L12_1.drop_rewards = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.index = A1_2
  L2_2 = assert
  L3_2 = A0_2.variants
  L3_2 = L3_2[A1_2]
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_with_stone
  L5_2 = L2_2.hero_stone
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.hero_def = L3_2
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_pet_with_stone
  L5_2 = L2_2.pet_stone
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.pet_def = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_units
  L3_2(L4_2)
end

L12_1.select_units = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.index
  L1_2 = L1_2 - 1
  if L1_2 < 1 then
    L2_2 = A0_2.variants
    L1_2 = #L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.select_units
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L12_1.on_window_prev_pressed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.index
  L1_2 = L1_2 + 1
  L2_2 = A0_2.variants
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  L3_2 = A0_2
  L2_2 = A0_2.select_units
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L12_1.on_window_next_pressed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.evolve_levels
  L1_2 = L1_2.by_id_sorted
  L2_2 = 1
  L3_2 = #L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    L6_2 = L6_2.summon_fragments
    if A0_2 < L6_2 then
      L6_2 = L5_2 - 1
      return L6_2
    end
  end
  L2_2 = #L1_2
  return L2_2
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.pets_evolve_levels
  L1_2 = L1_2.by_id_sorted
  L2_2 = 1
  L3_2 = #L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    L6_2 = L6_2.summon_fragments
    if A0_2 < L6_2 then
      L6_2 = L5_2 - 1
      return L6_2
    end
  end
  L2_2 = #L1_2
  return L2_2
end

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = ipairs
  L2_2 = A0_2.skeletons
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.thread
    L7_2 = L6_2
    L6_2 = L6_2.RemoveThread
    L8_2 = L5_2.controller
    L6_2(L7_2, L8_2)
  end
  L1_2 = {}
  A0_2.skeletons = L1_2
  L1_2 = {}
  L2_2 = "hero"
  L3_2 = "pet"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2
    L8_2 = "_def"
    L7_2 = L7_2 .. L8_2
    L7_2 = A0_2[L7_2]
    L7_2 = L7_2.skelet
    L8_2 = L6_1.get_skelet_fly_tr
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2 * 90
    L10_2 = L3_1.create_delayed_container
    L11_2 = {}
    L12_2 = {}
    L13_2 = 0
    L14_2 = -50
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.pos = L12_2
    L10_2 = L10_2(L11_2)
    L12_2 = L10_2
    L11_2 = L10_2.GetTransformModificator
    L11_2 = L11_2(L12_2)
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = L6_2
    L15_2 = "_scene"
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = true
    L13_2 = Sandbox
    L13_2 = L13_2.Vector2f
    L14_2 = L12_2.width
    L14_2 = L14_2 * 0.5
    L15_2 = L12_2.height
    L15_2 = L15_2 * 0.85
    L15_2 = L15_2 + L9_2
    L13_2 = L13_2(L14_2, L15_2)
    L11_2.Translate = L13_2
    L13_2 = L2_1
    L14_2 = L13_2
    L13_2 = L13_2.get_animations_info
    L15_2 = L7_2
    L13_2 = L13_2(L14_2, L15_2)
    if L6_2 == "pet" then
      L14_2 = 0.8
      if L14_2 then
        goto lbl_69
      end
    end
    L14_2 = 1
    ::lbl_69::
    L15_2 = L5_1.load_skeleton_animation
    L16_2 = {}
    L16_2.shared = true
    L16_2.skelet = L7_2
    L17_2 = L13_2.scale
    L17_2 = L17_2 * L14_2
    L16_2.scale = L17_2
    L15_2 = L15_2(L16_2)
    L16_2 = A0_2.thread
    L17_2 = L16_2
    L16_2 = L16_2.AddThread
    L18_2 = L15_2.controller
    L16_2(L17_2, L18_2)
    L16_2 = L15_2.controller
    L17_2 = L16_2
    L16_2 = L16_2.StartAnimation
    L18_2 = "Idle"
    L19_2 = 0
    L16_2(L17_2, L18_2, L19_2)
    L17_2 = L10_2
    L16_2 = L10_2.AddObject
    L18_2 = L15_2.container
    L16_2(L17_2, L18_2)
    L12_2.object = L10_2
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A0_2.skeletons
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pet_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "pet."
  L5_2 = A0_2.pet_def
  L5_2 = L5_2.id
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "hero."
  L6_2 = A0_2.hero_def
  L6_2 = L6_2.id
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L4_2 = 0
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A0_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.category
    if L11_2 == "soul_stones" then
      L5_2 = L10_2.amount
    else
      L11_2 = L10_2.category
      if L11_2 == "pet_soul_stones" then
        L4_2 = L10_2.amount
      end
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pet_info"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L14_1
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["pet_offer.pet_stars.text"]
  L9_2.stars_count = L7_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L6_2.caption = L8_2
  L8_2 = L13_1
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "hero_info"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L11_1.is_premium
  L11_2 = A0_2.hero_def
  L11_2 = L11_2.id
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L10_2 = "campaign_bp_stars_count.caption"
    if L10_2 then
      goto lbl_170
    end
  end
  L10_2 = "high_hero_packs.item.text"
  ::lbl_170::
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2[L10_2]
  L12_2.stars_count = L8_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L9_2.caption = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.update_rewards
  L11_2(L12_2)
end

L12_1.update_units = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.skeletons
  L2_2 = L2_2[1]
  L3_2 = A0_2.skeletons
  L3_2 = L3_2[2]
  if L2_2 then
    L4_2 = A0_2.hero_def
    L4_2 = L4_2.tap_preview_anim
    if L4_2 == "" then
      L4_2 = "Cheer"
      if L4_2 then
        goto lbl_16
      end
    end
    L4_2 = A0_2.hero_def
    L4_2 = L4_2.tap_preview_anim
    ::lbl_16::
    L5_2 = L2_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = L4_2
    L8_2 = 1
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L2_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.AddAnimation
    L7_2 = "Idle"
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  end
  if L3_2 then
    L4_2 = L3_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.StartAnimation
    L6_2 = "atk"
    L7_2 = 1
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L3_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.AddAnimation
    L6_2 = "Idle"
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
  end
end

L12_1.on_tap_hero_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.rewards
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = L6_2.type
    L7_2.type = L8_2
    L8_2 = L6_2.amount
    L7_2.amount = L8_2
    L8_2 = L6_2.category
    if L8_2 == "soul_stones" then
      L8_2 = A0_2.hero_def
      L8_2 = L8_2.soul_stone_id
      L7_2.id = L8_2
    else
      L8_2 = L6_2.category
      if L8_2 == "pet_soul_stones" then
        L8_2 = A0_2.pet_def
        L8_2 = L8_2.soul_stone_id
        L7_2.id = L8_2
      else
        L8_2 = L4_1.reward_type
        L8_2 = L8_2._tostring
        L9_2 = L7_2.type
        L8_2 = L8_2[L9_2]
        L7_2.resource_name = L8_2
      end
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  return L1_2
end

L12_1.get_rewards = L15_1

function L15_1(A0_2)
  local L1_2
end

L12_1.update_rewards_panel = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  A0_2._reward_widgets = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = 10
  L3_2 = L1_2.size
  L3_2 = L3_2.width
  L4_2 = 52
  L5_2 = A0_2.rewards
  L5_2 = #L5_2
  L6_2 = L4_2 * L5_2
  L6_2 = L3_2 - L6_2
  L7_2 = L5_2 - 1
  L7_2 = L2_2 * L7_2
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 / 2
  L7_2 = ipairs
  L8_2 = A0_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = MyGUI
    L12_2 = L12_2.LayoutManager
    L12_2 = L12_2.getInstancePtr
    L12_2 = L12_2()
    L13_2 = L12_2
    L12_2 = L12_2.loadLayout
    L14_2 = "ui/waterfall_offer/pet_reward_cell.layout"
    L15_2 = ""
    L16_2 = L1_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L12_2[1]
    L13_2 = {}
    L14_2 = L6_2
    L15_2 = 0
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.position = L13_2
    L14_2 = L12_2
    L13_2 = L12_2.findWidget
    L15_2 = "bg_art"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = application
    L14_2 = L14_2.resources
    L15_2 = L14_2
    L14_2 = L14_2.GetDelayedImage
    L16_2 = "gamedata/art/waterfall/frame_geks.nxi"
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.image = L14_2
    L14_2 = L12_2
    L13_2 = L12_2.findWidget
    L15_2 = "reward_item"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A0_2._reward_widgets
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = L6_2 + L4_2
    L6_2 = L14_2 + L2_2
    L15_2 = L12_2
    L14_2 = L12_2.eventMouseButtonClick
    
    function L16_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.get_rewards
      L1_3 = L1_3(L2_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.show_popup
      L4_3 = A0_3
      L5_3 = L10_2
      L5_3 = L1_3[L5_3]
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L14_2(L15_2, L16_2)
  end
end

L12_1.prepear_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._reward_widgets
    L7_2 = L7_2[L5_2]
    if L7_2 then
      L8_2 = L6_2.type
      L9_2 = L4_1.extra_reward_type
      L9_2 = L9_2.item
      if L8_2 == L9_2 then
        L8_2 = L7_1.fill_layout
        L9_2 = L7_2
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
      else
        L8_2 = L7_1.resource_cell
        L9_2 = L7_2
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
        L9_2 = L7_2
        L8_2 = L7_2.setUserString
        L10_2 = "resource"
        L11_2 = L6_2.resource_name
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
end

L12_1.update_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.show
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["guild.applying_command"]
  L2_2.text = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L2_2.offer_type = "pet"
  L3_2 = A0_2.index
  L2_2.variant = L3_2
  L3_2 = L10_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.exec_sync_command
  L5_2 = L9_1.waterfall_offer_set
  L6_2 = L2_2
  L5_2, L6_2 = L5_2(L6_2)
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.close
  L5_2(L6_2)
  if L3_2 and L4_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L12_1.pre_donate = L15_1
return L12_1
