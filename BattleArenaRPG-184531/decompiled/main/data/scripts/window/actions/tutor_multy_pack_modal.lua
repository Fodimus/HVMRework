local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.iap"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.hero_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.hero"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.unit_utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.constants"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.challenge.all_rewards_popup"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "tutor_multy_pack_modal"

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._time = 0
  A0_2.layout = "ui/actions/tutor_multy_pack_window.layout"
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_data
  L1_2(L2_2)
  L1_2 = A0_2._extra_data
  if L1_2 then
    L1_2 = A0_2._extra_data
    L1_2 = L1_2.heroes
    if L1_2 then
      L1_2 = A0_2._extra_data
      L1_2 = L1_2.heroes
      L1_2 = L1_2[1]
      if L1_2 then
        goto lbl_22
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  do return end
  ::lbl_22::
  L1_2 = L13_1
  L2_2 = A0_2.root
  L3_2 = "legend_packs"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.hero_popup = L1_2
  L1_2 = L15_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.all_rewards_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "tutor_multy_pack"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2._action_info = L3_2
  L3_2 = L4_1
  L4_2 = L3_2
  L3_2 = L3_2.get_action_extra_data
  L5_2 = A0_2._action_info
  L5_2 = L5_2.def
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._extra_data = L3_2
end

L16_1.get_action_data = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_data
  L1_2(L2_2)
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.setup_hero_back
  L2_2 = "multy_pack_bg"
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "background_obj"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "gamedata/art/isometric_tutorial/"
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_top_bg
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_units
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_advantages
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_hero_cell
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_buy_btn
  L1_2(L2_2)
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
end

L16_1.setup_window = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  A0_2.units = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "units_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = -50
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.object = L2_2
  L3_2 = L8_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/animations/isometric_tutorial_multy_offer.nxa"
  L4_2.shared = true
  L4_2.scale = 0.4
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Idle"
  L7_2 = 0
  L4_2(L5_2, L6_2, L7_2)
  A0_2._skeleton = L3_2
  L5_2 = L2_2
  L4_2 = L2_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = Sandbox
  L5_2 = L5_2.Vector2f
  L6_2 = -20
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.Translate = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.AddObject
  L7_2 = L3_2.container
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.realign_anim
  L5_2(L6_2)
end

L16_1.load_units = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2._skeleton
  if not L1_2 then
    return
  end
  L1_2 = {}
  L1_2.x = 56
  L1_2.y = 94
  L1_2.w = 1199
  L1_2.h = 530.35
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.borders
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.left
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_2.top
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.width
  L5_2 = L5_2 + L3_2
  L6_2 = L2_2.right
  if not L6_2 then
    L6_2 = L3_2
  end
  L5_2 = L5_2 + L6_2
  L6_2 = A0_2.root
  L6_2 = L6_2.height
  L6_2 = L6_2 + L4_2
  L7_2 = L2_2.bottom
  if not L7_2 then
    L7_2 = L4_2
  end
  L6_2 = L6_2 + L7_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "units_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 0.4
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = 0
  L11_2 = L1_2.x
  L11_2 = L11_2 * L8_2
  L11_2 = L11_2 - 20
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = 0
  L12_2 = 480 - L9_2
  L13_2 = L1_2.w
  L13_2 = L13_2 * L8_2
  L12_2 = L12_2 - L13_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = 0
  L13_2 = L1_2.y
  L13_2 = L13_2 * L8_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = math
  L12_2 = L12_2.max
  L13_2 = 0
  L14_2 = 320 - L11_2
  L15_2 = L1_2.h
  L15_2 = L15_2 * L8_2
  L14_2 = L14_2 - L15_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = math
  L13_2 = L13_2.max
  L14_2 = 1
  L15_2 = L5_2 - L9_2
  L15_2 = L15_2 - L10_2
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = math
  L14_2 = L14_2.max
  L15_2 = 1
  L16_2 = L6_2 - L11_2
  L16_2 = L16_2 - L12_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = math
  L15_2 = L15_2.min
  L16_2 = L1_2.w
  L16_2 = L13_2 / L16_2
  L17_2 = L1_2.h
  L17_2 = L14_2 / L17_2
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = -L3_2
  L16_2 = L16_2 + L9_2
  L17_2 = L1_2.w
  L17_2 = L17_2 * L15_2
  L17_2 = L13_2 - L17_2
  L17_2 = L17_2 * 0.5
  L16_2 = L16_2 + L17_2
  L17_2 = -L4_2
  L17_2 = L17_2 + L11_2
  L18_2 = L1_2.h
  L18_2 = L18_2 * L15_2
  L18_2 = L14_2 - L18_2
  L18_2 = L18_2 * 0.5
  L17_2 = L17_2 + L18_2
  L18_2 = A0_2._skeleton
  L18_2 = L18_2.container
  L19_2 = L18_2
  L18_2 = L18_2.GetTransformModificator
  L18_2 = L18_2(L19_2)
  L18_2.Scale = L15_2
  L19_2 = L7_2.left
  L19_2 = L16_2 - L19_2
  L19_2 = L19_2 + 20
  L20_2 = L1_2.x
  L20_2 = L20_2 * L15_2
  L19_2 = L19_2 - L20_2
  L18_2.TranslateX = L19_2
  L19_2 = L7_2.top
  L19_2 = L17_2 - L19_2
  L20_2 = L1_2.y
  L20_2 = L20_2 * L15_2
  L19_2 = L19_2 - L20_2
  L18_2.TranslateY = L19_2
  L19_2 = L1_2.h
  L19_2 = L19_2 * L15_2
  L19_2 = L17_2 + L19_2
  A0_2._units_bottom = L19_2
  L19_2 = L1_2.h
  L19_2 = L19_2 * L8_2
  L19_2 = L11_2 + L19_2
  A0_2._units_base_bottom = L19_2
  L19_2 = L15_2 / L8_2
  A0_2._units_scale = L19_2
  L20_2 = A0_2
  L19_2 = A0_2.resize_top_bg
  L19_2(L20_2)
end

L16_1.realign_anim = L17_1
L17_1 = {}
L18_1 = {}
L19_1 = 12
L20_1 = 19
L18_1[1] = L19_1
L18_1[2] = L20_1
L17_1.dagger = L18_1
L18_1 = {}
L19_1 = 15
L20_1 = 19
L18_1[1] = L19_1
L18_1[2] = L20_1
L17_1.glove = L18_1
L18_1 = {}
L19_1 = 16
L20_1 = 17
L18_1[1] = L19_1
L18_1[2] = L20_1
L17_1.heal = L18_1
L18_1 = {}
L19_1 = 16
L20_1 = 19
L18_1[1] = L19_1
L18_1[2] = L20_1
L17_1.shield = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_cell_glow"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_cell_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._extra_data
  L4_2 = L4_2.hero_level
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = A0_2._extra_data
  L5_2 = L5_2.hero_stars
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = 5
  L7_2 = 4
  L8_2 = {}
  L9_2 = {}
  L10_2 = 39
  L11_2 = ipairs
  L12_2 = A0_2._extra_data
  L12_2 = L12_2.heroes
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = MyGUI
    L16_2 = L16_2.LayoutManager
    L16_2 = L16_2.getInstancePtr
    L16_2 = L16_2()
    L17_2 = L16_2
    L16_2 = L16_2.loadLayout
    L18_2 = "ui/common/image_cell.layout"
    L19_2 = ""
    L20_2 = L1_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L16_2 = L16_2[1]
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = 120
    L19_2 = 120
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.size = L17_2
    L17_2 = application
    L17_2 = L17_2.resources
    L18_2 = L17_2
    L17_2 = L17_2.GetDelayedImage
    L19_2 = "gamedata/art/isometric_tutorial/gui/glow.nxi"
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.image = L17_2
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L2_2
    L19_2 = L16_2
    L17_2(L18_2, L19_2)
    L18_2 = L3_2
    L17_2 = L3_2.createWidget
    L19_2 = "Widget"
    L20_2 = "nx_mini_hero_cell_with_level_over"
    L21_2 = MyGUI
    L21_2 = L21_2.IntCoord
    L22_2 = 0
    L23_2 = L7_2
    L24_2 = L10_2
    L25_2 = L10_2
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
    L22_2 = MyGUI
    L22_2 = L22_2.Align
    L22_2 = L22_2()
    L23_2 = ""
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L8_2
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L9_2
    L20_2 = L15_2
    L18_2(L19_2, L20_2)
    L18_2 = L11_1.get_ideal
    L19_2 = L15_2
    L20_2 = L4_2
    L21_2 = L4_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L18_2.stars = L5_2
    L19_2 = L10_1.fill_layout
    L20_2 = L17_2
    L21_2 = L18_2
    L22_2 = {}
    L19_2(L20_2, L21_2, L22_2)
    L20_2 = L17_2
    L19_2 = L17_2.eventMouseButtonClick
    
    function L21_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_hero_cell_touch_click
      L3_3 = A0_3
      L4_3 = L15_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L19_2(L20_2, L21_2)
  end
  L11_2 = #L8_2
  L12_2 = L3_2.width
  L12_2 = L12_2 - 10
  L13_2 = L11_2 * L10_2
  L12_2 = L12_2 - L13_2
  L13_2 = L11_2 - 1
  L12_2 = L12_2 / L13_2
  L13_2 = ipairs
  L14_2 = L8_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = MyGUI
    L18_2 = L18_2.IntPoint
    L19_2 = L6_2
    L20_2 = L7_2
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.position = L18_2
    L18_2 = L2_2[L16_2]
    L19_2 = MyGUI
    L19_2 = L19_2.IntPoint
    L20_2 = L6_2
    L21_2 = 0
    L19_2 = L19_2(L20_2, L21_2)
    L18_2.position = L19_2
    L20_2 = L3_2
    L19_2 = L3_2.createWidget
    L21_2 = "TextWidget"
    L22_2 = "nx_label_h4_autosize"
    L23_2 = MyGUI
    L23_2 = L23_2.IntCoord
    L24_2 = L6_2 - 5
    L25_2 = L7_2 + L10_2
    L25_2 = L25_2 - 4
    L26_2 = L10_2 + 10
    L27_2 = 24
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
    L24_2 = MyGUI
    L24_2 = L24_2.Align
    L24_2 = L24_2()
    L25_2 = ""
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
    L21_2 = L19_2
    L20_2 = L19_2.setProperty
    L22_2 = "FontName"
    L23_2 = "ng_main_10_ol"
    L20_2(L21_2, L22_2, L23_2)
    L21_2 = L19_2
    L20_2 = L19_2.setProperty
    L22_2 = "TextOutlineColour"
    L23_2 = "#191919"
    L20_2(L21_2, L22_2, L23_2)
    L21_2 = L19_2
    L20_2 = L19_2.setProperty
    L22_2 = "WordWrap"
    L23_2 = "true"
    L20_2(L21_2, L22_2, L23_2)
    L20_2 = L6_1.get_unit_name
    L21_2 = L9_2[L16_2]
    L20_2 = L20_2(L21_2)
    L19_2.caption = L20_2
    L20_2 = L4_1.units
    L20_2 = L20_2.by_id
    L21_2 = L9_2[L16_2]
    L20_2 = L20_2[L21_2]
    if L20_2 then
      L21_2 = "dagger"
      L22_2 = L20_2.role
      L23_2 = L14_1.unit_role
      L23_2 = L23_2.tank
      if L22_2 == L23_2 then
        L21_2 = "shield"
      else
        L22_2 = L20_2.role
        L23_2 = L14_1.unit_role
        L23_2 = L23_2.support
        if L22_2 == L23_2 then
          L21_2 = "glove"
        else
          L22_2 = L20_2.role
          L23_2 = L14_1.unit_role
          L23_2 = L23_2.doctor
          if L22_2 == L23_2 then
            L21_2 = "heal"
          end
        end
      end
      L22_2 = L17_1[L21_2]
      L24_2 = L3_2
      L23_2 = L3_2.createWidget
      L25_2 = "Widget"
      L26_2 = "hero_role_icon_"
      L27_2 = L21_2
      L26_2 = L26_2 .. L27_2
      L27_2 = MyGUI
      L27_2 = L27_2.IntCoord
      L28_2 = L6_2 + L10_2
      L29_2 = L22_2[1]
      L28_2 = L28_2 - L29_2
      L28_2 = L28_2 + 4
      L29_2 = 0
      L30_2 = L22_2[1]
      L31_2 = L22_2[2]
      L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
      L28_2 = MyGUI
      L28_2 = L28_2.Align
      L28_2 = L28_2()
      L29_2 = ""
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
      L23_2.inheritsPick = true
    end
    L21_2 = L6_2 + L10_2
    L6_2 = L21_2 + L12_2
  end
  A0_2.hero_cell_list = L8_2
end

L16_1.fill_hero_cell = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "advantages_container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "rectangle_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/isometric_tutorial/gui/bg_rectangle_panel.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = 10
  L4_2 = 90
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = L1_2
    L9_2 = L1_2.createWidget
    L11_2 = "Widget"
    L12_2 = "PanelEmpty"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = L3_2
    L15_2 = 1
    L16_2 = L4_2
    L17_2 = 30
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/common/image_cell.layout"
    L13_2 = ""
    L14_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = 14
    L13_2 = 16
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.size = L11_2
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/isometric_tutorial/gui/advantages_"
    L14_2 = L8_2
    L15_2 = ".nxi"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.image = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = 7
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
    L12_2 = L9_2
    L11_2 = L9_2.createWidget
    L13_2 = "TextWidget"
    L14_2 = "nx_label_h4_autosize"
    L15_2 = MyGUI
    L15_2 = L15_2.IntCoord
    L16_2 = 16
    L17_2 = 0
    L18_2 = 70
    L19_2 = 30
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L16_2 = MyGUI
    L16_2 = L16_2.Align
    L16_2 = L16_2()
    L17_2 = ""
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L13_2 = L11_2
    L12_2 = L11_2.setProperty
    L14_2 = "FontName"
    L15_2 = "ng_main_10_ol"
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = L11_2
    L12_2 = L11_2.setProperty
    L14_2 = "TextOutlineColour"
    L15_2 = "#191919"
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = L11_2
    L12_2 = L11_2.setProperty
    L14_2 = "WordWrap"
    L15_2 = "true"
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = L11_2
    L12_2 = L11_2.setProperty
    L14_2 = "TextAlign"
    L15_2 = "Left VCenter"
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = TRSTR
    L13_2 = "tutor_multy_pack.advantages_"
    L14_2 = L8_2
    L13_2 = L13_2 .. L14_2
    L12_2 = L12_2[L13_2]
    L11_2.caption = L12_2
    L3_2 = L3_2 + L4_2
  end
end

L16_1.fill_advantages = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2._extra_data
  L1_2 = L1_2.donate_id
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "buy"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L1_2]
  L4_2 = L2_1
  L5_2 = L4_2
  L4_2 = L4_2.get_localized_price
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "buy_lable"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "vip_points"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["vip_shop.base_gems_format"]
  L9_2 = L3_2.vip_points
  L7_2.points = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.mygui
  L6_2 = L6_2.RenderManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.renderLayout
  L8_2 = {}
  L9_2 = 52
  L10_2 = 26
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = "ui/tutorial/benefit.layout"
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "image"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/actions/big_sale_badge.nxi"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.findWidget
  L10_2 = "benefit"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2["newbie_offer.benefit_new"]
  L8_2.caption = L9_2
  L10_2 = L6_2
  L9_2 = L6_2.findWidget
  L11_2 = "count"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L3_2.sale
  L10_2 = L10_2 * 100
  L11_2 = L10_2
  L12_2 = "%"
  L11_2 = L11_2 .. L12_2
  L9_2.caption = L11_2
  L12_2 = L6_2
  L11_2 = L6_2.render
  L11_2(L12_2)
  L11_2 = L0_1.new
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ColorizedSprite
  L13_2 = L13_2()
  L14_2 = L6_2.image
  L12_2.Image = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = L11_2.Image
  L13_2 = {}
  L14_2 = 0
  L15_2 = 15
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.Hotspot = L13_2
  L12_2 = Sandbox
  L12_2 = L12_2.Container
  L12_2 = L12_2()
  L14_2 = L12_2
  L13_2 = L12_2.AddObject
  L15_2 = L11_2
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "sale_obj"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.object = L12_2
end

L16_1.setup_buy_btn = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = ipairs
  L4_2 = A0_2._extra_data
  L4_2 = L4_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == A2_2 then
      L8_2 = A0_2._extra_data
      L8_2 = L8_2.hero_stars
      if not L8_2 then
        L8_2 = 1
      end
      L9_2 = {}
      L10_2 = L12_1.is_premium
      L11_2 = L7_2
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = L6_1.get_legend_hero_color
        L11_2 = L11_2()
        if L11_2 then
          goto lbl_24
        end
      end
      L11_2 = "#ffffff"
      ::lbl_24::
      L9_2.color = L11_2
      L11_2 = L6_1.get_hero_name
      L12_2 = L7_2
      L11_2 = L11_2(L12_2)
      L9_2.title = L11_2
      if L10_2 then
        L11_2 = L9_2.title
        L12_2 = "\n"
        L13_2 = L9_2.color
        L14_2 = TRSTR
        L14_2 = L14_2["season_battle.legend_hero"]
        L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
        L9_2.title = L11_2
      end
      L11_2 = L0_1.format
      L12_2 = {}
      L13_2 = TRSTR
      L13_2 = L13_2["high_hero_packs.caption"]
      L14_2 = L8_2
      L15_2 = TRSTR
      L15_2 = L15_2.icon_star
      L14_2 = L14_2 .. L15_2
      L12_2.stars_count = L14_2
      L12_2[1] = L13_2
      L11_2 = L11_2(L12_2)
      L9_2.description = L11_2
      L9_2.hero_id = A2_2
      L11_2 = A0_2.hero_popup
      L12_2 = L11_2
      L11_2 = L11_2.update_info
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      L11_2 = A0_2.hero_popup
      L11_2 = L11_2.root
      L12_2 = L11_2
      L11_2 = L11_2.show_on_widget
      L13_2 = A1_2
      L11_2(L12_2, L13_2)
      break
    end
  end
end

L16_1.on_hero_cell_touch_click = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "tutor_multy_pack"
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if not L5_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    A0_2._lock_to_close = true
    L0_3 = A0_2._extra_data
    L0_3 = L0_3.donate_id
    L1_3 = L4_1.donate
    L1_3 = L1_3.by_id
    L1_3 = L1_3[L0_3]
    L2_3 = L7_1.purchas_item_select
    L3_3 = L1_3
    L4_3 = A0_2
    L5_3 = A0_2.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "units_container"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = true
    L2_3(L3_3, L4_3, L5_3, L6_3)
    A0_2._lock_to_close = nil
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.close
    L2_3(L3_3)
  end
  
  L5_2(L6_2, L7_2)
end

L16_1.on_buy_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = A5_2.aproved_heroes
  A0_2.aproved_heroes = L6_2
  L6_2 = ipairs
  L7_2 = A0_2.hero_cell_list
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L5_1.drop_rewards_widget
    L12_2 = L10_2
    L13_2 = A2_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = A5_2.rewards
  if L6_2 then
    L6_2 = A5_2.rewards
    L6_2 = L6_2[1]
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.take_chest_rewards
      L8_2 = A5_2
      L9_2 = A2_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  L7_2 = A2_2
  L6_2 = A2_2.free
  L6_2(L7_2)
end

L16_1.drop_rewards = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "chest_img"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L3_2.absolutePosition
  L5_2 = L5_2.left
  L6_2 = L3_2.absolutePosition
  L6_2 = L6_2.top
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L5_2.scale = 0.5
  L5_2.chest_pos = L4_2
  L5_2.type = "legend"
  L5_2.resource_name = ""
  L5_2.league = 1
  L6_2 = A1_2.rewards
  L7_2 = require
  L8_2 = "window.isometric_tutor.pack_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L5_2
  L10_2 = {}
  L11_2 = L6_2
  L10_2[1] = L11_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.wait_close
  L9_2(L10_2)
end

L16_1.take_chest_rewards = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.all_rewards_popup
  if L1_2 then
    L1_2 = A0_2.all_rewards_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.aproved_heroes
  if L1_2 then
    L1_2 = A0_2.scene
    if L1_2 then
      L1_2 = A0_2.scene
      L2_2 = L1_2
      L1_2 = L1_2.start_thread
      
      function L3_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
        L0_3 = require
        L1_3 = "window.new_hero_modal"
        L0_3 = L0_3(L1_3)
        L1_3 = ipairs
        L2_3 = A0_2.aproved_heroes
        L1_3, L2_3, L3_3 = L1_3(L2_3)
        for L4_3, L5_3 in L1_3, L2_3, L3_3 do
          L6_3 = L3_1.instance
          L6_3 = L6_3.model
          L6_3 = L6_3.heroes
          L6_3 = L6_3[L5_3]
          L7_3 = L6_3
          L6_3 = L6_3.dump
          L6_3 = L6_3(L7_3)
          L7_3 = L0_3
          L8_3 = L6_3
          L7_3 = L7_3(L8_3)
          L9_3 = L7_3
          L8_3 = L7_3.show
          L8_3(L9_3)
          L9_3 = L7_3
          L8_3 = L7_3.wait_close
          L8_3(L9_3)
        end
      end
      
      L1_2(L2_2, L3_2)
    end
  end
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L16_1.on_close = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._lock_to_close
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L16_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L2_2 = A0_2._action_info
    if L2_2 then
      A0_2._time = 1
      L2_2 = L3_1.instance
      L4_2 = L2_2
      L3_2 = L2_2.server_time
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2._action_info
      L5_2 = L4_2.end_at
      if not L5_2 then
        L5_2 = 0
      end
      L5_2 = L5_2 - L3_2
      if L5_2 <= 0 then
        L5_2 = 0
        A0_2._need_close = true
      end
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "timer_panel"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "timer"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L9_1.timediff_tostring
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L6_2.caption = L7_2
    end
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2._lock_to_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L16_1.update = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "top_obj"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/isometric_tutorial/gui/multy_pack_bg_top.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Sprite
  L5_2 = L5_2()
  L4_2.Image = L2_2
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Pos = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L5_1.create_delayed_container
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.pos = L6_2
  L5_2.scale = 0.5
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.AddObject
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L1_2.object = L4_2
  L6_2 = A0_2
  L5_2 = A0_2.resize_top_bg
  L5_2(L6_2)
end

L16_1.load_top_bg = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "top_obj"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.resize_top
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L16_1.resize_top_bg = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if not A1_2 then
    return
  end
  L2_2 = A1_2.object
  if not L2_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.borders
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L4_2.left
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L4_2.top
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = A0_2.root
  L7_2 = L7_2.width
  L7_2 = L7_2 + L5_2
  L8_2 = L4_2.right
  if not L8_2 then
    L8_2 = L5_2
  end
  L7_2 = L7_2 + L8_2
  L8_2 = A0_2.root
  L8_2 = L8_2.height
  L8_2 = L8_2 + L6_2
  L9_2 = L4_2.bottom
  if not L9_2 then
    L9_2 = L6_2
  end
  L8_2 = L8_2 + L9_2
  L9_2 = 0.4444444444444444
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = L7_2 / 1260
  L12_2 = L8_2 / 720
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = -L6_2
  L12_2 = 720 * L10_2
  L12_2 = L12_2 - L8_2
  L12_2 = L12_2 * 0.5
  L11_2 = L11_2 - L12_2
  L12_2 = A0_2._units_bottom
  if L12_2 then
    L12_2 = A0_2._units_base_bottom
    L12_2 = L12_2 / L9_2
    L13_2 = L8_2 - L6_2
    L14_2 = math
    L14_2 = L14_2.max
    L15_2 = L10_2
    L16_2 = A0_2._units_scale
    L16_2 = L9_2 * L16_2
    L17_2 = A0_2._units_bottom
    L17_2 = L13_2 - L17_2
    L18_2 = 720 - L12_2
    L17_2 = L17_2 / L18_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L10_2 = L14_2
    L14_2 = A0_2._units_bottom
    L15_2 = L12_2 * L10_2
    L11_2 = L14_2 - L15_2
  end
  if not (0 < L5_2) and not (0 < L6_2) then
    L12_2 = L4_2.right
    if not L12_2 then
      L12_2 = 0
    end
    if not (0 < L12_2) then
      L12_2 = L4_2.bottom
      if not L12_2 then
        L12_2 = 0
      end
      if not (0 < L12_2) then
        goto lbl_92
      end
    end
  end
  L12_2 = L10_2 * 1.08
  L13_2 = L12_2 - L10_2
  L13_2 = 720 * L13_2
  L11_2 = L11_2 - L13_2
  L10_2 = L12_2
  ::lbl_92::
  L3_2.Scale = L10_2
  L12_2 = -L5_2
  L13_2 = 1260 * L10_2
  L13_2 = L13_2 - L7_2
  L13_2 = L13_2 * 0.5
  L12_2 = L12_2 - L13_2
  L3_2.TranslateX = L12_2
  L3_2.TranslateY = L11_2
end

L16_1.resize_top = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1.resize_hero_back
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

L16_1.on_screen_resize = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = A0_2._extra_data
  L3_2 = L3_2.energy
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L2_2
    L5_2 = {}
    L6_2 = L14_1.reward_type
    L6_2 = L6_2.energy
    L5_2.type = L6_2
    L6_2 = A0_2._extra_data
    L6_2 = L6_2.energy
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._extra_data
  L3_2 = L3_2.gold
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L2_2
    L5_2 = {}
    L6_2 = L14_1.reward_type
    L6_2 = L6_2.money
    L5_2.type = L6_2
    L6_2 = A0_2._extra_data
    L6_2 = L6_2.gold
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._extra_data
  L3_2 = L3_2.item_id
  if L3_2 then
    L3_2 = A0_2._extra_data
    L3_2 = L3_2.item_amount
    if L3_2 then
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = L2_2
      L5_2 = {}
      L6_2 = L14_1.reward_type
      L6_2 = L6_2.item
      L5_2.type = L6_2
      L6_2 = A0_2._extra_data
      L6_2 = L6_2.item_id
      L5_2.id = L6_2
      L6_2 = A0_2._extra_data
      L6_2 = L6_2.item_amount
      L5_2.amount = L6_2
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = A0_2._extra_data
  L3_2 = L3_2.skillpoints
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L2_2
    L5_2 = {}
    L6_2 = L14_1.extra_reward_type
    L6_2 = L6_2.skillpoints
    L5_2.type = L6_2
    L6_2 = A0_2._extra_data
    L6_2 = L6_2.skillpoints
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.all_rewards_popup
  L4_2 = L3_2
  L3_2 = L3_2.update_info
  L5_2 = L2_2
  L6_2 = nil
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.all_rewards_popup
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["tutor_multy_pack.popup_title"]
    L3_2.caption = L4_2
  end
  L4_2 = A0_2.all_rewards_popup
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L16_1.on_chest_img_MouseButtonClick = L18_1
return L16_1
