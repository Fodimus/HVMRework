local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.iap"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.vip.vip_shop_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.commands"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.constants"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.season_battle.reward_popup"
L15_1 = L15_1(L16_1)
L16_1 = L1_1.class
L17_1 = L2_1
L16_1 = L16_1(L17_1)
L16_1.name = "choice_legend_hero_wnd"
L16_1.parent_visible = true

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/choice_legend_hero.layout"
  L1_2 = {}
  A0_2._heroes_data = L1_2
  L1_2 = {}
  A0_2._item_animation = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.set_data
  L1_2(L2_2)
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.choice_legend_hero
  L4_2 = L2_2
  L3_2 = L2_2.get_reward_data
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.prefix
  A0_2._action_prefix = L4_2
  L4_2 = L3_2.heroes
  A0_2._heroes = L4_2
  A0_2._idx = 1
  L5_2 = A0_2
  L4_2 = A0_2.update_data
  L4_2(L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_info
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.end_at
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 - L1_2
  A0_2._timer = L5_2
end

L16_1.set_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._heroes_data
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = A0_2._heroes
    L3_2 = A0_2._idx
    L2_2 = L2_2[L3_2]
    L3_2 = L0_1
    L4_2 = L3_2
    L3_2 = L3_2.get_hero_with_stone
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = {}
    L4_2.stone_id = L2_2
    L4_2.hero_def = L3_2
    L1_2 = L4_2
    L4_2 = A0_2._heroes_data
    L5_2 = A0_2._idx
    L4_2[L5_2] = L1_2
  end
  A0_2.data = L1_2
end

L16_1.update_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._action_prefix
  if L1_2 then
    L1_2 = A0_2._action_prefix
    if L1_2 ~= "" then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "action_name"
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = TRSTR
      L3_2 = "action.choice_legend_hero."
      L4_2 = A0_2._action_prefix
      L5_2 = ".name"
      L3_2 = L3_2 .. L4_2 .. L5_2
      L2_2 = L2_2[L3_2]
      L1_2.caption = L2_2
    end
  end
  L1_2 = L8_1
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
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_products
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_pointer
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.controller
    if L1_2 then
      L1_2 = A0_2.skeleton
      L2_2 = L1_2
      L1_2 = L1_2.stop_last_sound
      L1_2(L2_2)
      L1_2 = A0_2.skeleton
      L1_2 = L1_2.controller
      L2_2 = L1_2
      L1_2 = L1_2.Clear
      L1_2(L2_2)
      L1_2 = A0_2.skeleton
      L1_2.controller = nil
    end
  end
  L1_2 = 0.15
  L2_2 = A0_2.data
  L2_2 = L2_2.hero_def
  L3_2 = L7_1.create_delayed_container
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = -50
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_scene"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.width
  L7_2 = L5_2.height
  L9_2 = L5_2
  L8_2 = L5_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L0_3(L1_3)
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L6_2 * 0.5
  L10_2 = L7_2 * 0.85
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.Translate = L8_2
  L8_2 = L3_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L0_1
  L10_2 = L9_2
  L9_2 = L9_2.get_unit_skelet
  L11_2 = L2_2.id
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L4_1.load_skeleton_animation
  L11_2 = {}
  L11_2.skelet = L9_2
  L11_2.shared = true
  L12_2 = L0_1
  L13_2 = L12_2
  L12_2 = L12_2.get_animations_info
  L14_2 = L9_2
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.scale
  L12_2 = L12_2 / L1_2
  L11_2.scale = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  A0_2.skeleton = L10_2
  L11_2 = A0_2.skeleton
  L11_2 = L11_2.controller
  L12_2 = L11_2
  L11_2 = L11_2.StartAnimation
  L13_2 = "Idle"
  L14_2 = 0
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = Sandbox
  L11_2 = L11_2.ContainerShader
  L11_2 = L11_2()
  L13_2 = L11_2
  L12_2 = L11_2.AddObject
  L14_2 = L10_2.container
  L12_2(L13_2, L14_2)
  L12_2 = Sandbox
  L12_2 = L12_2.modules
  L12_2 = L12_2.spine
  if L12_2 then
    L13_2 = L11_2
    L12_2 = L11_2.GetTransformModificator
    L12_2 = L12_2(L13_2)
    L13_2 = math
    L13_2 = L13_2.pi
    L13_2 = L13_2 * 0.5
    L12_2.Angle = L13_2
  else
    L13_2 = L11_2
    L12_2 = L11_2.GetTransformModificator
    L12_2 = L12_2(L13_2)
    L13_2 = math
    L13_2 = L13_2.pi
    L13_2 = -L13_2
    L13_2 = L13_2 * 0.5
    L12_2.Angle = L13_2
  end
  L12_2 = L4_1.load_skeleton_animation
  L13_2 = {}
  L13_2.scale = L1_2
  L13_2.skelet = "/images/scenes/new_hero/hero_show.nxa"
  L12_2 = L12_2(L13_2)
  L14_2 = L3_2
  L13_2 = L3_2.AddObject
  L15_2 = L12_2.container
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L12_2.controller
  L13_2(L14_2, L15_2)
  L13_2 = L12_2.controller
  L14_2 = L13_2
  L13_2 = L13_2.StartAnimation
  L15_2 = "Loop"
  L16_2 = 0
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L12_2.object
  L14_2 = L13_2
  L13_2 = L13_2.SetAttachement
  L15_2 = "hero"
  L16_2 = L11_2
  L13_2(L14_2, L15_2, L16_2)
  L5_2.object = L3_2
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "hero_name"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L6_1.get_hero_name
  L15_2 = L2_2.id
  L14_2 = L14_2(L15_2)
  L13_2.caption = L14_2
  L14_2 = A0_2
  L13_2 = A0_2.fill_skills
  L13_2(L14_2)
end

L16_1.setup_hero = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.data
  L1_2 = L1_2.hero_def
  L2_2 = {}
  L3_2 = assert
  L4_2 = L0_1.skill_slots
  L4_2 = L4_2.by_id
  L5_2 = L1_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.groups
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = {}
    L8_2.idx = L7_2
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2.skill_id
    L8_2.id = L9_2
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2.icon
    L8_2.icon = L9_2
    L9_2 = L0_1.skills
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L8_2.def = L9_2
    L10_2 = L8_2.id
    L11_2 = L1_2.basic_skill
    L11_2 = L11_2.id
    if L10_2 ~= L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = L7_1.setup_skill_panel
  L5_2 = L2_2
  L6_2 = {}
  L6_2.anim_off = true
  L4_2(L5_2, L6_2)
end

L16_1.fill_skills = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.data
  L1_2 = L1_2.hero_def
  L2_2 = L1_2.tap_preview_anim
  if L2_2 == "" then
    L2_2 = "Cheer"
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = L1_2.tap_preview_anim
  ::lbl_10::
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = L2_2
  L6_2 = 1
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.AddAnimation
  L5_2 = "Idle"
  L6_2 = 0
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.on_hero_click = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "choice_legend_hero"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.sale_def
  L4_2 = 1
  L5_2 = 2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "sale_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L10_2 = A0_2
      L9_2 = A0_2.update_product
      L11_2 = L7_2
      L12_2 = L8_2
      L13_2 = L3_2.variants
      L13_2 = L13_2.by_id
      L13_2 = L13_2[L7_2]
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
end

L16_1.setup_products = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  if not A3_2 then
    return
  end
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "hot"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.donate
  L5_2 = L5_2.by_id
  L6_2 = A3_2.donate_id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.sale
  end
  L4_2.visible = L6_2
  if L6_2 then
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "hot_count"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = "x"
    L9_2 = L6_2
    L8_2 = L8_2 .. L9_2
    L7_2.caption = L8_2
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "hot_descr"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L1_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["newbie_offer.benefit"]
    L11_2 = L6_2 * 100
    L9_2.count = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.caption = L8_2
  end
  L8_2 = A2_2
  L7_2 = A2_2.findWidget
  L9_2 = "item_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L9_1.fill_layout
  L9_2 = L7_2
  L10_2 = {}
  L11_2 = A0_2.data
  L11_2 = L11_2.stone_id
  L10_2.id = L11_2
  L11_2 = A3_2.count
  L10_2.amount = L11_2
  L8_2(L9_2, L10_2)
  L8_2 = L5_2.gems
  L9_2 = L5_2.bonus
  L8_2 = L8_2 + L9_2
  L9_2 = L0_1.vip_levels
  L9_2 = L9_2.by_level
  L10_2 = math
  L10_2 = L10_2.floor
  L11_2 = L3_1.instance
  L11_2 = L11_2.model
  L11_2 = L11_2.user
  L11_2 = L11_2.stats
  L11_2 = L11_2.vip_level
  L11_2 = L9_2[L11_2]
  L11_2 = L11_2.level_bonus
  L11_2 = 10 * L11_2
  L11_2 = L11_2 + 0.5
  L10_2 = L10_2(L11_2)
  L10_2 = 1000 + L10_2
  L11_2 = math
  L11_2 = L11_2.ceil
  L12_2 = L8_2 * L10_2
  L12_2 = L12_2 / 1000
  L11_2 = L11_2(L12_2)
  L13_2 = A2_2
  L12_2 = A2_2.findWidget
  L14_2 = "gems_all_tb"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L5_1.int_to_string
  L14_2 = L11_2
  L13_2 = L13_2(L14_2)
  L14_2 = "#ffffff"
  L15_2 = TRSTR
  L15_2 = L15_2.icon_gems
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.caption = L13_2
  L13_2 = A2_2
  L12_2 = A2_2.findWidget
  L14_2 = "vip_points"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L1_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["vip_shop.base_gems_format"]
  L16_2 = L5_2.vip_points
  if not L16_2 then
    L16_2 = L5_2.gems
  end
  L14_2.points = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L13_2 = A2_2
  L12_2 = A2_2.findWidget
  L14_2 = "buy"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L10_1
  L14_2 = L13_2
  L13_2 = L13_2.get_localized_price
  L15_2 = L5_2
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.caption = L13_2
  L13_2 = L7_1.setup_button_click
  L14_2 = L12_2
  
  function L15_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L13_2(L14_2, L15_2)
  L13_2 = L7_1.setup_button_click
  L15_2 = A2_2
  L14_2 = A2_2.findWidget
  L16_2 = "pack_base"
  L14_2 = L14_2(L15_2, L16_2)
  
  function L15_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L13_2(L14_2, L15_2)
  L13_2 = A0_2._item_animation
  L13_2 = L13_2[A1_2]
  if not L13_2 then
    L13_2 = L7_1.create_legend_animation
    L14_2 = A2_2
    L15_2 = A0_2.thread
    L16_2 = {}
    L16_2.scale = 0.4
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = A0_2._item_animation
    L13_2[A1_2] = true
  end
end

L16_1.update_product = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "choice_legend_hero"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.sale_def
  L5_2 = L3_2.active
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  L5_2 = L4_2.variants
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  if not L5_2 then
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.start_thread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    A0_2.lock_close = true
    L0_3 = L12_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.data
    L1_3 = L1_3.stone_id
    L2_3 = {}
    L3_3 = L5_2.donate_id
    L2_3.donate_id = L3_3
    L2_3.stone_id = L1_3
    L3_3 = L3_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.exec_sync_command
    L5_3 = L13_1.choice_legend_hero_set
    L6_3 = L2_3
    L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L5_3(L6_3)
    L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L6_3 = L0_3
    L5_3 = L0_3.close
    L5_3(L6_3)
    if L3_3 and L4_3 then
      L5_3 = L0_1.donate
      L5_3 = L5_3.by_id
      L6_3 = L5_2.donate_id
      L5_3 = L5_3[L6_3]
      L6_3 = A0_2.root
      L7_3 = L6_3
      L6_3 = L6_3.findWidget
      L8_3 = "sale_"
      L9_3 = A1_2
      L8_3 = L8_3 .. L9_3
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L11_1.purchas_item_select
      L8_3 = L5_3
      L9_3 = A0_2
      L10_3 = L6_3
      L11_3 = true
      L7_3(L8_3, L9_3, L10_3, L11_3)
    end
    A0_2.lock_close = false
  end
  
  L6_2(L7_2, L8_2)
end

L16_1.on_purchase_click = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L11_1.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L7_1.drop_widget
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
end

L16_1.drop_rewards = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    L2_2 = A0_2._heroes
    L1_2 = #L2_2
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_hero
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_products
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L16_1.on_prev_button_MouseButtonClick = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 + 1
  L2_2 = A0_2._heroes
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_hero
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_products
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L16_1.on_nex_button_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._pointers
  if not L1_2 then
    L1_2 = {}
    A0_2._pointers = L1_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "pointer_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = 0
    L3_2 = 18
    L4_2 = 1
    L5_2 = A0_2._heroes
    L5_2 = #L5_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L9_2 = L1_2
      L8_2 = L1_2.createWidget
      L10_2 = "MultistateWidget"
      L11_2 = "nx_hero_select_pointers"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = L7_2 - 1
      L13_2 = L13_2 * L3_2
      L13_2 = L2_2 + L13_2
      L14_2 = 0
      L15_2 = 8
      L16_2 = 8
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L14_2 = "Center"
      L13_2 = L13_2(L14_2)
      L14_2 = ""
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L9_2 = A0_2._idx
      if L7_2 == L9_2 then
        L9_2 = 0
        if L9_2 then
          goto lbl_42
        end
      end
      L9_2 = 1
      ::lbl_42::
      L8_2.multistate = L9_2
      L9_2 = A0_2._pointers
      L9_2[L7_2] = L8_2
    end
    L4_2 = A0_2._heroes
    L4_2 = #L4_2
    L4_2 = L3_2 * L4_2
    L4_2 = L4_2 - 10
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = L4_2
    L7_2 = L1_2.height
    L5_2 = L5_2(L6_2, L7_2)
    L1_2.size = L5_2
    L5_2 = 480 - L4_2
    L5_2 = L5_2 / 2
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2
    L8_2 = L1_2.top
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.position = L6_2
  else
    L1_2 = 1
    L2_2 = A0_2._heroes
    L2_2 = #L2_2
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2._pointers
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2._idx
      if L4_2 == L6_2 then
        L6_2 = 0
        if L6_2 then
          goto lbl_79
        end
      end
      L6_2 = 1
      ::lbl_79::
      L5_2.multistate = L6_2
    end
  end
end

L16_1.set_pointer = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.legend_quantum_popup
  if L1_2 then
    L1_2 = A0_2.legend_quantum_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L16_1.on_close_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._timer
  L2_2 = L2_2 - A1_2
  A0_2._timer = L2_2
  L2_2 = A0_2._timer
  if L2_2 <= 0 then
    A0_2.need_close = true
  end
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.need_close
  if L2_2 then
    L2_2 = A0_2.lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L16_1.update = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "choice_legend_hero"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.end_at
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 - L1_2
  A0_2._timer = L3_2
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = "window_show"
  L2_2.k1 = "gems_purchase"
  L2_2.k2 = "choice_legend_hero"
  L4_2 = L1_2.level
  L2_2.type = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.send_open_stat = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = A0_2._heroes
  L3_2 = A0_2._idx
  L2_2 = L2_2[L3_2]
  L1_2.reward_id = L2_2
  L2_2 = L14_1.reward_type
  L2_2 = L2_2.item
  L1_2.reward_type = L2_2
  L2_2 = A0_2.legend_quantum_popup
  if not L2_2 then
    L2_2 = L15_1
    L3_2 = A0_2.root
    L2_2 = L2_2(L3_2)
    A0_2.legend_quantum_popup = L2_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_descr_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.legend_quantum_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L6_2 = L1_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.on_skin_descr_info_MouseButtonClick = L17_1
return L16_1
