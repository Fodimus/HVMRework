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
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.constants"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.season_battle.reward_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.unit_utils"
L15_1 = L15_1(L16_1)
L16_1 = L1_1.class
L17_1 = L2_1
L16_1 = L16_1(L17_1)
L16_1.name = "he_season_packs_window"

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_event/packs_window.layout"
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_action_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.end_at
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 - L2_2
  A0_2._timer = L4_2
  L4_2 = L3_2.current_season
  if L4_2 then
    L4_2 = L3_2.current_season
    L4_2 = L4_2.hero_def
    if L4_2 then
      goto lbl_22
    end
  end
  L4_2 = nil
  ::lbl_22::
  A0_2._hero_def = L4_2
end

L16_1.set_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_data
  L1_2(L2_2)
  L1_2 = A0_2._hero_def
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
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
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L15_1.is_drop_unlocked
  L3_2 = A0_2._hero_def
  L3_2 = L3_2.id
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "pack_descr"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L3_2 = L3_2["he_pack.descr"]
    L4_2 = " "
    L5_2 = TRSTR
    L5_2 = L5_2["he_pack.add_lock.descr"]
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2.caption = L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_hero
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_products
  L2_2(L3_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L2_2 = A0_2._hero_def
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
  L9_2 = L9_2.find_default_skin
  L11_2 = L2_2.id
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1
  L11_2 = L10_2
  L10_2 = L10_2.get_unit_skelet
  L12_2 = L2_2.id
  L13_2 = L8_2
  L14_2 = L9_2.id
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = L4_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = L10_2
  L12_2.shared = true
  L13_2 = L0_1
  L14_2 = L13_2
  L13_2 = L13_2.get_animations_info
  L15_2 = L10_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.scale
  L13_2 = L13_2 / L1_2
  L12_2.scale = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  L14_2 = L11_2.controller
  L12_2(L13_2, L14_2)
  A0_2.skeleton = L11_2
  L12_2 = A0_2.skeleton
  L12_2 = L12_2.controller
  L13_2 = L12_2
  L12_2 = L12_2.StartAnimation
  L14_2 = "Idle"
  L15_2 = 0
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = Sandbox
  L12_2 = L12_2.ContainerShader
  L12_2 = L12_2()
  L14_2 = L12_2
  L13_2 = L12_2.AddObject
  L15_2 = L11_2.container
  L13_2(L14_2, L15_2)
  L13_2 = Sandbox
  L13_2 = L13_2.modules
  L13_2 = L13_2.spine
  if L13_2 then
    L14_2 = L12_2
    L13_2 = L12_2.GetTransformModificator
    L13_2 = L13_2(L14_2)
    L14_2 = math
    L14_2 = L14_2.pi
    L14_2 = L14_2 * 0.5
    L13_2.Angle = L14_2
  else
    L14_2 = L12_2
    L13_2 = L12_2.GetTransformModificator
    L13_2 = L13_2(L14_2)
    L14_2 = math
    L14_2 = L14_2.pi
    L14_2 = -L14_2
    L14_2 = L14_2 * 0.5
    L13_2.Angle = L14_2
  end
  L13_2 = L4_1.load_skeleton_animation
  L14_2 = {}
  L14_2.scale = L1_2
  L14_2.skelet = "/images/scenes/new_hero/hero_show.nxa"
  L13_2 = L13_2(L14_2)
  L15_2 = L3_2
  L14_2 = L3_2.AddObject
  L16_2 = L13_2.container
  L14_2(L15_2, L16_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  L14_2 = L13_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Loop"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = L13_2.object
  L15_2 = L14_2
  L14_2 = L14_2.SetAttachement
  L16_2 = "hero"
  L17_2 = L12_2
  L14_2(L15_2, L16_2, L17_2)
  L5_2.object = L3_2
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "hero_name"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L6_1.get_hero_name
  L16_2 = L2_2.id
  L15_2 = L15_2(L16_2)
  L14_2.caption = L15_2
  L15_2 = A0_2
  L14_2 = A0_2.fill_skills
  L14_2(L15_2)
end

L16_1.setup_hero = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._hero_def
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
  L1_2 = A0_2._hero_def
  L2_2 = L1_2.tap_preview_anim
  if L2_2 == "" then
    L2_2 = "Cheer"
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = L1_2.tap_preview_anim
  ::lbl_9::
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = 1
  L2_2 = 2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L0_1.hero_event_packs
    L5_2 = L5_2.by_id_sorted
    L5_2 = L5_2[L4_2]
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

L16_1.setup_products = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if not A3_2 then
    return
  end
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "hot"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.donate
  L5_2 = L5_2.by_id
  L6_2 = A3_2.id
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
  L8_2 = nil
  L9_2 = nil
  L10_2 = ipairs
  L11_2 = A3_2.rewards
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.type
    L16_2 = L13_1.reward_type
    L16_2 = L16_2.item
    if L15_2 == L16_2 then
      L8_2 = L14_2.amount
    else
      L15_2 = L14_2.type
      L16_2 = L13_1.reward_type
      L16_2 = L16_2.he_attack
      if L15_2 == L16_2 then
        L9_2 = L14_2.amount
      end
    end
  end
  L10_2 = L9_1.fill_layout
  L11_2 = L7_2
  L12_2 = {}
  L13_2 = A0_2._hero_def
  L13_2 = L13_2.soul_stone_id
  L12_2.id = L13_2
  L12_2.amount = L8_2
  L10_2(L11_2, L12_2)
  L10_2 = L5_2.gems
  L11_2 = L5_2.bonus
  L10_2 = L10_2 + L11_2
  L11_2 = L3_1.instance
  L11_2 = L11_2.model
  L11_2 = L11_2.user
  L12_2 = L11_2
  L11_2 = L11_2.get_vip_bonus_gems
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = {}
  L14_2 = A2_2
  L13_2 = A2_2.findWidget
  L15_2 = "gems_all_tb"
  L13_2, L14_2, L15_2, L16_2, L17_2 = L13_2(L14_2, L15_2)
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L12_2[4] = L16_2
  L12_2[5] = L17_2
  L14_2 = A2_2
  L13_2 = A2_2.findWidget
  L15_2 = "gems_all_tb"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L5_1.int_to_string
  L15_2 = L11_2
  L14_2 = L14_2(L15_2)
  L15_2 = "#ffffff"
  L16_2 = TRSTR
  L16_2 = L16_2.icon_gems
  L14_2 = L14_2 .. L15_2 .. L16_2
  L13_2.caption = L14_2
  if L9_2 and 0 < L9_2 then
    L14_2 = A2_2
    L13_2 = A2_2.findWidget
    L15_2 = "attacks"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L5_1.int_to_string
    L15_2 = L9_2
    L14_2 = L14_2(L15_2)
    L15_2 = "#ffffff"
    L16_2 = TRSTR
    L16_2 = L16_2.icon_he_attack
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2.caption = L14_2
    L14_2 = A2_2
    L13_2 = A2_2.findWidget
    L15_2 = "attacks"
    L13_2 = L13_2(L14_2, L15_2)
    L12_2[2] = L13_2
  else
    L14_2 = A2_2
    L13_2 = A2_2.findWidget
    L15_2 = "attacks"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.caption = ""
  end
  L13_2 = L7_1.center_widgets_in_container_h
  L15_2 = A2_2
  L14_2 = A2_2.findWidget
  L16_2 = "frame"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L12_2
  L16_2 = nil
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = A2_2
  L13_2 = A2_2.findWidget
  L15_2 = "vip_points"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L1_1.format
  L15_2 = {}
  L16_2 = TRSTR
  L16_2 = L16_2["vip_shop.base_gems_format"]
  L17_2 = L5_2.vip_points
  if not L17_2 then
    L17_2 = L5_2.gems
  end
  L15_2.points = L17_2
  L15_2[1] = L16_2
  L14_2 = L14_2(L15_2)
  L13_2.caption = L14_2
  L14_2 = A2_2
  L13_2 = A2_2.findWidget
  L15_2 = "buy"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L10_1
  L15_2 = L14_2
  L14_2 = L14_2.get_localized_price
  L16_2 = L5_2
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.caption = L14_2
  L14_2 = L7_1.setup_button_click
  L15_2 = L13_2
  
  function L16_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L14_2(L15_2, L16_2)
  L14_2 = L7_1.setup_button_click
  L16_2 = A2_2
  L15_2 = A2_2.findWidget
  L17_2 = "pack_base"
  L15_2 = L15_2(L16_2, L17_2)
  
  function L16_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L14_2(L15_2, L16_2)
end

L16_1.update_product = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_action_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  L5_2 = L0_1.hero_event_packs
  L5_2 = L5_2.by_id_sorted
  L5_2 = L5_2[A1_2]
  if not L5_2 then
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.start_thread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    A0_2.lock_close = true
    L0_3 = L0_1.donate
    L0_3 = L0_3.by_id
    L1_3 = L5_2.id
    L0_3 = L0_3[L1_3]
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "sale_"
    L4_3 = A1_2
    L3_3 = L3_3 .. L4_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L11_1.purchas_item_select
    L3_3 = L0_3
    L4_3 = A0_2
    L5_3 = L1_3
    L6_3 = true
    L2_3(L3_3, L4_3, L5_3, L6_3)
    A0_2.lock_close = nil
  end
  
  L6_2(L7_2, L8_2)
end

L16_1.on_purchase_click = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L5_2 = A2_2
  L4_2 = A2_2.get_locker
  L6_2 = "he_attack"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "attacks"
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = A1_2
    end
    L6_2 = {}
    L7_2 = L5_2.absolutePosition
    L7_2 = L7_2.left
    L8_2 = L5_2.size
    L8_2 = L8_2.width
    L8_2 = L8_2 / 2
    L7_2 = L7_2 + L8_2
    L8_2 = L5_2.absolutePosition
    L8_2 = L8_2.top
    L9_2 = L5_2.size
    L9_2 = L9_2.height
    L9_2 = L9_2 / 2
    L8_2 = L8_2 + L9_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L7_2 = A0_2.scene
    L8_2 = L7_2
    L7_2 = L7_2.drop_resource
    L9_2 = {}
    L11_2 = A2_2
    L10_2 = A2_2.get_locker
    L12_2 = "he_attack"
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.locker = L10_2
    L9_2.count = A3_2
    L9_2.start_pos = L6_2
    L7_2(L8_2, L9_2)
  end
end

L16_1.drop_rewards = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.skill_popup
  if L1_2 then
    L1_2 = A0_2.skill_popup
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
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_data
  L1_2(L2_2)
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = A0_2._hero_def
  L2_2 = L2_2.soul_stone_id
  L1_2.reward_id = L2_2
  L2_2 = L13_1.reward_type
  L2_2 = L2_2.item
  L1_2.reward_type = L2_2
  L2_2 = A0_2.legend_quantum_popup
  if not L2_2 then
    L2_2 = L14_1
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
