local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.season_battle.reward_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_info_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.animation"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.icon"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L12_1 = L12_1()

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.tab = A1_2
  L2_2 = A0_2.tab
  L2_2 = L2_2.window
  A0_2.window = L2_2
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "trophy"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.root = L2_2
  L2_2 = L6_1
  L3_2 = A0_2.root
  L4_2 = "none"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.sb_popup = L2_2
  L2_2 = L8_1.settings
  L2_2 = L2_2.start_quests_max_trophy_progress
  A0_2.progress_max = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_road
  L2_2(L3_2)
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "trophy_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/actions/bg_fortune_ng.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
end

L12_1.fill_road = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.start_quests_road
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "title"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_progress_for_next_reward
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if 0 < L5_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["start_quests.points_left"]
    L7_2.count = L5_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L4_2.caption = L6_2
  else
    L6_2 = TRSTR
    L6_2 = L6_2["bastion.trophy_road_header_final"]
    L4_2.caption = L6_2
  end
  L7_2 = L2_2
  L6_2 = L2_2.get_trophy_rewards
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    return
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "trophy_rewards"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = {}
  A0_2.rewards = L8_2
  L8_2 = pairs
  L9_2 = L6_2.by_id_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = {}
    L14_2 = L12_2.id
    L13_2.item_id = L14_2
    L14_2 = L2_1.extra_reward_type
    L14_2 = L14_2._tostring
    L15_2 = L12_2.reward_type
    L14_2 = L14_2[L15_2]
    L13_2.string_type = L14_2
    L14_2 = L12_2.reward_type
    L13_2.type = L14_2
    L14_2 = L12_2.reward_id
    L13_2.id = L14_2
    L14_2 = L12_2.reward_amount
    L13_2.amount = L14_2
    L14_2 = L12_2.reward_tag
    L13_2.tag = L14_2
    L14_2 = L12_2.is_donate
    L13_2.is_donate = L14_2
    L14_2 = L12_2.progress_target
    L13_2.progress = L14_2
    L14_2 = L12_2.reward_variants
    L13_2.variants = L14_2
    L14_2 = L13_2.string_type
    if L14_2 == "none" then
      L14_2 = L12_2.reward_tag
      if L14_2 then
        L14_2 = L12_2.reward_tag
        if L14_2 ~= "" then
          L14_2 = L12_2.reward_tag
          L13_2.chest_type = L14_2
        end
      end
    end
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A0_2.rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "trophy_progress"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.width
  L9_2 = 30
  L10_2 = A0_2.rewards
  L10_2 = #L10_2
  L10_2 = L10_2 * L9_2
  L10_2 = L8_2 - L10_2
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = A0_2.rewards
  L12_2 = #L12_2
  L12_2 = L10_2 / L12_2
  L11_2 = L11_2(L12_2)
  L12_2 = 0
  L13_2 = nil
  L14_2 = ipairs
  L15_2 = A0_2.rewards
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L12_2 + L11_2
    L20_2 = MyGUI
    L20_2 = L20_2.LayoutManager
    L20_2 = L20_2.getInstancePtr
    L20_2 = L20_2()
    L21_2 = L20_2
    L20_2 = L20_2.loadLayout
    L22_2 = "ui/treasure/reward_empty.layout"
    L23_2 = ""
    L24_2 = L7_2
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L20_2 = L20_2[1]
    L21_2 = L2_1.extra_reward_type
    L22_2 = L18_2.string_type
    L21_2 = L21_2[L22_2]
    L22_2 = L2_1.extra_reward_type
    L22_2 = L22_2.pair_chest
    L21_2 = L21_2 == L22_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntPoint
    L23_2 = L19_2
    if L21_2 then
      L24_2 = -2
      if L24_2 then
        goto lbl_136
      end
    end
    L24_2 = 0
    ::lbl_136::
    L22_2 = L22_2(L23_2, L24_2)
    L20_2.position = L22_2
    L23_2 = A0_2
    L22_2 = A0_2.fill_trophy_reward
    L24_2 = L20_2
    L25_2 = L18_2
    L22_2(L23_2, L24_2, L25_2)
    L22_2 = L9_2 / 2
    L22_2 = L19_2 + L22_2
    L18_2.x_coord = L22_2
    L12_2 = L19_2 + L9_2
    L22_2 = L18_2.string_type
    if L22_2 == "skin" then
      L13_2 = L18_2
    end
  end
  if L13_2 then
    L14_2 = L8_1.skins
    L14_2 = L14_2.by_id
    L15_2 = L13_2.id
    L14_2 = L14_2[L15_2]
    L16_2 = A0_2
    L15_2 = A0_2.show_hero
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  if A1_2 then
    L15_2 = L2_2
    L14_2 = L2_2.get_current_progress
    L16_2 = L3_2
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = A0_2
    L15_2 = A0_2.fill_progress
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
end

L12_1.update_trophy_road = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.start_quests_road
  L5_2 = {}
  L5_2.is_small = true
  L7_2 = L4_2
  L6_2 = L4_2.is_trophy_reward_taken
  L8_2 = A2_2.item_id
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L5_2.disabled = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.is_trophy_reward_available
  L8_2 = A2_2.item_id
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L7_2.name = "/images/animations/legend_item_back.nxa"
  L7_2.scale = 0.34
  L7_2.need_pulse = L6_2
  L8_2 = L4_1.fill_event_reward
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = L5_2
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 then
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "reward_animation"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.object = nil
    L12_2 = A0_2
    L11_2 = A0_2.add_anim
    L13_2 = L7_2
    L14_2 = L8_2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = L10_1.setup_button_click
    L12_2 = A1_2
    
    function L13_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.trophy_reward_click
      L3_3 = L9_2
      L4_3 = A2_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L11_2(L12_2, L13_2)
  end
end

L12_1.fill_trophy_reward = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "anim_scene_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.type
  L5_2 = L2_1.skin_types
  L5_2 = L5_2.epic
  if L4_2 == L5_2 then
    L4_2 = "purple_glow.nxa"
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = "green_glow.nxa"
  ::lbl_18::
  L5_2 = A1_2.skelet
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "tap_hero"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.eventMouseButtonClick
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = L3_1.get_skelet_fly_tr
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2.height
  L9_2 = L8_2 * L9_2
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = L2_2.width
  L11_2 = L11_2 * 0.5
  L12_2 = L2_2.height
  L12_2 = L12_2 + L9_2
  L10_2 = L10_2(L11_2, L12_2)
  L7_2.Translate = L10_2
  L10_2 = L7_2.ScaleX
  L10_2 = -L10_2
  L7_2.ScaleX = L10_2
  L10_2 = L9_1.load_skeleton_animation
  L11_2 = {}
  L11_2.skelet = L5_2
  L11_2.shared = true
  L12_2 = L8_1
  L13_2 = L12_2
  L12_2 = L12_2.get_animations_info
  L14_2 = L5_2
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.scale
  L12_2 = L12_2 * 0.54
  L11_2.scale = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.animation
  if L11_2 then
    L11_2 = A0_2.tab
    L11_2 = L11_2.window
    L11_2 = L11_2.thread
    L12_2 = L11_2
    L11_2 = L11_2.RemoveThread
    L13_2 = A0_2.animation
    L13_2 = L13_2.hero
    L13_2 = L13_2.controller
    L11_2(L12_2, L13_2)
    L11_2 = A0_2.tab
    L11_2 = L11_2.window
    L11_2 = L11_2.thread
    L12_2 = L11_2
    L11_2 = L11_2.RemoveThread
    L13_2 = A0_2.animation
    L13_2 = L13_2.anim
    L13_2 = L13_2.controller
    L11_2(L12_2, L13_2)
  end
  L11_2 = A0_2.tab
  L11_2 = L11_2.window
  L11_2 = L11_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Container
  L11_2 = L11_2()
  L13_2 = L11_2
  L12_2 = L11_2.GetTransformModificator
  L12_2 = L12_2(L13_2)
  L13_2 = Sandbox
  L13_2 = L13_2.Vector2f
  L14_2 = L3_2.width
  L14_2 = L14_2 * 0.5
  L15_2 = L3_2.height
  L15_2 = L15_2 * 0.5
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.Translate = L13_2
  L13_2 = L9_1.load_skeleton_animation
  L14_2 = {}
  L14_2.scale = 0.11
  L15_2 = "/images/animations/"
  L16_2 = L4_2
  L15_2 = L15_2 .. L16_2
  L14_2.skelet = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.tab
  L14_2 = L14_2.window
  L14_2 = L14_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  L14_2 = L10_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Idle"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = L13_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Start"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = {}
  L14_2.hero = L10_2
  L14_2.anim = L13_2
  A0_2.animation = L14_2
  L3_2.object = L11_2
  L15_2 = L11_2
  L14_2 = L11_2.AddObject
  L16_2 = L13_2.container
  L14_2(L15_2, L16_2)
  L2_2.object = L6_2
  L15_2 = L6_2
  L14_2 = L6_2.AddObject
  L16_2 = L10_2.container
  L14_2(L15_2, L16_2)
end

L12_1.show_hero = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = A0_2.animation
    L2_2 = L2_2.hero
    L3_2 = L8_1.units
    L3_2 = L3_2.by_id
    L4_2 = A1_2.hero_id
    L3_2 = L3_2[L4_2]
    if L2_2 and L3_2 then
      L4_2 = L3_2.tap_preview_anim
      if L4_2 == "" then
        L4_2 = "Cheer"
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

L12_1.on_hero_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A2_2 then
    L3_2 = A2_2.Thread
    L4_2 = L3_2
    L3_2 = L3_2.Clear
    L3_2(L4_2)
    L3_2 = A1_2.need_pulse
    if L3_2 then
      L3_2 = L11_1.pulse_widget
      L4_2 = A2_2
      L5_2 = nil
      L6_2 = 1.1
      L7_2 = 2
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end
end

L12_1.add_anim = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.start_quests_road
  L7_2 = L5_2
  L6_2 = L5_2.is_trophy_reward_available
  L8_2 = A2_2.item_id
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = L5_1.start_quest_take_trophy_reward
    L7_2 = {}
    L8_2 = A2_2.item_id
    L7_2.reward_id = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = L3_2
    L7_2 = L3_2.execute_drop
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L5_2
      L8_2 = L5_2.get_trophy_reward
      L10_2 = A2_2.item_id
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = {}
      L9_2.mechanics = "first_quests_road"
      L10_2 = L8_2.id
      L9_2.k1 = L10_2
      L10_2 = L8_2.reward_type
      L11_2 = L2_1.extra_reward_type
      L11_2 = L11_2.none
      if L10_2 == L11_2 then
        L10_2 = L8_2.reward_tag
        if L10_2 ~= "" then
          L10_2 = L3_2.model
          L10_2 = L10_2.user
          L10_2 = L10_2.pvp_arena
          L11_2 = L10_2
          L10_2 = L10_2.get_current_league_level
          L13_2 = L3_2
          L12_2 = L3_2.server_time
          L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2)
          L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
          L9_2.k2 = L11_2
          L13_2 = A0_2
          L12_2 = A0_2.show_chest_open
          L14_2 = A1_2
          L15_2 = L7_2
          L16_2 = L6_2
          L12_2(L13_2, L14_2, L15_2, L16_2)
      end
      else
        L10_2 = L10_1.drop_rewards_widget
        L11_2 = A1_2
        L12_2 = L7_2
        L10_2(L11_2, L12_2)
      end
      L10_2 = L3_1.stat_rewards
      L11_2 = L6_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L11_2 = A0_2
      L10_2 = A0_2.update_trophy_road
      L10_2(L11_2)
    end
  else
    L6_2 = A2_2.progress
    L8_2 = L5_2
    L7_2 = L5_2.get_current_progress
    L9_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L6_2 - L7_2
    L7_2 = nil
    if 0 < L6_2 then
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["start_quests.trophy_road_hint"]
      L9_2.count = L6_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L7_2 = L8_2
    end
    L8_2 = L7_1.get_reward_info
    L9_2 = A2_2
    L8_2 = L8_2(L9_2)
    if L7_2 then
      L9_2 = "#0fe7ff"
      L10_2 = L7_2
      L9_2 = L9_2 .. L10_2
      L8_2.status = L9_2
    end
    L9_2 = A0_2.sb_popup
    L10_2 = L9_2
    L9_2 = L9_2.update_info
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = A0_2.sb_popup
    L9_2 = L9_2.root
    L10_2 = L9_2
    L9_2 = L9_2.show_on_widget
    L11_2 = A1_2
    L9_2(L10_2, L11_2)
  end
end

L12_1.trophy_reward_click = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L12_1.show_chest_open = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "trophy_progress"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.width
  L4_2 = A0_2.progress_max
  L5_2 = L3_2 / L4_2
  L2_2.progressRange = L4_2
  if A1_2 == 0 then
    L2_2.progressPosition = 0
  elseif A1_2 >= L4_2 then
    L2_2.progressPosition = L4_2
  else
    L6_2 = nil
    L7_2 = ipairs
    L8_2 = A0_2.rewards
    if not L8_2 then
      L8_2 = {}
    end
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.progress
      if A1_2 <= L12_2 then
        if L6_2 then
          L12_2 = L6_2.x_coord
          if L12_2 then
            goto lbl_34
          end
        end
        L12_2 = 0
        ::lbl_34::
        if L6_2 then
          L13_2 = L6_2.progress
          if L13_2 then
            goto lbl_40
          end
        end
        L13_2 = 0
        ::lbl_40::
        L14_2 = L11_2.progress
        L14_2 = L14_2 - L13_2
        L15_2 = L11_2.x_coord
        L15_2 = L15_2 - L12_2
        L15_2 = L15_2 / L5_2
        L16_2 = L15_2 / L14_2
        L17_2 = A1_2 - L13_2
        L17_2 = L16_2 * L17_2
        L18_2 = L12_2 / L5_2
        L18_2 = L18_2 + L17_2
        L2_2.progressPosition = L18_2
        break
      else
        L6_2 = L11_2
      end
    end
  end
end

L12_1.fill_progress = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy_progress"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.width
    L3_2 = A0_2.progress_max
    L3_2 = L2_2 / L3_2
    L4_2 = L1_2.progressPosition
    L4_2 = L3_2 * L4_2
    return L4_2
  end
  L2_2 = 0
  return L2_2
end

L12_1.get_progress_position = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.sb_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L12_1.on_close = L13_1
return L12_1
