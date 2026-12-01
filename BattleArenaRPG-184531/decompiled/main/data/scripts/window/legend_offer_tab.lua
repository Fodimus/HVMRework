local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.legend_hero_offer.legend_hero_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.vip.vip_shop_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.unit_utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.tab_page_base"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L14_1
L15_1 = L15_1(L16_1)
L16_1 = 48
L17_1 = 64
L15_1.name = "legend_hero_offer_tab"
L18_1 = L1_1.show_hero
L15_1.show_hero = L18_1
L18_1 = L1_1.on_hero_click
L15_1.on_hero_click = L18_1
L18_1 = L1_1.add_anim
L15_1.add_anim = L18_1
L18_1 = L1_1.animation_resize
L15_1.animation_resize = L18_1
L18_1 = L1_1.setup_buy_button
L15_1.setup_buy_button = L18_1
L18_1 = L1_1.get_background_name
L15_1.get_background_name = L18_1
L18_1 = L1_1.fill_resonance
L15_1.fill_resonance = L18_1
L18_1 = {}
L18_1.HeroRoke = -15
L18_1.HeroRichard = 30
L18_1.HeroDragonRider = 35
L18_1.HeroAlice = 30
L18_1.HeroIris = 30
L18_1.HeroSeraph = -7
L18_1.HeroGideon = -10
L18_1.HeroTalos = 15
L18_1.HeroCannoneer = -30

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = L15_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2 or L8_2
  if not A2_2 or not A2_2 then
    L8_2 = "ui/tournament/legend_hero_offer_tab.layout"
  end
  L5_2(L6_2, L7_2, L8_2)
  A0_2.action_name = A3_2
  A0_2.action_text = A4_2
end

L15_1._init = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L1_2 = A0_2.root
  L2_2 = A0_2.container
  L2_2 = L2_2.size
  L1_2.size = L2_2
  L1_2 = A0_2.item_popup
  if not L1_2 then
    L1_2 = L5_1
    L2_2 = A0_2.root
    L1_2 = L1_2(L2_2)
    A0_2.item_popup = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_action_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_captions
  L1_2(L2_2)
  L1_2 = L3_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2._action_info
  L2_2 = L2_2.hero_id
  L1_2 = L1_2[L2_2]
  L2_2 = L13_1.is_unic
  L3_2 = L1_2.id
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_stand"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "tap_hero"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._hero_position
  if not L5_2 then
    L5_2 = L4_2.position
  end
  A0_2._hero_position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = A0_2._hero_position
  L6_2 = L6_2.left
  if L2_2 then
    L7_2 = 20
    if L7_2 then
      goto lbl_61
    end
  end
  L7_2 = 0
  ::lbl_61::
  L6_2 = L6_2 + L7_2
  L7_2 = A0_2._hero_position
  L7_2 = L7_2.top
  if L2_2 then
    L8_2 = 52
    if L8_2 then
      goto lbl_70
    end
  end
  L8_2 = 0
  ::lbl_70::
  L7_2 = L7_2 - L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  if L2_2 then
    L5_2 = L16_1
    if L5_2 then
      goto lbl_79
    end
  end
  L5_2 = L17_1
  ::lbl_79::
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "special_offer"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._badge_position
  if not L7_2 then
    L7_2 = L6_2.position
  end
  A0_2._badge_position = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = A0_2._badge_position
  L8_2 = L8_2.left
  if L2_2 then
    L9_2 = 8
    if L9_2 then
      goto lbl_98
    end
  end
  L9_2 = 0
  ::lbl_98::
  L8_2 = L8_2 + L9_2
  L9_2 = A0_2._badge_position
  L9_2 = L9_2.top
  if L2_2 then
    L10_2 = 8
    if L10_2 then
      goto lbl_107
    end
  end
  L10_2 = 0
  ::lbl_107::
  L9_2 = L9_2 - L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L5_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.size = L7_2
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "special_offer_text"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2._large_badge_text_coord
  if not L8_2 then
    L8_2 = L7_2.coord
  end
  A0_2._large_badge_text_coord = L8_2
  L8_2 = A0_2._large_badge_text_coord
  if L2_2 then
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L8_2.left
    L10_2 = L10_2 - 1
    L11_2 = L8_2.top
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      goto lbl_136
    end
  end
  L9_2 = L8_2.point
  ::lbl_136::
  L7_2.position = L9_2
  if L2_2 then
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = L8_2.width
    L10_2 = L10_2 - 13
    L11_2 = L8_2.height
    L11_2 = L11_2 - 14
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      goto lbl_149
    end
  end
  L9_2 = L8_2.size
  ::lbl_149::
  L7_2.size = L9_2
  if L2_2 then
    L9_2 = 6
    if L9_2 then
      goto lbl_156
    end
  end
  L9_2 = 0
  ::lbl_156::
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "hero_name"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = 13 + L9_2
  L13_2 = 19 - L9_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.position = L11_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "hero_type"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = 13 + L9_2
  L13_2 = 35 - L9_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.position = L11_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "hero_stars"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = 13 + L9_2
  L13_2 = 47 - L9_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.position = L11_2
  L3_2.visible = L2_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "hero_shadow"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = not L2_2
  L10_2.visible = L11_2
  if L2_2 then
    L10_2 = L3_1
    L11_2 = L10_2
    L10_2 = L10_2.find_default_skin
    L12_2 = L1_2.id
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L13_1.is_premium
    L12_2 = L1_2.id
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = "leg"
      if L11_2 then
        goto lbl_211
      end
    end
    L11_2 = L10_2.bg_name
    if not L11_2 then
      L11_2 = "gothic"
    end
    ::lbl_211::
    L12_2 = application
    L12_2 = L12_2.resources
    L13_2 = L12_2
    L12_2 = L12_2.GetDelayedImage
    L14_2 = "gamedata/art/common/heroes_stands/hero_stand_"
    L15_2 = L11_2
    L16_2 = ".nxi"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L12_2 = L12_2(L13_2, L14_2)
    L3_2.image = L12_2
  end
  L11_2 = A0_2
  L10_2 = A0_2.fill_resonance
  L12_2 = L1_2
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.show_hero
  L10_2(L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.setup_back
  L10_2(L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.setup_buy_button
  L10_2(L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.fill_rewards
  L10_2(L11_2)
end

L15_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.get_event_season
  L5_2 = L2_2
  L6_2 = A0_2.action_name
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.action_offers
  L6_2 = L5_2
  L5_2 = L5_2.get_action_level
  L7_2 = L4_2
  L8_2 = A0_2.action_name
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L1_2.model
  L6_2 = L6_2.action_offers
  L7_2 = L6_2
  L6_2 = L6_2.get_legend_rewards
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2[L5_2]
  L8_2 = A0_2._action_info
  if not L8_2 then
    L8_2 = {}
  end
  A0_2._action_info = L8_2
  L8_2 = A0_2._action_info
  L9_2 = L7_2.donate_id
  L8_2.donate_id = L9_2
  L8_2 = A0_2._action_info
  L9_2 = L1_2.model
  L9_2 = L9_2.action_offers
  L10_2 = L9_2
  L9_2 = L9_2.get_hero_id
  L11_2 = L7_2.rewards
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.hero_id = L9_2
end

L15_1.update_action_info = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "special_offer"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/common/offer_no_text.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.get_hero_name
  L4_2 = A0_2._action_info
  L4_2 = L4_2.hero_id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "offer_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "legend_hero_offer.name_"
  L6_2 = A0_2.action_text
  if not L6_2 then
    L6_2 = A0_2.action_name
  end
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
end

L15_1.setup_captions = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "mask"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = Sandbox
    L3_2 = L3_2.mygui
    L3_2 = L3_2.WidgetRender
    L4_2 = L2_2.size
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.attachToWidget
    L6_2 = L3_2
    L7_2 = L2_2.widgetStyle
    L8_2 = ""
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L2_2.position = L4_2
    L5_2 = L3_2
    L4_2 = L3_2.render
    L4_2(L5_2)
    L4_2 = L3_2.image
    A0_2.rendered_mask = L4_2
  end
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerMask
  L3_2 = L3_2()
  L4_2 = Sandbox
  L4_2 = L4_2.MaskMode
  L4_2 = L4_2.MASK_MODE_ALPHA
  L3_2.Mode = L4_2
  L4_2 = A0_2.rendered_mask
  L3_2.Image = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "background_obj"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L8_2 = L4_2.width
  L9_2 = L4_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L3_2.Rect = L5_2
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.get_unit_icon
  L7_2 = A0_2._action_info
  L7_2 = L7_2.hero_id
  L8_2 = now
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = application
  L6_2 = L6_2.background_file
  L8_2 = A0_2
  L7_2 = A0_2.get_background_name
  L9_2 = L5_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L7_2(L8_2, L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L7_2 = battle
  L7_2 = L7_2.Background
  if not L7_2 then
    L7_2 = Sandbox
    L7_2 = L7_2.Background
  end
  L7_2 = L7_2()
  L9_2 = L7_2
  L8_2 = L7_2.Load
  L10_2 = L6_2
  L11_2 = application
  L11_2 = L11_2.resources
  L8_2(L9_2, L10_2, L11_2)
  L7_2.Filtered = true
  L7_2.Fullscreen = false
  L7_2.KeepAspect = true
  L7_2.Order = -1
  L8_2 = Sandbox
  L8_2 = L8_2.ContainerBlend
  L8_2 = L8_2()
  L9_2 = L7_2.Width
  A0_2.bg_width = L9_2
  L9_2 = L0_1.iif
  L10_2 = L7_2.Height
  L10_2 = L10_2 == 0
  L11_2 = A0_2.container
  L11_2 = L11_2.size
  L11_2 = L11_2.height
  L12_2 = L7_2.Height
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  A0_2.bg_height = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.animation_resize
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
  L8_2.Scale = L11_2
  L13_2 = Sandbox
  L13_2 = L13_2.Vector2f
  L14_2 = A0_2.bg_width
  L14_2 = L11_2 * L14_2
  L15_2 = L4_2.width
  L14_2 = L14_2 - L15_2
  L14_2 = -0.5 * L14_2
  L15_2 = 0
  L13_2 = L13_2(L14_2, L15_2)
  L8_2.Translate = L13_2
  L14_2 = L8_2
  L13_2 = L8_2.AddObject
  L15_2 = L7_2
  L13_2(L14_2, L15_2)
  L14_2 = L3_2
  L13_2 = L3_2.AddObject
  L15_2 = L8_2
  L13_2(L14_2, L15_2)
  L14_2 = L1_2
  L13_2 = L1_2.AddObject
  L15_2 = L3_2
  L13_2(L14_2, L15_2)
  L4_2.object = L1_2
  L13_2 = L18_1[L5_2]
  if not L13_2 then
    L13_2 = 30
  end
  L15_2 = A0_2
  L14_2 = A0_2.add_anim
  L16_2 = "/images/animations/legend_hero_"
  L17_2 = L5_2
  L18_2 = ".nxa"
  L16_2 = L16_2 .. L17_2 .. L18_2
  L17_2 = {}
  L18_2 = L11_2 * 0.985
  L17_2.scale = L18_2
  L17_2.shared = true
  L18_2 = {}
  L19_2 = L9_2 + L13_2
  L20_2 = L10_2 + 1
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L17_2.position = L18_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L15_2 = L14_2.controller
  L16_2 = L15_2
  L15_2 = L15_2.StartAnimation
  L17_2 = "Loop"
  L18_2 = 0
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = L1_2
  L15_2 = L1_2.AddObject
  L17_2 = L14_2.container
  L15_2(L16_2, L17_2)
end

L15_1.setup_back = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.bg_width
  L1_2 = 456 / L1_2
  if not L1_2 then
    L1_2 = A0_2.container
    L1_2 = L1_2.size
    L1_2 = L1_2.width
  end
  L2_2 = A0_2.bg_height
  L2_2 = 272 / L2_2
  if not L2_2 then
    L2_2 = A0_2.container
    L2_2 = L2_2.size
    L2_2 = L2_2.height
  end
  L3_2 = 0
  L4_2 = 0
  if L1_2 > L2_2 then
    L2_2 = L1_2
    L5_2 = A0_2.bg_height
    if not L5_2 then
      L5_2 = A0_2.container
      L5_2 = L5_2.size
      L5_2 = L5_2.height
    end
    L5_2 = L5_2 * L1_2
    L5_2 = L5_2 - 272
    L5_2 = -L5_2
    L4_2 = L5_2 / 2
  elseif L1_2 < L2_2 then
    L1_2 = L2_2
    L5_2 = A0_2.bg_width
    if not L5_2 then
      L5_2 = A0_2.container
      L5_2 = L5_2.size
      L5_2 = L5_2.width
    end
    L5_2 = L5_2 * L2_2
    L5_2 = L5_2 - 456
    L5_2 = -L5_2
    L3_2 = L5_2 / 2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  L7_2 = L1_2
  L8_2 = L2_2
  return L5_2, L6_2, L7_2, L8_2
end

L15_1.animation_resize = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.get_event_season
  L5_2 = L2_2
  L6_2 = A0_2.action_name
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.action_offers
  L6_2 = L5_2
  L5_2 = L5_2.get_action_level
  L7_2 = L4_2
  L8_2 = A0_2.action_name
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L1_2.model
  L6_2 = L6_2.action_offers
  L7_2 = L6_2
  L6_2 = L6_2.get_legend_rewards
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2[L5_2]
  if L7_2 then
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "rewards"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = 0
    L10_2 = ipairs
    L11_2 = L7_2.rewards
    L11_2 = L11_2.by_num_sorted
    if not L11_2 then
      L11_2 = {}
    end
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L7_1.prepear_reward_data
      L16_2 = L14_2
      L15_2 = L15_2(L16_2)
      L17_2 = L8_2
      L16_2 = L8_2.findWidget
      L18_2 = "reward_container_"
      L19_2 = L14_2.num
      L18_2 = L18_2 .. L19_2
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = L7_1.fill_event_reward
      L18_2 = L16_2
      L19_2 = L15_2
      L20_2 = {}
      L20_2.is_small = true
      L17_2 = L17_2(L18_2, L19_2, L20_2)
      L18_2 = nil
      L19_2 = L14_2.type
      L20_2 = L8_1.reward_type
      L20_2 = L20_2.item
      if L19_2 == L20_2 then
        L19_2 = L3_1.items
        L19_2 = L19_2.by_id
        L20_2 = L15_2.id
        L19_2 = L19_2[L20_2]
        L21_2 = L16_2
        L20_2 = L16_2.setUserString
        L22_2 = "drop_to"
        L23_2 = "items"
        L20_2(L21_2, L22_2, L23_2)
        if L19_2 then
          L20_2 = L19_2.category
          L21_2 = L8_1.item_category_types
          L21_2 = L21_2.soul_stone
          L20_2 = L20_2 == L21_2
          if L20_2 then
            L22_2 = L16_2
            L21_2 = L16_2.setUserString
            L23_2 = "drop_to"
            L24_2 = "heroes"
            L21_2(L22_2, L23_2, L24_2)
          end
        end
      else
        L19_2 = L14_2.type
        L20_2 = L8_1.reward_type
        L20_2 = L20_2.gems
        if L19_2 == L20_2 then
          L19_2 = L1_2.model
          L19_2 = L19_2.user
          L20_2 = L19_2
          L19_2 = L19_2.get_vip_bonus_gems
          L21_2 = L14_2.amount
          L19_2 = L19_2(L20_2, L21_2)
          L21_2 = L17_2
          L20_2 = L17_2.findWidget
          L22_2 = "x_value"
          L20_2 = L20_2(L21_2, L22_2)
          L21_2 = "x"
          L22_2 = L6_1.int_to_string
          L23_2 = L19_2
          L22_2 = L22_2(L23_2)
          L21_2 = L21_2 .. L22_2
          L20_2.caption = L21_2
        else
          L19_2 = L14_2.type
          L20_2 = L8_1.reward_type
          L20_2 = L20_2.collection_item
          if L19_2 == L20_2 then
            L19_2 = L1_2.model
            L19_2 = L19_2.actions
            L19_2 = L19_2.collection
            L20_2 = L19_2
            L19_2 = L19_2.get_info
            L21_2 = L2_2
            L19_2 = L19_2(L20_2, L21_2)
            L20_2 = nil
            L21_2 = L19_2.active
            if L21_2 then
              L21_2 = L19_2.current_season
              if L21_2 then
                L20_2 = L19_2.current_season
                L21_2 = L15_2.string_type
                L15_2.type = L21_2
                L21_2 = L7_1.fill_collection_reward
                L22_2 = L16_2
                L23_2 = L15_2
                L24_2 = {}
                L25_2 = L20_2.reskin
                L24_2.reskin = L25_2
                L25_2 = L20_2.card_reskin
                L24_2.card_reskin = L25_2
                L25_2 = L20_2.chest_reskin
                L24_2.chest_reskin = L25_2
                L24_2.is_small = true
                L24_2.text_widget_skin = "ng_main_10_ol"
                L21_2 = L21_2(L22_2, L23_2, L24_2)
                L17_2 = L21_2
                L17_2.inheritsPick = true
              end
            end
          else
            L19_2 = L14_2.type
            L20_2 = L8_1.reward_type
            L20_2 = L20_2.rune
            if L19_2 == L20_2 then
              L20_2 = L16_2
              L19_2 = L16_2.setUserString
              L21_2 = "drop_to"
              L22_2 = "items"
              L19_2(L20_2, L21_2, L22_2)
            else
              L19_2 = L14_2.type
              L20_2 = L8_1.extra_reward_type
              L20_2 = L20_2.cyber_item
              if L19_2 == L20_2 then
                L19_2 = L1_2.model
                L19_2 = L19_2.actions
                L19_2 = L19_2.cyber
                L20_2 = L19_2
                L19_2 = L19_2.get_info
                L21_2 = L2_2
                L19_2 = L19_2(L20_2, L21_2)
                L20_2 = nil
                L21_2 = L19_2.active
                if L21_2 then
                  L21_2 = L19_2.current_season
                  if L21_2 then
                    L20_2 = L19_2.current_season
                    L21_2 = MyGUI
                    L21_2 = L21_2.LayoutManager
                    L21_2 = L21_2.getInstancePtr
                    L21_2 = L21_2()
                    L22_2 = L21_2
                    L21_2 = L21_2.loadLayout
                    L23_2 = "ui/cyber/cyber_item_medium.layout"
                    L24_2 = ""
                    L25_2 = L16_2
                    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
                    L17_2 = L21_2[1]
                    L21_2 = L7_1.fill_random_cyber_chip
                    L22_2 = L17_2
                    L23_2 = L14_2
                    L24_2 = {}
                    L25_2 = L20_2.reskin
                    L24_2.reskin = L25_2
                    L24_2.size = 40
                    L21_2(L22_2, L23_2, L24_2)
                    L18_2 = L20_2.reskin
                    L21_2 = L15_2.string_type
                    L15_2.type = L21_2
                    L17_2.inheritsPick = true
                  end
                end
              end
            end
          end
        end
      end
      L20_2 = L17_2
      L19_2 = L17_2.findWidget
      L21_2 = "x_value"
      L19_2 = L19_2(L20_2, L21_2)
      if L19_2 then
        L19_2.fontName = "ng_main_10_ol"
        L19_2.textAlign = "Center"
        L20_2 = MyGUI
        L20_2 = L20_2.IntPoint
        L21_2 = -2
        L22_2 = 27
        L20_2 = L20_2(L21_2, L22_2)
        L19_2.position = L20_2
        L20_2 = MyGUI
        L20_2 = L20_2.IntSize
        L21_2 = 44
        L22_2 = 12
        L20_2 = L20_2(L21_2, L22_2)
        L19_2.size = L20_2
      end
      L21_2 = L16_2
      L20_2 = L16_2.findWidget
      L22_2 = "reward"
      L20_2 = L20_2(L21_2, L22_2)
      if not L20_2 then
        L20_2 = L16_2
      end
      L21_2 = L9_1.setup_button_click
      L22_2 = L20_2
      
      function L23_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_popup
        L2_3 = L20_2
        L3_3 = L15_2
        L4_3 = L18_2
        L0_3(L1_3, L2_3, L3_3, L4_3)
      end
      
      L21_2(L22_2, L23_2)
      L21_2 = L16_2.size
      L21_2 = L21_2.width
      L9_2 = L9_2 + L21_2
    end
    L9_2 = L9_2 + 20
    L10_2 = A0_2.container
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "offer_panel"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = L9_2
    L13_2 = L8_2.size
    L13_2 = L13_2.height
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.size = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = L10_2.size
    L12_2 = L12_2.width
    L12_2 = L12_2 - L9_2
    L12_2 = L12_2 * 0.5
    L13_2 = L8_2.position
    L13_2 = L13_2.top
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.position = L11_2
  end
end

L15_1.fill_rewards = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.item_popup
  if L4_2 then
    L4_2 = A2_2.type
    if L4_2 ~= "collection_item" then
      L4_2 = A2_2.type
      if L4_2 ~= "cyber_item" then
        goto lbl_25
      end
    end
    L4_2 = L7_1.get_collection_reward_info
    L5_2 = A2_2
    L6_2 = nil
    L7_2 = A3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2.item_popup
    L6_2 = L5_2
    L5_2 = L5_2.update_info
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = A0_2.item_popup
    L5_2 = L5_2.root
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
    goto lbl_30
    ::lbl_25::
    L4_2 = L1_1.show_popup
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
  ::lbl_30::
end

L15_1.show_popup = L19_1

function L19_1(A0_2, A1_2)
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
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    A0_2._lock_close = true
    L0_3 = L10_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = {}
    L2_3 = A0_2.action_name
    L1_3.action_name = L2_3
    L2_3 = L2_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.exec_sync_command
    L4_3 = L12_1.set_action_offers_action
    L5_3 = L1_3
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L4_3(L5_3)
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    L5_3 = L0_3
    L4_3 = L0_3.close
    L4_3(L5_3)
    if L2_3 and L3_3 then
      L4_3 = L3_1.donate
      L4_3 = L4_3.by_id
      L5_3 = A0_2._action_info
      L5_3 = L5_3.donate_id
      L4_3 = L4_3[L5_3]
      L5_3 = L11_1.purchas_item_select
      L6_3 = L4_3
      L7_3 = A0_2
      L8_3 = A0_2.root
      L9_3 = L8_3
      L8_3 = L8_3.findWidget
      L10_3 = "rewards"
      L8_3 = L8_3(L9_3, L10_3)
      L9_3 = true
      L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
      if L5_3 then
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.update_action_info
        L5_3(L6_3)
      end
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.fill_rewards
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.setup_buy_button
      L5_3(L6_3)
    end
    A0_2._lock_close = false
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.on_buy_button_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = L1_1.drop_rewards
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L12_2 = A5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = A5_2.cards
  if L6_2 then
    L6_2 = require
    L7_2 = "window.collection.card_opening_modal"
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2
    L8_2 = A5_2.cards
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.show
    L8_2(L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.wait_close
    L8_2(L9_2)
  end
  L6_2 = A5_2.chips
  if L6_2 then
    L6_2 = require
    L7_2 = "window.cyber.chip_opening_modal"
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2
    L8_2 = A5_2.chips
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.show
    L8_2(L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.wait_close
    L8_2(L9_2)
  end
  L7_2 = A2_2
  L6_2 = A2_2.free
  L6_2(L7_2)
end

L15_1.drop_rewards = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_show_modal = L19_1
return L15_1
