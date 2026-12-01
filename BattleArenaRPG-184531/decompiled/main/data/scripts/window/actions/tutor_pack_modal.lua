local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.hero_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.hero"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.unit_utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.season_battle.reward_popup"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "tutor_pack_modal"
L16_1 = {}
L16_1.HeroFire = "lava"

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._time = 0
  A0_2.layout = "ui/actions/tutor_pack_window.layout"
end

L15_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_data
  L1_2(L2_2)
  L1_2 = A0_2._extra_data
  if L1_2 then
    L1_2 = A0_2._extra_data
    L1_2 = L1_2.hero_id
    if L1_2 then
      goto lbl_17
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  do return end
  ::lbl_17::
  L1_2 = L10_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup2.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skill_popup = L1_2
  L1_2 = L14_1
  L2_2 = A0_2.root
  L3_2 = "legend_packs"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.hero_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L15_1.on_show = L17_1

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
  L5_2 = "tutor_pack"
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

L15_1.get_action_data = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_data
  L1_2(L2_2)
end

L15_1.on_show_modal = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2._extra_data
  L1_2 = L1_2.hero_id
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.find_default_skin
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.skelet
  L3_2 = L16_1[L3_2]
  if not L3_2 then
    L3_2 = L2_2.bg_name
  end
  L4_2 = L6_1.setup_hero_back
  L5_2 = L3_2 or L5_2
  if not L3_2 then
    L5_2 = "lava"
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "background_obj"
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L5_2 = A0_2
  L4_2 = A0_2.load_unit
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "header_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "bg_gradient"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.absolutePosition
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L5_2.left
  L9_2 = L6_2.top
  L10_2 = L4_2.height
  L9_2 = L9_2 + L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.position = L7_2
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/isometric_tutorial/gui/bg_gradient.nxi"
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.image = L7_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "name_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_1.get_unit_name
  L9_2 = L1_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/isometric_tutorial/gui/bg_header_gradient.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.image = L9_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "title_parent"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2.Transform
  L11_2 = {}
  L12_2 = L9_2.width
  L12_2 = L12_2 * 0.5
  L13_2 = L9_2.height
  L13_2 = L13_2 * 0.5
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L9_2.Origin = L11_2
  L10_2.Scale = 1.5
  L11_2 = {}
  A0_2.skill_list = L11_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "skills_panel"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L4_1.skill_slots
  L12_2 = L12_2.by_id
  L12_2 = L12_2[L1_2]
  L12_2 = L12_2.groups
  L13_2 = L4_1.units
  L13_2 = L13_2.by_id
  L13_2 = L13_2[L1_2]
  L14_2 = 0
  L15_2 = 1
  L16_2 = #L12_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = L12_2[L18_2]
    L19_2 = L19_2.skill_id
    L20_2 = L13_2.basic_skill
    L20_2 = L20_2.id
    if L19_2 ~= L20_2 then
      L14_2 = L14_2 + 1
      L20_2 = L12_2[L18_2]
      L20_2 = L20_2.icon
      L22_2 = L11_2
      L21_2 = L11_2.findWidget
      L23_2 = "skill_"
      L24_2 = L14_2
      L23_2 = L23_2 .. L24_2
      L21_2 = L21_2(L22_2, L23_2)
      if L21_2 then
        L22_2 = L6_1.get_skill_icon
        L23_2 = L20_2
        L22_2 = L22_2(L23_2)
        L21_2.image = L22_2
        L23_2 = L21_2
        L22_2 = L21_2.eventMouseButtonPressed
        
        function L24_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
          L0_3 = A0_2.skill_popup
          L1_3 = L0_3
          L0_3 = L0_3.show_on_widget
          L2_3 = L21_2
          L3_3 = {}
          L4_3 = TRSTR
          L5_3 = "skill."
          L6_3 = L19_2
          L7_3 = ".name"
          L5_3 = L5_3 .. L6_3 .. L7_3
          L4_3 = L4_3[L5_3]
          L3_3.name = L4_3
          L4_3 = TRSTR
          L5_3 = "skill."
          L6_3 = L19_2
          L7_3 = ".descr"
          L5_3 = L5_3 .. L6_3 .. L7_3
          L4_3 = L4_3[L5_3]
          L3_3.description = L4_3
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L22_2(L23_2, L24_2)
        L22_2 = A0_2.skill_list
        L22_2[L14_2] = L20_2
      end
    end
  end
  L16_2 = A0_2
  L15_2 = A0_2.fill_rewards
  L15_2(L16_2)
  L16_2 = A0_2
  L15_2 = A0_2.setup_buy_btn
  L15_2(L16_2)
end

L15_1.setup_window = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2._extra_data
  L1_2 = L1_2.hero_id
  L2_2 = A0_2._extra_data
  L2_2 = L2_2.hero_level
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = A0_2._extra_data
  L3_2 = L3_2.hero_stars
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rewards"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "hero_stars"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["tutor_pack.hero_tittle"]
  L9_2 = "\n"
  L10_2 = L3_2
  L11_2 = TRSTR
  L11_2 = L11_2["#{icon_star}"]
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.stars_count = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = L12_1.get_ideal
  L7_2 = L1_2
  L8_2 = L2_2
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L6_2.stars = L3_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "item_hero_cell"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L11_1.fill_layout
  L9_2 = L7_2
  L10_2 = L6_2
  L11_2 = {}
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L6_1.rank_to_frame
  L9_2 = L6_2.rank
  L8_2 = L8_2(L9_2)
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "upgrade_frame"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L6_1.rank_to_color
  L11_2 = L6_2.rank
  L10_2 = L10_2(L11_2)
  L9_2.colour = L10_2
  L9_2.multistate = L8_2
  L12_2 = L9_2
  L11_2 = L9_2.findWidget
  L13_2 = "upgrade_label"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L10_2
  L13_2 = L6_1.rank_to_name
  L14_2 = L6_2.rank
  L13_2 = L13_2(L14_2)
  L12_2 = L12_2 .. L13_2
  L11_2.caption = L12_2
  L12_2 = L4_2
  L11_2 = L4_2.findWidget
  L13_2 = "skills_lable"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = TRSTR
  L12_2 = L12_2.LEVEL
  L13_2 = " "
  L14_2 = L2_2
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2.caption = L12_2
  L12_2 = ipairs
  L13_2 = {}
  L14_2 = "skill_top"
  L15_2 = "skill_left"
  L16_2 = "skill_right"
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L18_2 = L4_2
    L17_2 = L4_2.findWidget
    L19_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2)
    if L17_2 then
      L18_2 = A0_2.skill_list
      L18_2 = L18_2[L15_2]
      if L18_2 then
        L18_2 = L6_1.get_skill_icon
        L19_2 = A0_2.skill_list
        L19_2 = L19_2[L15_2]
        L18_2 = L18_2(L19_2)
        L17_2.image = L18_2
        L17_2.inheritsPick = true
        if 1 < L15_2 then
          L17_2.colour = "#969696"
        end
      end
    end
  end
end

L15_1.fill_rewards = L17_1

function L17_1(A0_2)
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
  L14_2 = L2_2
  L13_2 = L2_2.findWidget
  L15_2 = "sale_obj"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.object = L12_2
end

L15_1.setup_buy_btn = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "unit_obj"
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
  L4_2.skelet = "/images/animations/isometric_tutorial_offer.nxa"
  L4_2.shared = true
  L4_2.scale = 0.444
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
  L4_2 = L2_2.AddObject
  L6_2 = L3_2.container
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.realign_anim
  L4_2(L5_2)
end

L15_1.load_unit = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "unit_obj"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2._skeleton
    L2_2 = L2_2.container
    L3_2 = L2_2
    L2_2 = L2_2.GetTransformModificator
    L2_2 = L2_2(L3_2)
    L3_2 = L1_2.width
    L4_2 = 0
    L5_2 = L1_2.absolutePosition
    L6_2 = L5_2.top
    L7_2 = L1_2.height
    L6_2 = L6_2 + L7_2
    L7_2 = A0_2.root
    L7_2 = L7_2.height
    L8_2 = L7_2 - L6_2
    L8_2 = L8_2 + 20
    if 0 < L8_2 then
      L4_2 = L8_2
    end
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = -L3_2
    L10_2 = L10_2 * 0.5
    L11_2 = L4_2
    L9_2 = L9_2(L10_2, L11_2)
    L2_2.Translate = L9_2
  end
end

L15_1.realign_anim = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "tutor_pack"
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
    L7_3 = "rewards"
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

L15_1.on_buy_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2
  L6_2 = A5_2.aproved_hero
  A0_2.aproved_hero = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "item_hero_cell"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_1.drop_rewards_widget
  L8_2 = L6_2
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L7_2 = A2_2.free
  L7_2(L8_2)
end

L15_1.drop_rewards = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skill_popup
  if L1_2 then
    L1_2 = A0_2.skill_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.aproved_hero
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.heroes
    L2_2 = A0_2.aproved_hero
    L1_2 = L1_2[L2_2]
    L2_2 = L1_2
    L1_2 = L1_2.dump
    L1_2 = L1_2(L2_2)
    L2_2 = require
    L3_2 = "window.new_hero_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
end

L15_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._lock_to_close
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L15_1.on_close_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._extra_data
  L2_2 = L2_2.hero_id
  L3_2 = A0_2._extra_data
  L3_2 = L3_2.hero_stars
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = {}
  L5_2 = L13_1.is_legend
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L6_1.get_legend_hero_color
    L6_2 = L6_2()
    if L6_2 then
      goto lbl_19
    end
  end
  L6_2 = "#ffffff"
  ::lbl_19::
  L4_2.color = L6_2
  L6_2 = L6_1.get_hero_name
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L4_2.title = L6_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["high_hero_packs.caption"]
  L9_2 = L3_2
  L10_2 = TRSTR
  L10_2 = L10_2.icon_star
  L9_2 = L9_2 .. L10_2
  L7_2.stars_count = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L4_2.description = L6_2
  L6_2 = A0_2.hero_popup
  L7_2 = L6_2
  L6_2 = L6_2.update_info
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.hero_popup
  L6_2 = L6_2.root
  L7_2 = L6_2
  L6_2 = L6_2.show_on_widget
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
end

L15_1.on_hero_cell_touch_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["tutor_pack.skills_popup_level"]
  L5_2 = A0_2._extra_data
  L5_2 = L5_2.hero_level
  L3_2.level = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["tutor_pack.skills_popup"]
  L4_2.level = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.skill_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["hero_info.skills"]
  L7_2.name = L8_2
  L7_2.description = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L15_1.on_skills_pack_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L15_1.baseclass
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

L15_1.update = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1.resize_hero_back
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "background_obj"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg_gradient"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.absolutePosition
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L2_2.left
  L6_2 = L3_2.top
  L7_2 = L1_2.height
  L6_2 = L6_2 + L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.position = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.realign_anim
  L4_2(L5_2)
end

L15_1.on_screen_resize = L17_1
return L15_1
