local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.iap"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.vip.vip_shop_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.season_battle.reward_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.animation"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.rewards_info_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.unit_utils"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.notification_popup"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = require
L19_1 = "ui.modal_base"
L18_1, L19_1 = L18_1(L19_1)
L17_1 = L17_1(L18_1, L19_1)
L17_1.name = "legend_hero_modal"

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/legend_hero_offer/offer_window.layout"
  A0_2._index = 1
  A0_2._time = 1
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_action_info
  L3_2 = L3_2(L4_2)
  A0_2._action_info = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "offer_name"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._offer_name_w = L3_2
  L3_2 = A0_2._action_info
  L3_2 = L3_2.active
  if L3_2 then
    L3_2 = L12_1
    L4_2 = A0_2.root
    L3_2 = L3_2(L4_2)
    A0_2.item_popup = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.fill_window
    L3_2(L4_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
  end
end

L17_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._action_info
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._offer_name_w
  if L2_2 then
    L2_2 = A0_2._offer_name_w
    L3_2 = TRSTR
    L4_2 = "legend_hero_offer.name_"
    L5_2 = A0_2._action_info
    L5_2 = L5_2.hero_name
    L4_2 = L4_2 .. L5_2
    L3_2 = L3_2[L4_2]
    L2_2.caption = L3_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "special_offer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/common/offer_no_text.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_rewards
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_back
  L3_2(L4_2)
  L3_2 = L1_1.units
  L3_2 = L3_2.by_id
  L4_2 = A0_2._action_info
  L4_2 = L4_2.hero_id
  L3_2 = L3_2[L4_2]
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.find_default_skin
  L6_2 = L3_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L15_1.is_premium
  L6_2 = L3_2.id
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = "leg"
    if L5_2 then
      goto lbl_56
    end
  end
  L5_2 = L4_2.bg_name
  if not L5_2 then
    L5_2 = "gothic"
  end
  ::lbl_56::
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_stand"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/common/heroes_stands/hero_stand_"
  L10_2 = L5_2
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.fill_resonance
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.show_hero
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.setup_buy_button
  L6_2(L7_2)
end

L17_1.fill_window = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.get_hero_offer_back
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = "gamedata/art/backgrounds/"
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = A1_2
  end
  L5_2 = "_bg"
  L3_2 = L3_2 .. L4_2 .. L5_2
  return L3_2
end

L17_1.get_background_name = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = application
  L2_2 = L2_2.background_file
  L4_2 = A0_2
  L3_2 = A0_2.get_background_name
  L5_2 = A0_2._action_info
  L5_2 = L5_2.hero_name
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L3_2 = battle
  L3_2 = L3_2.Background
  if not L3_2 then
    L3_2 = Sandbox
    L3_2 = L3_2.Background
  end
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.Load
  L6_2 = L2_2
  L7_2 = application
  L7_2 = L7_2.resources
  L4_2(L5_2, L6_2, L7_2)
  L3_2.Filtered = true
  L3_2.Fullscreen = true
  L3_2.KeepAspect = true
  L3_2.Order = -1
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "background_obj"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.Width
  A0_2.bg_width = L5_2
  L5_2 = L0_1.iif
  L6_2 = L3_2.Height
  L6_2 = L6_2 == 0
  L7_2 = 720
  L8_2 = L3_2.Height
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2.bg_height = L5_2
  L6_2 = L1_2
  L5_2 = L1_2.AddObject
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L4_2.object = L1_2
  L6_2 = A0_2
  L5_2 = A0_2.animation_resize
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L10_2 = A0_2
  L9_2 = A0_2.add_anim
  L11_2 = "/images/animations/legend_hero_"
  L12_2 = A0_2._action_info
  L12_2 = L12_2.hero_name
  L13_2 = ".nxa"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L12_2 = {}
  L12_2.scale = L7_2
  L12_2.shared = true
  L13_2 = {}
  L14_2 = L5_2
  L15_2 = L6_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.position = L13_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L9_2.controller
  L11_2 = L10_2
  L10_2 = L10_2.StartAnimation
  L12_2 = "Loop"
  L13_2 = 0
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L1_2
  L10_2 = L1_2.AddObject
  L12_2 = L9_2.container
  L10_2(L11_2, L12_2)
  A0_2.hero_animation = L9_2
end

L17_1.setup_back = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.baseclass
  L2_2 = L1_2
  L1_2 = L1_2.on_screen_resize
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.animation_resize
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  L5_2 = A0_2.hero_animation
  if L5_2 then
    L5_2 = A0_2.hero_animation
    L5_2 = L5_2.transform
    L6_2 = {}
    L7_2 = L1_2
    L8_2 = L2_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.Translate = L6_2
    L5_2 = A0_2.hero_animation
    L5_2 = L5_2.transform
    L5_2.Scale = L3_2
  end
end

L17_1.on_screen_resize = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = application
  L1_2 = L1_2.size
  L1_2 = L1_2.width
  L2_2 = A0_2.bg_width
  L1_2 = L1_2 / L2_2
  if not L1_2 then
    L1_2 = application
    L1_2 = L1_2.size
    L1_2 = L1_2.width
  end
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L3_2 = A0_2.bg_height
  L2_2 = L2_2 / L3_2
  if not L2_2 then
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.height
  end
  L3_2 = 0
  L4_2 = 0
  if L1_2 > L2_2 then
    L2_2 = L1_2
    L5_2 = A0_2.bg_height
    if not L5_2 then
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.height
    end
    L5_2 = L5_2 * L1_2
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.height
    L5_2 = L5_2 - L6_2
    L5_2 = -L5_2
    L4_2 = L5_2 / 2
  elseif L1_2 < L2_2 then
    L1_2 = L2_2
    L5_2 = A0_2.bg_width
    if not L5_2 then
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.width
    end
    L5_2 = L5_2 * L2_2
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.width
    L5_2 = L5_2 - L6_2
    L5_2 = -L5_2
    L3_2 = L5_2 / 2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  L7_2 = L1_2
  L8_2 = L2_2
  return L5_2, L6_2, L7_2, L8_2
end

L17_1.animation_resize = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = L13_1.load_skeleton_animation
  L5_2 = {}
  L5_2.skelet = A1_2
  L6_2 = L3_2.shared
  L5_2.shared = L6_2
  L6_2 = L3_2.scale
  L5_2.scale = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.position
  if L5_2 then
    L5_2 = L4_2.transform
    L6_2 = {}
    L7_2 = L3_2.position
    L7_2 = L7_2[1]
    L8_2 = L3_2.position
    L8_2 = L8_2[2]
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.Translate = L6_2
  end
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.controller
  L5_2(L6_2, L7_2)
  return L4_2
end

L17_1.add_anim = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.legend_hero_offer
  L4_2 = L3_2
  L3_2 = L3_2.get_offer_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L1_2.model
    L4_2 = L4_2.actions
    L4_2 = L4_2.legend_hero_offer
    L5_2 = L4_2
    L4_2 = L4_2.get_offer_donate_id
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.donate_id = L4_2
    L4_2 = L3_2.def
    if L4_2 then
      L4_2 = L3_2.def
      L4_2 = L4_2.name
      if L4_2 then
        goto lbl_28
      end
    end
    L4_2 = "legend_hero_offer"
    ::lbl_28::
    L3_2.name = L4_2
    L4_2 = L1_1
    L5_2 = L4_2
    L4_2 = L4_2.get_unit_icon
    L6_2 = L3_2.hero_id
    L7_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2.hero_name = L4_2
  end
  return L3_2
end

L17_1.get_action_info = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tap_hero"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "hero_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.units
  L3_2 = L3_2.by_id
  L4_2 = A0_2._action_info
  L4_2 = L4_2.hero_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.skelet
  L5_2 = L9_1.get_skelet_fly_tr
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2.height
  L6_2 = L5_2 * L6_2
  L7_2 = A0_2.animation
  if L7_2 then
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.RemoveThread
    L9_2 = A0_2.animation
    L9_2 = L9_2.controller
    L7_2(L8_2, L9_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.add_anim
  L9_2 = L4_2
  L10_2 = {}
  L11_2 = L1_1
  L12_2 = L11_2
  L11_2 = L11_2.get_animations_info
  L13_2 = L4_2
  L11_2 = L11_2(L12_2, L13_2)
  L11_2 = L11_2.scale
  L11_2 = L11_2 * 1.1
  L10_2.scale = L11_2
  L10_2.shared = true
  L11_2 = {}
  L12_2 = L2_2.width
  L12_2 = L12_2 * 0.5
  L13_2 = L2_2.height
  L13_2 = L13_2 + L6_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.position = L11_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L7_2.container
  L2_2.object = L8_2
  L8_2 = L7_2.controller
  L9_2 = L8_2
  L8_2 = L8_2.StartAnimation
  L10_2 = "Idle"
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
  A0_2.animation = L7_2
  L9_2 = L1_2
  L8_2 = L1_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = w
    L0_3(L1_3, L2_3)
  end
  
  L8_2(L9_2, L10_2)
end

L17_1.show_hero = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = A0_2.animation
    L3_2 = L1_1.units
    L3_2 = L3_2.by_id
    L4_2 = A0_2._action_info
    L4_2 = L4_2.hero_id
    L3_2 = L3_2[L4_2]
    if L2_2 and L3_2 then
      L4_2 = L3_2.tap_preview_anim
      if L4_2 == "" then
        L4_2 = "atk"
        if L4_2 then
          goto lbl_21
        end
      end
      L4_2 = L3_2.tap_preview_anim
      ::lbl_21::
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
  end
end

L17_1.on_hero_click = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.legend_hero_offer
  L4_2 = L3_2
  L3_2 = L3_2.get_rewards
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = L3_2.rewards
  if L5_2 then
    L5_2 = ipairs
    L6_2 = L3_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L10_1.prepear_reward_data
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      L11_2 = A0_2.root
      L12_2 = L11_2
      L11_2 = L11_2.findWidget
      L13_2 = "reward_container_"
      L14_2 = L9_2.num
      L13_2 = L13_2 .. L14_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L10_1.fill_event_reward
      L13_2 = L11_2
      L14_2 = L10_2
      L15_2 = {}
      L15_2.is_small = true
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = L9_2.type
      L14_2 = L11_1.reward_type
      L14_2 = L14_2.item
      if L13_2 == L14_2 then
        L13_2 = L1_1.items
        L13_2 = L13_2.by_id
        L14_2 = L10_2.id
        L13_2 = L13_2[L14_2]
        if L13_2 then
          L14_2 = L13_2.category
          L15_2 = L11_1.item_category_types
          L15_2 = L15_2.soul_stone
          L14_2 = L14_2 == L15_2
          L16_2 = L11_2
          L15_2 = L11_2.setUserString
          L17_2 = "drop_to"
          L18_2 = "heroes"
          L15_2(L16_2, L17_2, L18_2)
        end
      end
      L14_2 = L12_2
      L13_2 = L12_2.findWidget
      L15_2 = "x_value"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.fontName = "ng_main_10_ol"
      L13_2.textAlign = "Center"
      L14_2 = MyGUI
      L14_2 = L14_2.IntPoint
      L15_2 = -2
      L16_2 = 27
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.position = L14_2
      L14_2 = MyGUI
      L14_2 = L14_2.IntSize
      L15_2 = 44
      L16_2 = 12
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.size = L14_2
      L14_2 = L6_1.setup_button_click
      L15_2 = L11_2
      
      function L16_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_popup
        L2_3 = L11_2
        L3_3 = L10_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L14_2(L15_2, L16_2)
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "gems_reward"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L1_2.ds
    L6_2 = L6_2.donate
    L7_2 = A0_2._action_info
    L7_2 = L7_2.donate_id
    L6_2 = L6_2[L7_2]
    L8_2 = L6_2
    L7_2 = L6_2.get_gems_for_purchase
    L9_2 = L2_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L11_1.reward_type
    L8_2 = L8_2.gems
    L9_2 = L7_1.resource_cell
    L10_2 = L5_2
    L11_2 = {}
    L12_2 = L8_1.int_to_string
    L13_2 = L7_2
    L12_2 = L12_2(L13_2)
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.amount = L12_2
    L12_2 = L11_1.reward_type
    L12_2 = L12_2._tostring
    L12_2 = L12_2[L8_2]
    L11_2.resource_name = L12_2
    L9_2(L10_2, L11_2)
    L9_2 = L10_1.get_reward_icon
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L11_2 = L5_2
      L10_2 = L5_2.setUserString
      L12_2 = "create_fireworks"
      L13_2 = L11_1.reward_type
      L13_2 = L13_2._tostring
      L13_2 = L13_2[L8_2]
      L10_2(L11_2, L12_2, L13_2)
      L11_2 = L5_2
      L10_2 = L5_2.setUserString
      L12_2 = "item_amount"
      L13_2 = L7_2
      L10_2(L11_2, L12_2, L13_2)
    end
    L11_2 = L5_2
    L10_2 = L5_2.eventMouseButtonPressed
    
    function L12_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_popup
      L3_3 = A0_3
      L4_3 = {}
      L4_3.string_type = "gems"
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L10_2(L11_2, L12_2)
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "hero_name"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L9_1.get_hero_name
    L12_2 = A0_2._action_info
    L12_2 = L12_2.hero_id
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
  end
end

L17_1.fill_rewards = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._action_info
  if L2_2 then
    L2_2 = A0_2._action_info
    L2_2 = L2_2.donate_id
    if L2_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    A0_2._lock_close = true
    L0_3 = L3_1.instance
    L0_3 = L0_3.model
    L0_3 = L0_3.actions
    L1_3 = A0_2._action_info
    L1_3 = L1_3.name
    L0_3 = L0_3[L1_3]
    L1_3 = L0_3
    L0_3 = L0_3.is_active
    L2_3 = L3_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3, L3_3, L4_3, L5_3, L6_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
    if L0_3 then
      L0_3 = L1_1.donate
      L0_3 = L0_3.by_id
      L1_3 = A0_2._action_info
      L1_3 = L1_3.donate_id
      L0_3 = L0_3[L1_3]
      L1_3 = L4_1.purchas_item_select
      L2_3 = L0_3
      L3_3 = A0_2
      L4_3 = A0_2.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "rewards"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        A0_2._need_close = true
      end
    end
    A0_2._lock_close = false
  end
  
  L2_2(L3_2, L4_2)
end

L17_1.on_buy_button_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "buy_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.donate
  L2_2 = L2_2.by_id
  L3_2 = A0_2._action_info
  L3_2 = L3_2.donate_id
  L2_2 = L2_2[L3_2]
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "vip_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["vip_shop.base_gems_format"]
  L7_2 = L8_1.int_to_string
  L8_2 = L2_2.vip_points
  L7_2 = L7_2(L8_2)
  L5_2.points = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "price_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1
  L5_2 = L4_2
  L4_2 = L4_2.get_localized_price
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.caption = L4_2
end

L17_1.setup_buy_button = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  if L3_2 then
    L3_2 = L14_1.get_reward_info
    L4_2 = A2_2
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.item_popup
    L5_2 = L4_2
    L4_2 = L4_2.update_info
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.item_popup
    L4_2 = L4_2.root
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L17_1.show_popup = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2
  L6_2 = L6_1.drop_rewards
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

L17_1.drop_rewards = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._time
    L3_2 = L3_2 - 1
    A0_2._time = L3_2
    L3_2 = A0_2._action_info
    if L3_2 then
      L3_2 = A0_2._action_info
      L3_2 = L3_2.end_at
      if not L3_2 then
        L3_2 = 0
      end
      L3_2 = L3_2 - L2_2
      if L3_2 < 0 then
        A0_2._need_close = true
      end
    end
    L3_2 = A0_2._need_close
    if L3_2 then
      L3_2 = A0_2._lock_close
      if not L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.close
        L3_2(L4_2)
      end
    end
  end
end

L17_1.update = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L17_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "resonance_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L15_1.is_unic
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.resonance_effect
  end
  L4_2 = not L3_2
  L4_2 = not L4_2
  L2_2.visible = L4_2
  if not L3_2 then
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "resonance_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1.get_skill_icon
  L6_2 = "resonance_"
  L7_2 = A1_2.id
  L8_2 = "_icon"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2(L6_2)
  L4_2.image = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "frame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.changeWidgetSkin
  L7_2 = "ng_hero_info_resonance_frame"
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.colour = "#ffffff"
  L5_2 = A0_2.skill_popup
  if not L5_2 then
    L5_2 = L16_1
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/common/notification_popup2.layout"
    L9_2 = ""
    L10_2 = A0_2.root
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L7_2 = {}
    L7_2.resizable = true
    L5_2 = L5_2(L6_2, L7_2)
    A0_2.skill_popup = L5_2
  end
  L5_2 = L6_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = A0_2.skill_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget_vert
    L3_3 = A0_3
    L4_3 = {}
    L5_3 = L9_1.get_resonance_name
    L6_3 = A1_2.id
    L5_3 = L5_3(L6_3)
    L4_3.name = L5_3
    L5_3 = L9_1.get_resonance_popup_descr
    L6_3 = A1_2
    L7_3 = L3_1.instance
    L7_3 = L7_3.model
    L7_3 = L7_3.heroes
    L8_3 = A1_2.id
    L7_3 = L7_3[L8_3]
    L7_3 = L7_3.resonance_level
    if not L7_3 then
      L7_3 = 0
    end
    L8_3 = true
    L5_3 = L5_3(L6_3, L7_3, L8_3)
    L4_3.description = L5_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
end

L17_1.fill_resonance = L18_1
return L17_1
