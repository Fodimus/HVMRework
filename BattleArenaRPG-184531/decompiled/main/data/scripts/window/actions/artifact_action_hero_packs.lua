local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_packs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.icon"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.parent_visible = false
L10_1.name = "artifact_hero_pack_window"
L10_1.bonus_mechanic_name = "artifact_bonus"
L11_1 = L0_1.class
L12_1 = L1_1.hero_scene_class
L11_1 = L11_1(L12_1)

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.scene_layout = "ui/actions/artifact_action_hero_scene.layout"
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.hero_def
  L1_2 = L1_2.id
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "evo_progress"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "evo_progress_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_stones
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_required_soul_stones
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L3_2.progressRange = L6_2
    L3_2.progressPosition = L5_2
    L7_2 = L3_1.int_to_string
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L8_2 = "/"
    L9_2 = L3_1.int_to_string
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L7_2 = L7_2 .. L8_2 .. L9_2
    L4_2.caption = L7_2
  else
    L3_2.progressRange = 1
    L3_2.progressPosition = 1
    L7_2 = L3_1.int_to_string
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L4_2.caption = L7_2
  end
end

L11_1.fill_quanta_progress = L12_1
L10_1.hero_scene_class = L11_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/actions/artifact_action_hero_packs_window.layout"
  L2_2 = L5_1.action_settings
  L2_2 = L2_2.action_artifact_items_in_pack
  if 0 < L2_2 then
    A0_2.cell_layout = "ui/actions/artifact_hero_packs_cell.layout"
    A0_2.hero_cell_item_widget = "nx_item_51x46"
  else
    A0_2.cell_layout = "ui/actions/artifact_hero_packs_no_items_cell.layout"
  end
  L2_2 = {}
  A0_2.bulk_reward_icon_anims = L2_2
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.extra_data
  if L1_2 then
    L1_2 = "#ffe21d"
    L2_2 = TRSTR
    L2_2 = L2_2["actions.special_one_time_offer.title"]
    L1_2 = L1_2 .. L2_2
    if L1_2 then
      goto lbl_14
    end
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.get_caption
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  ::lbl_14::
  return L1_2
end

L10_1.get_caption = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_benefit
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_artifact_item
  L1_2(L2_2)
  L1_2 = A0_2.hero_scene
  L2_2 = L1_2
  L1_2 = L1_2.fill_quanta_progress
  L1_2(L2_2)
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "artifact_item"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.fill_layout
  L3_2 = L1_2
  L4_2 = 100001
  L2_2(L3_2, L4_2)
  L2_2 = require
  L3_2 = "utils.animation"
  L2_2 = L2_2(L3_2)
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_animation"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.width
  L7_2 = L5_2.height
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L6_2 * 0.5
  L10_2 = L7_2 * 0.5
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.Translate = L8_2
  L8_2 = L2_2.load_skeleton_animation
  L9_2 = {}
  L9_2.skelet = "/images/animations/item_back.nxa"
  L9_2.scale = 0.3
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L8_2.controller
  L9_2(L10_2, L11_2)
  L9_2 = L8_2.controller
  L10_2 = L9_2
  L9_2 = L9_2.StartAnimation
  L11_2 = "Loop"
  L12_2 = true
  L9_2(L10_2, L11_2, L12_2)
  L5_2.object = L3_2
  L10_2 = L3_2
  L9_2 = L3_2.AddObject
  L11_2 = L8_2.container
  L9_2(L10_2, L11_2)
end

L10_1.fill_artifact_item = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = 1.3
  return L1_2
end

L10_1.get_hero_scale = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.hero_scene
  L2_2 = L1_2
  L1_2 = L1_2.fill_quanta_progress
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_bonus_block
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L10_1.update_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.setup_bonus_block
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_bonus_block_data
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "progress_lbl"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = TRSTR
  L5_2 = L5_2["artifact_action_hero_packs.bonus_reward_desc"]
  L6_2 = L2_2.text_args
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.caption = L4_2
end

L10_1.setup_bonus_block = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2.baseclass
  L3_2 = L3_2.update_cell
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "pack_name"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_pack_name
    L6_2 = L3_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A2_2.bonus_item_positions
  if not L4_2 then
    L4_2 = {}
    A2_2.bonus_item_positions = L4_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "x_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "x"
  L7_2 = A0_2
  L6_2 = A0_2.get_pack_benefit
  L8_2 = A2_2.donate
  L9_2 = A0_2.extra_data
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L4_2 = ipairs
  L5_2 = A2_2.bonus_items
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "bonus_items"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "item"
    L12_2 = L7_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      L11_2 = A1_2
      L10_2 = A1_2.findWidget
      L12_2 = "bonus_items"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L10_2
      L10_2 = L10_2.createWidget
      L12_2 = "ItemWidget"
      L13_2 = "nx_item_29x27_text"
      L14_2 = A2_2.bonus_item_positions
      L14_2 = L14_2[L7_2]
      L15_2 = MyGUI
      L15_2 = L15_2.Align
      L15_2 = L15_2()
      L16_2 = "item"
      L17_2 = L7_2
      L16_2 = L16_2 .. L17_2
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      L9_2 = L10_2
      L9_2.needMouse = false
      L9_2.inheritsPick = true
    else
      L10_2 = A2_2.bonus_item_positions
      L11_2 = L9_2.coord
      L10_2[L7_2] = L11_2
    end
    L10_2 = L4_1.fill_layout
    L11_2 = L9_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
end

L10_1.update_cell = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = L10_1.baseclass
  L5_2 = L5_2.fill_element
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_action_model
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L5_2.bonus_items = L7_2
  L7_2 = ipairs
  L9_2 = L6_2
  L8_2 = L6_2.get_bonus_items_by_rank
  L10_2 = L5_1.action_settings
  L10_2 = L10_2.action_artifact_item_quality
  L11_2 = A4_2.id
  L10_2 = L10_2[L11_2]
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2, L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.is_item_usable
    L14_2 = {}
    L15_2 = L11_2.id
    L14_2.id = L15_2
    L15_2 = L11_2.amount
    L14_2.count = L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L5_2.bonus_items
    L15_2 = {}
    L16_2 = L11_2.id
    L15_2.id = L16_2
    L16_2 = L11_2.amount
    L15_2.amount = L16_2
    L15_2.notification = L12_2
    L15_2.always_show_amount = true
    L13_2(L14_2, L15_2)
  end
  return L5_2
end

L10_1.fill_element = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.get_bonus_block_data
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2.progress_len = 285
  return L1_2
end

L10_1.get_bonus_block_data = L12_1

function L12_1(A0_2, A1_2)
end

L10_1.align_panels = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/actions/artifact_hero_cell.layout"
  L9_2 = ""
  L10_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L6_2.position = A3_2
  L7_2 = L4_1.fill_layout
  L8_2 = L6_2
  L9_2 = A2_2.items
  L9_2 = L9_2[1]
  L10_2 = A4_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "already_got"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = A4_2
  L7_2 = A5_2 or L7_2
  if A5_2 then
    L7_2 = not A4_2
  end
  L9_2 = L6_2
  L8_2 = L6_2.findWidget
  L10_2 = "notification"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = L7_2
  if L7_2 then
    L8_2 = A0_2.bulk_reward_icon_anims
    L9_2 = L8_1.pulse_widget
    L11_2 = L6_2
    L10_2 = L6_2.findWidget
    L12_2 = "item_container"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = nil
    L12_2 = 1.1
    L13_2 = 2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L8_2[A2_2] = L9_2
  else
    L8_2 = A0_2.bulk_reward_icon_anims
    L8_2 = L8_2[A2_2]
    if L8_2 then
      L8_2 = A0_2.bulk_reward_icon_anims
      L8_2 = L8_2[A2_2]
      L9_2 = L8_2
      L8_2 = L8_2.Stop
      L8_2(L9_2)
      L8_2 = A0_2.bulk_reward_icon_anims
      L8_2[A2_2] = nil
    end
  end
  L6_2.needMouse = false
  L6_2.inheritsPick = true
  return L6_2
end

L10_1.fill_bonus_block_reward = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L10_1.baseclass
  L4_2 = L4_2.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = 1
  L5_2 = L5_1.action_settings
  L5_2 = L5_2.action_artifact_items_in_pack
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L6_1.drop_widget
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "item"
    L12_2 = L7_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A0_2
    L8_2(L9_2, L10_2)
  end
end

L10_1.drop_rewards = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.bulk_reward_enabled
  if not L1_2 then
    return
  end
  A0_2.bulk_reward_enabled = false
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_action_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.is_bulk_reward_available
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_next_reward_index
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1.action_get_bulk_reward
  L5_2 = {}
  L5_2.action_name = "artifact"
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = A0_2.bonus_mechanic_name
  L6_2.mechanics = L7_2
  L6_2.k1 = L3_2
  L7_2 = L2_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_vip_level
  L7_2 = L7_2(L8_2)
  L6_2.k3 = L7_2
  L7_2 = L9_1.stat_rewards
  L8_2 = L4_2.rewards
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.free
  L7_2(L8_2)
  L7_2 = A0_2.bulk_reward_widgets
  L7_2 = L7_2[L3_2]
  if L7_2 then
    L8_2 = A0_2.bulk_reward_icon_anims
    L8_2 = L8_2[L3_2]
    if L8_2 then
      L8_2 = A0_2.bulk_reward_icon_anims
      L8_2 = L8_2[L3_2]
      L9_2 = L8_2
      L8_2 = L8_2.Stop
      L8_2(L9_2)
      L8_2 = A0_2.bulk_reward_icon_anims
      L8_2[L3_2] = nil
    end
    L8_2 = L6_1.drop_widget
    L9_2 = L7_2
    L10_2 = A0_2
    L8_2(L9_2, L10_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.update_data
  L10_2 = true
  L8_2(L9_2, L10_2)
end

L10_1.on_get_bulk_reward_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.extra_data
  if L1_2 then
    L1_2 = 0
    L2_2 = ipairs
    L3_2 = A0_2.extra_data
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.donate_id
      if L7_2 then
        L7_2 = L6_2.benefit
        if L7_2 then
          L7_2 = L6_2.benefit
          if L1_2 < L7_2 then
            L1_2 = L6_2.benefit
          end
        end
      end
    end
    if 0 < L1_2 then
      return L1_2
    end
  end
  L1_2 = L5_1.action_settings
  L1_2 = L1_2.action_artifact_x_value
  return L1_2
end

L10_1.get_benefit = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A2_2 then
    L3_2 = type
    L4_2 = A2_2
    L3_2 = L3_2(L4_2)
    if L3_2 == "table" then
      L3_2 = ipairs
      L4_2 = A2_2
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.donate_id
        if L8_2 then
          L8_2 = L7_2.donate_id
          L9_2 = A1_2.id
          if L8_2 == L9_2 then
            L8_2 = L7_2.benefit
            if L8_2 then
              L8_2 = L7_2.benefit
              return L8_2
            end
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_benefit
  return L3_2(L4_2)
end

L10_1.get_pack_benefit = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L5_1.evolve_levels
  L3_2 = L3_2.by_id_sorted
  L4_2 = #L3_2
  L5_2 = A2_2.item
  L5_2 = L5_2.amount
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = 1
  L7_2 = #L3_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L3_2[L9_2]
    L10_2 = L10_2.summon_fragments
    if L5_2 < L10_2 then
      L4_2 = L9_2 - 1
      break
    end
  end
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["high_hero_packs.item.text"]
  L7_2.stars_count = L4_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  A1_2.caption = L6_2
end

L10_1.fill_pack_name = L12_1
return L10_1
