local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L16_1 = require
L17_1 = "utils.unit_utils"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.hero_cell"
L17_1 = L17_1(L18_1)
L18_1 = L1_1.class
L19_1 = L2_1
L18_1 = L18_1(L19_1)
L18_1.name = "depths_chaos_packs_window"

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/equality_arena/packs_window.layout"
  L2_2 = {}
  A0_2._heroes_data = L2_2
  L2_2 = {}
  A0_2._item_animation = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_data
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2.skeletons = L2_2
end

L18_1._init = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_season_units
  L3_2 = L3_2(L4_2)
  A0_2._heroes = L3_2
  A0_2._idx = 1
  if A1_2 then
    L3_2 = L1_1.ifind
    L4_2 = A0_2._heroes
    
    function L5_2(A0_3)
      local L1_3
      L1_3 = A1_2
      L1_3 = A0_3 == L1_3
      return L1_3
    end
    
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L3_2 or L5_2
    if not L3_2 then
      L5_2 = A0_2._idx
    end
    A0_2._idx = L5_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_data
  L3_2(L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "depths_chaos"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.end_at
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 - L2_2
  A0_2._timer = L4_2
end

L18_1.set_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._heroes_data
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = A0_2._heroes
    L3_2 = A0_2._idx
    L2_2 = L2_2[L3_2]
    L3_2 = L0_1.units
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    L4_2 = {}
    L4_2.hero_id = L2_2
    L5_2 = L3_2.soul_stone_id
    L4_2.stone_id = L5_2
    L4_2.hero_def = L3_2
    L1_2 = L4_2
    L4_2 = A0_2._heroes_data
    L5_2 = A0_2._idx
    L4_2[L5_2] = L1_2
  end
  A0_2.data = L1_2
end

L18_1.update_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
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
  L1_2 = A0_2.setup_header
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

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pack_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.fill_season_bonus_caption
  L4_2 = "eq_arena_pack.descr"
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L1_2.caption = L3_2
end

L18_1.setup_header = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.controller
    if L1_2 then
      L1_2 = A0_2.skeleton
      L2_2 = L1_2
      L1_2 = L1_2.stop_last_sound
      L1_2(L2_2)
      L1_2 = A0_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2.skeleton
      L3_2 = L3_2.controller
      L1_2(L2_2, L3_2)
    end
  end
  L1_2 = A0_2.data
  L1_2 = L1_2.hero_def
  L2_2 = 0.15
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_scene"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._show_anim
  if not L4_2 then
    L4_2 = L7_1.create_delayed_container
    L5_2 = {}
    L6_2 = {}
    L7_2 = 0
    L8_2 = -50
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.pos = L6_2
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L6_2 = L3_2.width
    L7_2 = L3_2.height
    L8_2 = Sandbox
    L8_2 = L8_2.Vector2f
    L9_2 = L6_2 * 0.5
    L10_2 = L7_2 * 0.85
    L8_2 = L8_2(L9_2, L10_2)
    L5_2.Translate = L8_2
    L8_2 = Sandbox
    L8_2 = L8_2.ContainerShader
    L8_2 = L8_2()
    L9_2 = Sandbox
    L9_2 = L9_2.modules
    L9_2 = L9_2.spine
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.GetTransformModificator
      L9_2 = L9_2(L10_2)
      L10_2 = math
      L10_2 = L10_2.pi
      L10_2 = L10_2 * 0.5
      L9_2.Angle = L10_2
    else
      L10_2 = L8_2
      L9_2 = L8_2.GetTransformModificator
      L9_2 = L9_2(L10_2)
      L10_2 = math
      L10_2 = L10_2.pi
      L10_2 = -L10_2
      L10_2 = L10_2 * 0.5
      L9_2.Angle = L10_2
    end
    L9_2 = L4_1.load_skeleton_animation
    L10_2 = {}
    L10_2.scale = L2_2
    L10_2.skelet = "/images/scenes/new_hero/hero_show.nxa"
    L9_2 = L9_2(L10_2)
    L11_2 = L4_2
    L10_2 = L4_2.AddObject
    L12_2 = L9_2.container
    L10_2(L11_2, L12_2)
    L10_2 = A0_2.thread
    L11_2 = L10_2
    L10_2 = L10_2.AddThread
    L12_2 = L9_2.controller
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = "Loop"
    L13_2 = 0
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L9_2.object
    L11_2 = L10_2
    L10_2 = L10_2.SetAttachement
    L12_2 = "hero"
    L13_2 = L8_2
    L10_2(L11_2, L12_2, L13_2)
    L3_2.object = L4_2
    A0_2._hero_container = L8_2
    A0_2._show_anim = L9_2
  end
  L4_2 = A0_2.skeletons
  L5_2 = A0_2.data
  L5_2 = L5_2.hero_id
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L5_2 = L3_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L6_2 = L0_1
    L7_2 = L6_2
    L6_2 = L6_2.find_default_skin
    L8_2 = L1_2.id
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1
    L8_2 = L7_2
    L7_2 = L7_2.get_unit_skelet
    L9_2 = L1_2.id
    L10_2 = L5_2
    L11_2 = L6_2.id
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = L4_1.load_skeleton_animation
    L9_2 = {}
    L9_2.skelet = L7_2
    L9_2.shared = true
    L10_2 = L0_1
    L11_2 = L10_2
    L10_2 = L10_2.get_animations_info
    L12_2 = L7_2
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2.scale
    L10_2 = L10_2 / L2_2
    L9_2.scale = L10_2
    L8_2 = L8_2(L9_2)
    L4_2 = L8_2
    L8_2 = A0_2.skeletons
    L9_2 = A0_2.data
    L9_2 = L9_2.hero_id
    L8_2[L9_2] = L4_2
  end
  L5_2 = L4_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "Idle"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.controller
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._hero_container
  L6_2 = L5_2
  L5_2 = L5_2.Clear
  L5_2(L6_2)
  L5_2 = A0_2._hero_container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = L4_2.container
  L5_2(L6_2, L7_2)
  A0_2.skeleton = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L6_1.get_hero_name
  L7_2 = L1_2.id
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.fill_skills
  L5_2(L6_2)
end

L18_1.setup_hero = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.on_hero_click
  L2_2(L3_2)
end

L18_1.on_hero_scene_MouseButtonClick = L19_1

function L19_1(A0_2)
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

L18_1.fill_skills = L19_1

function L19_1(A0_2)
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

L18_1.on_hero_click = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.data
  L2_2 = L2_2.hero_id
  L3_2 = ipairs
  L4_2 = L0_1.depths_chaos_heroes_packs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.packs
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L16_1.is_legend
    L9_2 = L2_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = L7_2.is_legend
      if L8_2 then
        return L7_2
    end
    else
      L8_2 = L16_1.is_premium
      L9_2 = L2_2
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L8_2 = L7_2.is_legend
        if not L8_2 then
          return L7_2
        end
      end
    end
  end
end

L18_1.get_pack_def = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = 1
  L2_2 = 2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2.get_pack_def
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "sale_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.update_product
      L9_2 = L4_2
      L10_2 = L6_2
      L11_2 = L5_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L18_1.setup_products = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if not A3_2 then
    return
  end
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "hot"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A3_2.donate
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
  L11_2 = A3_2.stone
  L10_2.amount = L11_2
  L8_2(L9_2, L10_2)
  L8_2 = L5_2.gems
  L9_2 = L5_2.bonus
  L8_2 = L8_2 + L9_2
  L9_2 = L3_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.get_vip_bonus_gems
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A3_2.attack
  L12_2 = A2_2
  L11_2 = A2_2.findWidget
  L13_2 = "gems_all_tb"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L5_1.int_to_string
  L13_2 = L9_2
  L12_2 = L12_2(L13_2)
  L13_2 = "#ffffff"
  L14_2 = TRSTR
  L14_2 = L14_2.icon_gems
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2.caption = L12_2
  L12_2 = A2_2
  L11_2 = A2_2.findWidget
  L13_2 = "attacks"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L5_1.int_to_string
  L13_2 = L10_2
  L12_2 = L12_2(L13_2)
  L13_2 = "#ffffff"
  L14_2 = TRSTR
  L14_2 = L14_2.icon_depths_chaos_attack
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2.caption = L12_2
  L11_2 = L7_1.center_widgets_in_container_h
  L13_2 = A2_2
  L12_2 = A2_2.findWidget
  L14_2 = "frame"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = {}
  L15_2 = A2_2
  L14_2 = A2_2.findWidget
  L16_2 = "gems_all_tb"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = A2_2
  L15_2 = A2_2.findWidget
  L17_2 = "attacks"
  L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2)
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L13_2[4] = L17_2
  L14_2 = nil
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A2_2
  L11_2 = A2_2.findWidget
  L13_2 = "vip_points"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L1_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["vip_shop.base_gems_format"]
  L15_2 = L5_2.vip_points
  if not L15_2 then
    L15_2 = L5_2.gems
  end
  L13_2.points = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L12_2 = A2_2
  L11_2 = A2_2.findWidget
  L13_2 = "buy"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L10_1
  L13_2 = L12_2
  L12_2 = L12_2.get_localized_price
  L14_2 = L5_2
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.caption = L12_2
  L12_2 = L7_1.setup_button_click
  L13_2 = L11_2
  
  function L14_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L12_2(L13_2, L14_2)
  L12_2 = L7_1.setup_button_click
  L14_2 = A2_2
  L13_2 = A2_2.findWidget
  L15_2 = "pack_base"
  L13_2 = L13_2(L14_2, L15_2)
  
  function L14_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L12_2(L13_2, L14_2)
  L12_2 = A0_2._item_animation
  L12_2 = L12_2[A1_2]
  if not L12_2 then
    L12_2 = A0_2._item_animation
    L13_2 = L7_1.create_legend_animation
    L14_2 = A2_2
    L15_2 = A0_2.thread
    L16_2 = {}
    L16_2.scale = 0.4
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L12_2[A1_2] = L13_2
  end
  L12_2 = A0_2.data
  L12_2 = L12_2.hero_id
  L14_2 = A2_2
  L13_2 = A2_2.findWidget
  L15_2 = "item_animation"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L16_1.is_premium
  L15_2 = L12_2
  L14_2 = L14_2(L15_2)
  L13_2.visible = L14_2
end

L18_1.update_product = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "depths_chaos"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_pack_def
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    A0_2.lock_close = true
    L0_3 = L12_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.data
    L1_3 = L1_3.hero_id
    L2_3 = {}
    L2_3.action = "depths_chaos"
    L2_3.pack_id = L1_3
    L3_3 = L3_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.exec_sync_command
    L5_3 = L13_1.action_set_pack
    L6_3 = L2_3
    L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L5_3(L6_3)
    L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L6_3 = L0_3
    L5_3 = L0_3.close
    L5_3(L6_3)
    if L3_3 and L4_3 then
      L5_3 = L4_2.donate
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
  
  L5_2(L6_2, L7_2)
end

L18_1.on_purchase_click = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "attacks"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A1_2
  end
  L5_2 = {}
  L6_2 = L4_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = L4_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = L4_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = L4_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = A0_2.scene
  L7_2 = L6_2
  L6_2 = L6_2.drop_resource
  L8_2 = {}
  L10_2 = A2_2
  L9_2 = A2_2.get_locker
  L11_2 = "depths_chaos_attack"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.locker = L9_2
  L8_2.count = A3_2
  L8_2.start_pos = L5_2
  L6_2(L7_2, L8_2)
end

L18_1.drop_rewards = L19_1

function L19_1(A0_2, ...)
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

L18_1.on_prev_button_MouseButtonClick = L19_1

function L19_1(A0_2, ...)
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

L18_1.on_nex_button_MouseButtonClick = L19_1

function L19_1(A0_2)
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
    L3_2 = 32
    L4_2 = 1
    L5_2 = A0_2._heroes
    L5_2 = #L5_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L9_2 = L1_2
      L8_2 = L1_2.createWidget
      L10_2 = "MaskImageWidget"
      L11_2 = "nx_hero_cell_icon"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = L2_2
      L14_2 = 0
      L15_2 = 30
      L16_2 = 30
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L14_2 = "Center"
      L13_2 = L13_2(L14_2)
      L14_2 = "hero_icon"
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L9_2 = A0_2._idx
      L9_2 = L7_2 ~= L9_2
      L10_2 = L17_1.fill_layout
      L11_2 = L8_2
      L12_2 = {}
      L13_2 = A0_2._heroes
      L13_2 = L13_2[L7_2]
      L12_2.id = L13_2
      L12_2.rank = 1
      L13_2 = {}
      L13_2.disabled = L9_2
      L10_2(L11_2, L12_2, L13_2)
      L8_2.inheritsPick = false
      L8_2.needMouse = true
      L10_2 = L16_1.is_premium
      L11_2 = A0_2._heroes
      L11_2 = L11_2[L7_2]
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = L8_2
        L10_2 = L8_2.findSkinWidget
        L12_2 = "hero_frame"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L6_1.get_legend_hero_color
        L11_2 = L11_2()
        L10_2.colour = L11_2
      end
      L10_2 = A0_2._pointers
      L10_2[L7_2] = L8_2
      L2_2 = L2_2 + L3_2
      L10_2 = L7_1.setup_button_click
      L11_2 = L8_2
      
      function L12_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.go_to_hero
        L2_3 = L7_2
        L0_3(L1_3, L2_3)
      end
      
      L10_2(L11_2, L12_2)
    end
    L4_2 = L2_2 - 2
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
      L6_2 = L1_1.iif
      L7_2 = A0_2._idx
      L7_2 = L4_2 == L7_2
      L8_2 = "#ffffff"
      L9_2 = "#808080"
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L5_2.colour = L6_2
      L7_2 = L16_1.is_premium
      L8_2 = A0_2._heroes
      L8_2 = L8_2[L4_2]
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = L5_2
        L7_2 = L5_2.findSkinWidget
        L9_2 = "hero_frame"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L6_1.get_legend_hero_color
        L8_2 = L8_2()
        L7_2.colour = L8_2
      end
    end
  end
end

L18_1.set_pointer = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._idx
  if L2_2 ~= A1_2 then
    L2_2 = A0_2._heroes
    L2_2 = L2_2[A1_2]
    if L2_2 then
      A0_2.lock_close = true
      A0_2._idx = A1_2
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
  end
end

L18_1.go_to_hero = L19_1

function L19_1(A0_2, ...)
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
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L18_1.on_close = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_close_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._timer
  L2_2 = L2_2 - A1_2
  A0_2._timer = L2_2
  L2_2 = A0_2._timer
  if L2_2 <= 0 then
    A0_2.need_close = true
  end
  L2_2 = L18_1.baseclass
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

L18_1.update = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L18_1.baseclass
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
  L4_2 = "depths_chaos"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.end_at
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 - L1_2
  A0_2._timer = L3_2
end

L18_1.on_show_modal = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = A0_2.data
  L2_2 = L2_2.stone_id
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

L18_1.on_skin_descr_info_MouseButtonClick = L19_1
return L18_1
