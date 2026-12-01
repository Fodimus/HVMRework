local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L8_1 = L1_1.class
L9_1 = L2_1
L8_1 = L8_1(L9_1)
L8_1.name = "first_donate_bonus"
L8_1.parent_visible = true

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/first_donate_bonus.layout"
  L2_2 = A0_2
  L1_2 = A0_2.set_hero
  L1_2(L2_2)
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.first_donate_bonus
  L3_2 = L1_2
  L2_2 = L1_2.get_reward_data
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.stone_id
  L4_2 = L2_2.stone_amount
  A0_2.stone_count = L4_2
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_with_stone
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.hero_def = L4_2
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.heroes
  L6_2 = L4_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.dump
  L5_2 = L5_2(L6_2)
  A0_2.hero = L5_2
end

L8_1.set_hero = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.get_hero_name
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_arena"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["first_donate_bonus.hero_arena_info"]
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.get_level
  L3_2.arena = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_stars
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_stone_progress
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_bonuses
  L1_2(L2_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0.5
  L3_2 = L7_1.create_delayed_container
  L4_2 = {}
  L5_2 = {}
  L6_2 = 84
  L7_2 = 190
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L4_2.scale = 1.5
  L3_2 = L3_2(L4_2)
  L3_2.Scale = L2_2
  L5_2 = L3_2
  L4_2 = L3_2.AddObject
  L6_2 = L1_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Sprite
  L8_2 = L8_2()
  L7_2.Image = A1_2
  L9_2 = {}
  L10_2 = -110
  L11_2 = -10
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Pos = L9_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  A0_2.object = L3_2
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.first_donate_bonus
  L3_2 = L1_2
  L2_2 = L1_2.get_reward_data
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.bonus_time
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L3_2 / 86400
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "stone_bonus"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "bonus_lb"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L7_2 = L7_2["first_donate_bonus.perk.bonus"]
  L8_2 = "#ffb11b +100%"
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "time_lb"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["first_donate_bonus.perk.time"]
  L10_2 = "#ffb11b"
  L11_2 = L4_2
  L10_2 = L10_2 .. L11_2
  L8_2.days = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/actions/bonus_quant_icon.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L9_1
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "exp_bonus"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "bonus_lb"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2["first_donate_bonus.perk.bonus"]
  L10_2 = "#c658ff +100%"
  L9_2 = L9_2 .. L10_2
  L8_2.caption = L9_2
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "time_lb"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L1_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["first_donate_bonus.perk.time"]
  L12_2 = "#c658ff"
  L13_2 = L4_2
  L12_2 = L12_2 .. L13_2
  L10_2.days = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/actions/bonus_exp_icon.nxi"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L9_1
  L11_2 = L7_2
  L10_2 = L7_2.findWidget
  L12_2 = "icon"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

L8_1.setup_bonuses = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "evo_progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "evo_progress_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_stones
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.stone_count
  L4_2 = L3_2 + L4_2
  L5_2 = nil
  L6_2 = L0_1.evolve_levels
  L6_2 = L6_2.by_id_sorted
  L7_2 = 0
  L8_2 = 1
  L9_2 = #L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L6_2[L11_2]
    L12_2 = L12_2.summon_fragments
    if L4_2 >= L12_2 then
      L7_2 = L11_2
    end
  end
  L8_2 = L0_1.evolve_levels
  L8_2 = L8_2.by_id
  L9_2 = L7_2 + 1
  L8_2 = L8_2[L9_2]
  if L8_2 then
    L5_2 = L8_2.summon_fragments
  else
    L5_2 = L4_2
  end
  L1_2.progressRange = L5_2
  L1_2.progressPosition = L4_2
  L9_2 = L5_1.int_to_string
  L10_2 = L3_2
  L9_2 = L9_2(L10_2)
  L10_2 = "#29FF4D+"
  L11_2 = A0_2.stone_count
  L9_2 = L9_2 .. L10_2 .. L11_2
  L2_2.caption = L9_2
end

L8_1.setup_stone_progress = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = 0
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_stones
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.evolve_levels
  L3_2 = L3_2.by_id_sorted
  L4_2 = A0_2.stone_count
  L4_2 = L2_2 + L4_2
  L5_2 = 1
  L6_2 = #L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    L9_2 = L9_2.summon_fragments
    if L4_2 >= L9_2 then
      L1_2 = L1_2 + 1
    end
  end
  L5_2 = 1
  L6_2 = 5
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "star_"
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2 <= L1_2
    L9_2.enabled = L10_2
    L9_2.visible = true
  end
  L5_2 = A0_2.hero
  L5_2 = L5_2.stars
  if L1_2 > L5_2 then
    L5_2 = 1.2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "star_"
    L9_2 = L1_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = L6_2.Transform
      L7_2.Scale = L5_2
      L8_2 = L6_2.size
      L8_2 = L8_2.height
      L9_2 = L5_2 - 1
      L8_2 = L8_2 * L9_2
      L9_2 = MyGUI
      L9_2 = L9_2.IntPoint
      L10_2 = L6_2.position
      L10_2 = L10_2.left
      L11_2 = L6_2.position
      L11_2 = L11_2.top
      L12_2 = L8_2 / 2
      L11_2 = L11_2 - L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L6_2.position = L9_2
    end
  end
end

L8_1.setup_stars = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = 0.2
  L2_2 = A0_2.hero_def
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
end

L8_1.setup_hero = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L8_1.on_close = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L8_1.on_close_MouseButtonClick = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.vip.vip_shop_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L8_1.on_go_to_shop_MouseButtonClick = L10_1
return L8_1
