local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.effects_stack"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "isometric_battle.hero"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "isometric_battle.goblin"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "isometric_battle.pet_unit"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "isometric_battle.decor"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "isometric_battle.target_selector"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "isometric_battle.loot"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.random"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L3_1
L15_1 = L15_1(L16_1)
L16_1 = Sandbox
L16_1 = L16_1.Vector2f

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = {}
  L5_2.width = 1024
  L5_2.height = 768
  A1_2.delegate = A0_2
  A0_2.model = A1_2
  A0_2.reskin = A2_2
  A0_2.point_id = A4_2
  A0_2._target_speed = 1
  A0_2.destroyed = false
  A0_2.player_controller = A3_2
  L6_2 = L14_1
  L7_2 = A0_2.model
  L7_2 = L7_2.random_seed
  L7_2 = L7_2 * 123456
  L6_2 = L6_2(L7_2)
  A0_2.rand = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.setup_scene
  L6_2(L7_2)
  A0_2.size = L5_2
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  A0_2.ui_layer = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  A0_2.drop_ui_layer = L6_2
  L6_2 = A0_2.ui_layer
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2.drop_ui_layer
  L6_2(L7_2, L8_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  A0_2.ui_scene = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  A0_2.root_ui = L6_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.ui_layer
  L9_2 = L8_2
  L8_2 = L8_2.SetTransformModificator
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = Sandbox
  L8_2 = L8_2.Container
  L8_2 = L8_2()
  A0_2.scene = L8_2
  L8_2 = A0_2.container
  L9_2 = L8_2
  L8_2 = L8_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.root_ui
  L10_2 = L9_2
  L9_2 = L9_2.SetTransformModificator
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  L9_2 = 0.45
  L7_2.Scale = L9_2
  A0_2.root_tr = L7_2
  L10_2 = 1 / L9_2
  A0_2.ui_scale = L10_2
  L10_2 = {}
  A0_2.units = L10_2
  L10_2 = {}
  A0_2.dead_team = L10_2
  L10_2 = {}
  A0_2.animation_entitys = L10_2
  L10_2 = {}
  A0_2.projectiles = L10_2
  A0_2.tick_time = 0
  L10_2 = A0_2.thread
  if not L10_2 then
    L10_2 = Sandbox
    L10_2 = L10_2.ThreadsMgr
    L10_2 = L10_2()
    A0_2.thread = L10_2
  end
  L10_2 = A0_2.scene
  L11_2 = L10_2
  L10_2 = L10_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L11_2 = {}
  L12_2 = 0
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.Translate = L11_2
  L11_2 = L0_1.create_update_thread
  L12_2 = A0_2.update_impl
  L13_2 = A0_2
  L11_2 = L11_2(L12_2, L13_2)
  A0_2.main_thread = L11_2
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = A0_2.main_thread
  L11_2(L12_2, L13_2)
  L11_2 = L1_1
  L12_2 = A0_2.scene
  L11_2 = L11_2(L12_2)
  A0_2.effects = L11_2
  L11_2 = A0_2.effects
  L12_2 = A0_2.inverted
  L11_2.inverted = L12_2
  A0_2.complete = false
  L11_2 = L4_1.Popups
  L12_2 = A0_2.effects
  L12_2 = L12_2.thread
  L13_2 = Sandbox
  L13_2 = L13_2.Container
  L13_2 = L13_2()
  L14_2 = A0_2.inverted
  L15_2 = A0_2.ui_scale
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  A0_2.popups = L11_2
  L11_2 = A0_2.popups
  L11_2 = L11_2.container
  L12_2 = A0_2.model
  L12_2 = L12_2.stage_rect
  L12_2 = L12_2.maxY
  L11_2.Order = L12_2
  L11_2 = A0_2.ui_scene
  L12_2 = L11_2
  L11_2 = L11_2.AddObject
  L13_2 = A0_2.popups
  L13_2 = L13_2.container
  L11_2(L12_2, L13_2)
  A0_2.gold = 0
  A0_2.exp = 0
  A0_2.autoplay = false
  L12_2 = A0_2
  L11_2 = A0_2.create_background
  L11_2(L12_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Container
  L11_2 = L11_2()
  A0_2.map_effects_container = L11_2
  L11_2 = A0_2.map_effects_container
  L12_2 = A0_2.model
  L12_2 = L12_2.stage_rect
  L12_2 = L12_2.minY
  L12_2 = L12_2 + 100
  L11_2.Order = L12_2
  L11_2 = A0_2.scene
  L12_2 = L11_2
  L11_2 = L11_2.AddObject
  L13_2 = A0_2.map_effects_container
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.AddObject
  L13_2 = A0_2.container
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.container
  L12_2 = L11_2
  L11_2 = L11_2.AddObject
  L13_2 = A0_2.scene
  L11_2(L12_2, L13_2)
  L12_2 = L6_2
  L11_2 = L6_2.AddObject
  L13_2 = A0_2.ui_scene
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.ui_layer
  L12_2 = L11_2
  L11_2 = L11_2.AddObject
  L13_2 = L6_2
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.screen_scene
  L12_2 = L11_2
  L11_2 = L11_2.AddObject
  L13_2 = A0_2.ui_layer
  L11_2(L12_2, L13_2)
  L11_2 = L2_1
  L12_2 = L11_2
  L11_2 = L11_2.get_platform
  L11_2 = L11_2(L12_2)
  A0_2._os_platform = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.init_decor
  L11_2(L12_2)
  A0_2.crystals_collected = 0
  A0_2.ore_collected = 0
  L12_2 = A0_2
  L11_2 = A0_2.init_event_data
  L11_2(L12_2)
end

L15_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L11_1
  L2_2 = A0_2
  L3_2 = A0_2.scene
  L4_2 = A0_2.reskin
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._decor = L1_2
end

L15_1.init_decor = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.depths_chaos_map
  L4_2 = A0_2.point_id
  L4_2 = L3_2[L4_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_collected_chests
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = L1_2.model
  L7_2 = L7_2.depths_chaos
  L8_2 = #L5_2
  A0_2.chest_collected = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.get_battle_mult
  L8_2 = L8_2(L9_2)
  L10_2 = L7_2
  L9_2 = L7_2.get_coins_modifier
  L11_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2 * L8_2
  A0_2.coins_mult = L9_2
  L10_2 = L7_2
  L9_2 = L7_2.get_exp_modifier
  L11_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2)
  A0_2.exp_mod = L9_2
  L10_2 = L7_2
  L9_2 = L7_2.get_scores_modifier
  L11_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2 * L8_2
  A0_2.scores_mod = L9_2
end

L15_1.init_event_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.screen_scene
  if not L1_2 then
    L1_2 = Sandbox
    L1_2 = L1_2.Container
    L1_2 = L1_2()
    A0_2.root = L1_2
    L1_2 = Sandbox
    L1_2 = L1_2.ContainerBlend
    L1_2 = L1_2()
    A0_2.container = L1_2
    L1_2 = Sandbox
    L1_2 = L1_2.Container
    L1_2 = L1_2()
    A0_2.screen_scene = L1_2
    L1_2 = A0_2.screen_scene
    L2_2 = L1_2
    L1_2 = L1_2.AddObject
    L3_2 = A0_2.root
    L1_2(L2_2, L3_2)
  end
end

L15_1.setup_scene = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.model
  L2_2 = L2_2.main_hero
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.main_hero
    L2_2 = L2_2.set_move
    if L2_2 then
      L2_2 = A1_2.x
      L3_2 = A1_2.x
      L2_2 = L2_2 * L3_2
      L3_2 = A1_2.y
      L4_2 = A1_2.y
      L3_2 = L3_2 * L4_2
      L2_2 = L2_2 + L3_2
      L3_2 = A1_2.x
      L4_2 = A1_2.y
      if 1 <= L2_2 then
        L5_2 = L2_2 ^ 0.5
        L3_2 = L3_2 / L5_2
        L5_2 = L2_2 ^ 0.5
        L4_2 = L4_2 / L5_2
      end
      L5_2 = {}
      L6_2 = A0_2.model
      L6_2 = L6_2.main_hero
      L6_2 = L6_2.position
      L6_2 = L6_2[1]
      L7_2 = L3_2 * 100
      L6_2 = L6_2 - L7_2
      L5_2[1] = L6_2
      L6_2 = A0_2.model
      L6_2 = L6_2.main_hero
      L6_2 = L6_2.position
      L6_2 = L6_2[2]
      L7_2 = L4_2 * 100
      L6_2 = L6_2 - L7_2
      L5_2[2] = L6_2
      L6_2 = A0_2.model
      L6_2 = L6_2.main_hero
      L7_2 = L6_2
      L6_2 = L6_2.set_move
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      if L2_2 == 0 then
        L6_2 = A0_2.model
        L6_2 = L6_2.main_hero
        L7_2 = L6_2
        L6_2 = L6_2.set_move
        L8_2 = nil
        L6_2(L7_2, L8_2)
      end
    end
  end
end

L15_1.move_main_hero = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.Scale
  L4_2 = A0_2.model
  L4_2 = L4_2.main_hero
  L5_2 = L4_2.destination
  if not L5_2 then
    L5_2 = {}
    L4_2.destination = L5_2
    L5_2 = L4_2.destination
    L6_2 = {}
    L7_2 = 0
    L8_2 = 0
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.position = L6_2
  end
  L5_2 = L4_2.destination_priority
  if L5_2 then
    L5_2 = L4_2.destination
    L5_2 = L5_2.position
    L6_2 = L4_2.destination_priority
    L6_2 = L6_2[1]
    L5_2[1] = L6_2
    L5_2 = L4_2.destination
    L5_2 = L5_2.position
    L6_2 = L4_2.destination_priority
    L6_2 = L6_2[2]
    L5_2[2] = L6_2
    L4_2.destination_priority = nil
    return
  end
  L5_2 = L4_2.destination
  L5_2 = L5_2.position
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = A1_2.x
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L8_2 = L8_2 / 2
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 / L3_2
  L6_2 = L6_2 + L7_2
  L5_2[1] = L6_2
  L5_2 = L4_2.destination
  L5_2 = L5_2.position
  L6_2 = L4_2.position
  L6_2 = L6_2[2]
  L7_2 = A1_2.y
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 / L3_2
  L6_2 = L6_2 + L7_2
  L5_2[2] = L6_2
end

L15_1.set_main_hero_destination_point = L17_1

function L17_1(A0_2, A1_2)
  A0_2.main_unit = A1_2
end

L15_1.set_main_unit = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.background
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_background_scale
    L1_2(L2_2)
  end
end

L15_1.on_screen_resize = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.background
  if not L1_2 then
    L1_2 = os
    L1_2 = L1_2.timems
    L1_2 = L1_2()
    L2_2 = battle
    L2_2 = L2_2.Background
    if not L2_2 then
      L2_2 = Sandbox
      L2_2 = L2_2.Background
    end
    L2_2 = L2_2()
    L2_2.Fullscreen = false
    A0_2.background = L2_2
    L3_2 = Sandbox
    L3_2 = L3_2.ContainerShader
    L3_2 = L3_2()
    A0_2.background_container = L3_2
    L3_2 = A0_2.background_container
    L4_2 = shaders
    L4_2 = L4_2.fade
    L5_2 = L4_2
    L4_2 = L4_2.Clone
    L4_2 = L4_2(L5_2)
    L3_2.Shader = L4_2
    L3_2 = A0_2.background_container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.load_background
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.create_default_background
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.setup_background_scale
    L3_2(L4_2)
    L3_2 = A0_2.background_container
    L3_2 = L3_2.Shader
    L4_2 = L3_2
    L3_2 = L3_2.GetFloatUniform
    L5_2 = "fade"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.background_container
    L4_2 = L4_2.Shader
    L5_2 = L4_2
    L4_2 = L4_2.GetFloatUniform
    L6_2 = "highligt"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.Value = 0
    L4_2 = A0_2.background_container
    L4_2 = L4_2.Shader
    L5_2 = L4_2
    L4_2 = L4_2.GetColorUniform
    L6_2 = "fadeColor"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = Sandbox
    L5_2 = L5_2.Color
    L6_2 = 0
    L7_2 = 0
    L8_2 = 0
    L9_2 = 0
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L4_2.Value = L5_2
    L4_2 = L10_1.updater
    L5_2 = L3_2
    L6_2 = "Value"
    L7_2 = 2
    L8_2 = 0
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    A0_2.bg_fader = L4_2
    L4_2 = A0_2.background_container
    L4_2.Enabled = false
    L4_2 = A0_2.screen_scene
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = A0_2.background_container
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.background_container
    L4_2.Order = -1000000
    L4_2 = A0_2.bg_fader
    L4_2.fade_use_count = 0
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "bg load time:"
    L6_2 = os
    L6_2 = L6_2.timems
    L6_2 = L6_2()
    L6_2 = L6_2 - L1_2
    L4_2(L5_2, L6_2)
  end
end

L15_1.create_background = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = battle
  L1_2 = L1_2.Background
  if not L1_2 then
    return
  end
  L1_2 = A0_2.background
  L2_2 = L1_2
  L1_2 = L1_2.IsReady
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_default_background
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.Width
  L3_2 = L1_2.Height
  L4_2 = A0_2.background
  L4_2 = L4_2.Height
  L5_2 = A0_2.background
  L5_2 = L5_2.Width
  L7_2 = L1_2
  L6_2 = L1_2.SetSize
  L8_2 = L5_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Sprite
  L8_2 = L8_2()
  L7_2.Image = L1_2
  L9_2 = {}
  L10_2 = -L4_2
  L10_2 = L10_2 / 2
  L11_2 = -L5_2
  L11_2 = L11_2 / 2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Pos = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  A0_2._default_bg = L6_2
  L6_2 = A0_2.background_container
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._default_bg
  L6_2(L7_2, L8_2)
end

L15_1.create_default_background = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = "gamedata/art/backgrounds/gradient_back"
  return L1_2(L2_2)
end

L15_1.get_background_file = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.destroyed
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  if A1_2 == 0 then
    L3_2 = A0_2
    L2_2 = A0_2.path_thread_speed
    L2_2(L3_2)
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.destroyed
  return L2_2
end

L15_1.update_impl = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2.complete = false
  L2_2 = A0_2
  L1_2 = A0_2.map_render
  L1_2(L2_2)
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.start
  L1_2(L2_2)
  A0_2.active = true
  L2_2 = A0_2
  L1_2 = A0_2.preload_resources
  L4_2 = A0_2
  L3_2 = A0_2.get_preload_resources_config
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.play_start_portal_anim
  L1_2(L2_2)
end

L15_1.start = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._decor
  L2_2 = L1_2
  L1_2 = L1_2.load
  L1_2(L2_2)
end

L15_1.map_render = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = false
  L2_2 = {}
  L2_2.preload_delayed = true
  L3_2 = A0_2.ui
  L2_2.delegate = L3_2
  return L1_2, L2_2
end

L15_1.get_preload_resources_config = L17_1

function L17_1(A0_2, A1_2, A2_2)
end

L15_1.preload_resources = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.active
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.process_tick
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.process_units
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_effects
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_animation_entitys
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_speedup
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_camera_offset
  L2_2(L3_2)
  L2_2 = A0_2._target_selector
  if L2_2 then
    L2_2 = A0_2._target_selector
    L2_2 = L2_2.destroyed
    if not L2_2 then
      L2_2 = A0_2._target_selector
      L3_2 = L2_2
      L2_2 = L2_2.find_target
      L2_2 = L2_2(L3_2)
      A0_2._target_units = L2_2
  end
  else
    A0_2._target_units = nil
  end
  L2_2 = A0_2._target_selector
  if L2_2 then
    L2_2 = A0_2._target_selector
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      A0_2._target_selector = nil
    end
  end
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.is_playing
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.complete
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.process_autoplay
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2.arena_battle_timer
  if L2_2 then
    L2_2 = A0_2.arena_battle_timer
    L2_2 = L2_2 - A1_2
    A0_2.arena_battle_timer = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_arena_battle
    L2_2(L3_2)
  end
end

L15_1.update = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L1_2 = L1_2.main_hero
  if L1_2 then
    L1_2 = A0_2.model
    L1_2 = L1_2.main_hero
    L1_2 = L1_2.delegate
    if L1_2 then
      L1_2 = A0_2.model
      L1_2 = L1_2.main_hero
      L2_2 = L1_2
      L1_2 = L1_2.skip_camera_controll
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.set_camera_offset
        L3_2 = A0_2.model
        L3_2 = L3_2.main_hero
        L3_2 = L3_2.delegate
        L3_2 = L3_2.position
        L3_2 = L3_2.x
        L3_2 = -L3_2
        L4_2 = A0_2.model
        L4_2 = L4_2.main_hero
        L4_2 = L4_2.delegate
        L4_2 = L4_2.position
        L4_2 = L4_2.y
        L4_2 = -L4_2
        L1_2(L2_2, L3_2, L4_2)
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_camera
  L1_2(L2_2)
  L1_2 = A0_2._decor
  L1_2 = L1_2.environment
  if L1_2 then
    L1_2 = A0_2._decor
    L1_2 = L1_2.environment
    L2_2 = L1_2
    L1_2 = L1_2.update
    L1_2(L2_2)
  end
end

L15_1.update_camera_offset = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2.animation_entitys
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L15_1.process_animation_entitys = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.root_tr
  L3_2 = L3_2.Scale
  A0_2.camera_position_x = A1_2
  A0_2.camera_position_y = A2_2
  L4_2 = L4_1
  L5_2 = L4_2
  L4_2 = L4_2.untransform_world
  L6_2 = {}
  L6_2.x = A1_2
  L6_2.y = A2_2
  L7_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2[1]
  L5_2 = L3_2 * L5_2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L6_2 = L6_2 / 2
  L5_2 = L5_2 + L6_2
  L6_2 = L4_2[2]
  L6_2 = L3_2 * L6_2
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = A0_2.camera_target_x
  L7_2 = not L7_2
  A0_2.force_camera = L7_2
  A0_2.camera_target_x = L5_2
  A0_2.camera_target_y = L6_2
end

L15_1.set_camera_offset = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.camera_target_x
  if L1_2 then
    L1_2 = A0_2.camera_target_y
    if L1_2 then
      L1_2 = false
      L2_2 = A0_2.force_camera
      if L2_2 then
        L2_2 = A0_2.root_tr
        L3_2 = A0_2.camera_target_x
        L2_2.TranslateX = L3_2
        L2_2 = A0_2.root_tr
        L3_2 = A0_2.camera_target_y
        L2_2.TranslateY = L3_2
        L1_2 = true
      else
        L2_2 = A0_2.camera_target_x
        L3_2 = A0_2.root_tr
        L3_2 = L3_2.TranslateX
        L2_2 = L2_2 - L3_2
        L3_2 = A0_2.camera_target_y
        L4_2 = A0_2.root_tr
        L4_2 = L4_2.TranslateY
        L3_2 = L3_2 - L4_2
        L4_2 = L2_2 * L2_2
        if not (0.1 < L4_2) then
          L4_2 = L3_2 * L3_2
          if not (0.1 < L4_2) then
            goto lbl_77
          end
        end
        L1_2 = true
        L4_2 = 10
        L5_2 = 0
        L6_2 = 0
        if 0 < L2_2 then
          L7_2 = math
          L7_2 = L7_2.min
          L8_2 = L2_2
          L9_2 = L4_2
          L7_2 = L7_2(L8_2, L9_2)
          L5_2 = L7_2
        else
          L7_2 = math
          L7_2 = L7_2.max
          L8_2 = L2_2
          L9_2 = -L4_2
          L7_2 = L7_2(L8_2, L9_2)
          L5_2 = L7_2
        end
        if 0 < L3_2 then
          L7_2 = math
          L7_2 = L7_2.min
          L8_2 = L3_2
          L9_2 = L4_2
          L7_2 = L7_2(L8_2, L9_2)
          L6_2 = L7_2
        else
          L7_2 = math
          L7_2 = L7_2.max
          L8_2 = L3_2
          L9_2 = -L4_2
          L7_2 = L7_2(L8_2, L9_2)
          L6_2 = L7_2
        end
        L7_2 = A0_2.root_tr
        L8_2 = A0_2.root_tr
        L8_2 = L8_2.TranslateX
        L8_2 = L8_2 + L5_2
        L7_2.TranslateX = L8_2
        L7_2 = A0_2.root_tr
        L8_2 = A0_2.root_tr
        L8_2 = L8_2.TranslateY
        L8_2 = L8_2 + L6_2
        L7_2.TranslateY = L8_2
      end
      ::lbl_77::
      L2_2 = A0_2._decor
      if L2_2 and L1_2 then
        L2_2 = A0_2._decor
        L3_2 = L2_2
        L2_2 = L2_2.translate_back
        L4_2 = A0_2.root_tr
        L4_2 = L4_2.TranslateX
        L5_2 = A0_2.root_tr
        L5_2 = L5_2.TranslateY
        L2_2(L3_2, L4_2, L5_2)
      end
    end
  end
end

L15_1.update_camera = L17_1

function L17_1(A0_2)
  local L1_2
end

L15_1.freeze_begin = L17_1

function L17_1(A0_2)
  local L1_2
end

L15_1.freeze_end = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._target_units = nil
  L3_2 = A0_2._target_selector
  if L3_2 then
    L3_2 = A0_2._target_selector
    L4_2 = L3_2
    L3_2 = L3_2.destroy
    L3_2(L4_2)
  end
  L3_2 = L12_1
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._target_selector = L3_2
  L3_2 = A0_2._target_selector
  L4_2 = L3_2
  L3_2 = L3_2.put_to_scene
  L5_2 = A0_2.scene
  L3_2(L4_2, L5_2)
end

L15_1.activate_use_hero = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.def
  L2_2 = L2_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = L7_1
    L3_2 = A1_2
    L4_2 = A0_2.inverted
    return L2_2(L3_2, L4_2)
  else
    L2_2 = A1_2.is_goblin
    if L2_2 then
      L2_2 = L6_1
      L3_2 = A1_2
      L4_2 = A0_2.inverted
      return L2_2(L3_2, L4_2)
    else
      L2_2 = L5_1
      L3_2 = A1_2
      L4_2 = A0_2.inverted
      return L2_2(L3_2, L4_2)
    end
  end
end

L15_1.create_unit_object = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.reuse_units
  if L3_2 then
    L3_2 = A0_2.reuse_units
    L4_2 = A1_2.unit_id
    L3_2 = L3_2[L4_2]
  end
  L4_2 = L3_2 or L4_2
  if not L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.create_unit_object
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  if L3_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "BSBattle reuse_unit"
    L7_2 = A1_2.unit_id
    L8_2 = A1_2.def
    L8_2 = L8_2.id
    L9_2 = A1_2.self_camp
    L5_2(L6_2, L7_2, L8_2, L9_2)
  else
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "BSBattle add_unit"
    L7_2 = A1_2.unit_id
    L8_2 = A1_2.def
    L8_2 = L8_2.id
    L9_2 = A1_2.self_camp
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  if not A2_2 then
    L5_2 = assert
    L6_2 = A0_2.units
    L7_2 = A1_2.unit_id
    L6_2 = L6_2[L7_2]
    L6_2 = not L6_2
    L5_2(L6_2)
  end
  L5_2 = A0_2.units
  L6_2 = A1_2.unit_id
  L5_2[L6_2] = L4_2
  L6_2 = A1_2
  L5_2 = A1_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.put_to_battle
    L7_2 = A0_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2.units
    L6_2 = A1_2.unit_id
    L5_2[L6_2] = nil
  end
  L5_2 = A1_2.delegate
  if L5_2 and not L3_2 then
    L5_2 = A1_2.delegate
    if L5_2 ~= L4_2 then
      L5_2 = A1_2.delegate
      L4_2.last_version = L5_2
    end
  end
  A1_2.delegate = L4_2
  if A2_2 then
    L6_2 = A1_2
    L5_2 = A1_2.add_effect
    L7_2 = {}
    L8_2 = L9_1.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroSwordMaster_epic_1_sp2_goal
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
    L5_2 = A0_2.dead_team
    L6_2 = A1_2.unit_id
    L5_2[L6_2] = nil
    L5_2 = A0_2.ui
    if L5_2 then
      L5_2 = A0_2.ui
      L5_2 = L5_2.on_unit_reborn
      if L5_2 then
        L5_2 = A0_2.ui
        L6_2 = L5_2
        L5_2 = L5_2.on_unit_reborn
        L7_2 = A1_2
        L5_2(L6_2, L7_2)
      end
    end
  end
  L5_2 = A0_2.reuse_units
  if L5_2 then
    L5_2 = A0_2.reuse_units
    L6_2 = A1_2.unit_id
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L5_2 = A0_2.reuse_units
      L6_2 = A1_2.unit_id
      L5_2[L6_2] = nil
      L5_2 = next
      L6_2 = A0_2.reuse_units
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        A0_2.reuse_units = nil
      end
    end
  end
end

L15_1.add_unit = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.animation_entitys
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.add_animation_entity = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.ui
  if L1_2 then
    L1_2 = A0_2.ui
    L1_2 = L1_2.set_exp
    if L1_2 then
      L1_2 = A0_2.ui
      L2_2 = L1_2
      L1_2 = L1_2.set_exp
      L3_2 = A0_2.model
      L3_2 = L3_2.exp
      L4_2 = A0_2.model
      L4_2 = L4_2.level
      L1_2(L2_2, L3_2, L4_2)
    end
    L1_2 = A0_2.ui
    L1_2 = L1_2.update_levels
    if L1_2 then
      L1_2 = A0_2.ui
      L2_2 = L1_2
      L1_2 = L1_2.update_levels
      L1_2(L2_2)
    end
  end
end

L15_1.update_levels = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.background
  L1_2 = L1_2.Height
  if L1_2 ~= 0 then
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.height
    L2_2 = L2_2 / L1_2
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "setup_background_scale:"
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L4_2 = A0_2.background
    L4_2 = L4_2.Width
    L3_2 = L3_2 / L4_2
    L4_2 = A0_2.background_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L4_2.Scale = L2_2
    L4_2 = A0_2.background_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L4_2.ScaleX = L3_2
  end
end

L15_1.setup_background_scale = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.on_unit_die
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.on_unit_die = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.show_exp_drop
    if L2_2 then
      L2_2 = nil
      L3_2 = A0_2.exp_mod
      if L3_2 then
        L3_2 = A0_2.exp_mod
        if 1 < L3_2 then
          L2_2 = "green"
        end
      end
      L3_2 = A0_2.ui
      L4_2 = L3_2
      L3_2 = L3_2.show_exp_drop
      L5_2 = {}
      L5_2.color = L2_2
      L5_2.add_value = A1_2
      L6_2 = A0_2.model
      L6_2 = L6_2.exp
      L5_2.all_exp = L6_2
      L6_2 = A0_2.model
      L6_2 = L6_2.level
      L5_2.level = L6_2
      L3_2(L4_2, L5_2)
    end
  end
end

L15_1.add_exp = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L4_1
  L5_2 = L4_2
  L4_2 = L4_2.transform_world
  L6_2 = A1_2.position
  L7_2 = A1_2.height
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.ui_layer
  L6_2 = L5_2
  L5_2 = L5_2.GlobalToLocal
  L7_2 = A0_2.scene
  L8_2 = L7_2
  L7_2 = L7_2.LocalToGlobal
  L9_2 = L4_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L7_2(L8_2, L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L6_2 = L16_1
  L7_2 = A0_2.rand
  L8_2 = L7_2
  L7_2 = L7_2.rand
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 - 0.5
  L7_2 = L7_2 * 75
  L8_2 = A0_2.rand
  L9_2 = L8_2
  L8_2 = L8_2.rand
  L8_2 = L8_2(L9_2)
  L8_2 = -L8_2
  L8_2 = L8_2 * 50
  L6_2 = L6_2(L7_2, L8_2)
  L4_2 = L5_2 + L6_2
  L5_2 = "white"
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = 1
  end
  L7_2 = A0_2.coins_mult
  if 1 < L7_2 then
    L7_2 = A0_2.coins_mult
    L6_2 = L6_2 * L7_2
    L5_2 = "green"
  end
  L7_2 = A0_2.crystals_collected
  L7_2 = L7_2 + L6_2
  A0_2.crystals_collected = L7_2
  L7_2 = A1_2.hp
  if L7_2 <= 0 then
    L7_2 = A0_2.ore_collected
    L7_2 = L7_2 + 1
    A0_2.ore_collected = L7_2
    L7_2 = A0_2.ui
    if L7_2 then
      L7_2 = A0_2.ui
      L7_2 = L7_2.update_ore_label
      if L7_2 then
        L7_2 = A0_2.ui
        L8_2 = L7_2
        L7_2 = L7_2.update_ore_label
        L7_2(L8_2)
      end
    end
  end
  L7_2 = L13_1
  L8_2 = L4_2
  L9_2 = A0_2.ui_scale
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.drop
  L10_2 = A0_2
  L11_2 = A3_2
  L12_2 = {}
  L13_2 = "+"
  L14_2 = L6_2
  L13_2 = L13_2 .. L14_2
  L12_2.text = L13_2
  L12_2.color = L5_2
  L13_2 = images
  L13_2 = L13_2.icons
  L13_2 = L13_2.currency
  L13_2 = L13_2.depths_chaos_coins_big
  L12_2.image = L13_2
  
  function L13_2()
    local L0_3, L1_3
    L0_3 = A0_2.ui
    if L0_3 then
      L0_3 = A0_2.ui
      L0_3 = L0_3.show_drop_crystals
      if L0_3 then
        L0_3 = A0_2.ui
        L1_3 = L0_3
        L0_3 = L0_3.show_drop_crystals
        L0_3(L1_3)
      end
    end
  end
  
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
end

L15_1.drop_crystal = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2.crystals_collected
  return L1_2
end

L15_1.get_crystals_collected = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2.ore_collected
  return L1_2
end

L15_1.get_ore_collected = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2.chest_collected
  return L1_2
end

L15_1.get_chest_collected = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.chest_collected
    L0_3 = L0_3 + 1
    A0_2.chest_collected = L0_3
    L0_3 = L0_1.pause
    L1_3 = A2_2
    L0_3(L1_3)
    L0_3 = A0_2.ui
    L1_3 = L0_3
    L0_3 = L0_3.update_chest_label
    L0_3(L1_3)
    L0_3 = A0_2.thread
    L1_3 = L0_3
    L0_3 = L0_3.RemoveThread
    L2_3 = A0_2.main_thread
    L0_3(L1_3, L2_3)
    L0_3 = L2_1.instance
    L1_3 = L0_3.depths_chaos
    L2_3 = L1_3
    L1_3 = L1_3.collect_battle_chest
    L3_3 = A1_2
    L1_3(L2_3, L3_3)
    L1_3 = A0_2.thread
    L2_3 = L1_3
    L1_3 = L1_3.AddThread
    L3_3 = A0_2.main_thread
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
end

L15_1.collect_battle_chest = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A0_2.main_thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L2_1.instance
    L1_3 = L0_3.depths_chaos
    L2_3 = L1_3
    L1_3 = L1_3.room_interact_controller
    L3_3 = A0_2.reskin
    L4_3 = A0_2.point_id
    L5_3 = A0_2
    L6_3 = A1_2
    L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
    if L2_3 then
      L3_3 = L2_3.buff
      if L3_3 then
        L3_3 = A0_2.model
        L4_3 = L3_3
        L3_3 = L3_3.init_buffs
        L5_3 = L0_3
        L3_3(L4_3, L5_3)
      end
    end
    L3_3 = A0_2.model
    L4_3 = L3_3
    L3_3 = L3_3.update_units_in_battle
    L5_3 = L0_3
    L3_3(L4_3, L5_3)
    if L2_3 then
      L3_3 = L2_3.battle
      if L3_3 then
    end
    else
      L3_3 = A0_2.thread
      L4_3 = L3_3
      L3_3 = L3_3.AddThread
      L5_3 = A0_2.main_thread
      L3_3(L4_3, L5_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.point_interact = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_1.instance
    L1_3 = L0_3.depths_chaos
    L2_3 = L1_3
    L1_3 = L1_3.return_from_normal_battle
    L3_3 = A0_2.reskin
    L4_3 = A0_2.point_id
    L5_3 = A0_2
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = A0_2.thread
    L2_3 = L1_3
    L1_3 = L1_3.AddThread
    L3_3 = A0_2.main_thread
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.restart_after_normal_battle = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.on_stop_battle
  L2_2(L3_2)
  A0_2.complete = true
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_complete
    if L2_2 then
      L2_2 = A0_2.ui
      L3_2 = L2_2
      L2_2 = L2_2.on_complete
      L2_2(L3_2)
    end
  end
end

L15_1.battle_end = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop_ui_layer
  if L1_2 then
    L1_2 = A0_2.drop_ui_layer
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
end

L15_1.clear_effects = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._decor
  L2_2 = L1_2
  L1_2 = L1_2.release_environment
  L1_2(L2_2)
  L1_2 = A0_2.background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.GetDistortion
  L1_2 = L1_2(L2_2)
  L1_2.Scene = nil
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = A0_2.units
  if L2_2 then
    L2_2 = pairs
    L3_2 = A0_2.units
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.discard
    L7_2(L8_2)
  end
  L2_2 = {}
  A0_2.units = L2_2
  L2_2 = A0_2.effects
  if L2_2 then
    L2_2 = A0_2.effects
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A0_2.effects = nil
  end
  L2_2 = A0_2.model
  if L2_2 then
    L2_2 = A0_2.model
    L2_2.delegate = nil
    A0_2.model = nil
  end
  L2_2 = A0_2.ui_layer
  if L2_2 then
    L2_2 = A0_2.ui_layer
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.ui_scene
  if L2_2 then
    L2_2 = A0_2.ui_scene
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.scene
  if L2_2 then
    L2_2 = A0_2.scene
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.root
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2.screen_scene
  if L2_2 then
    L2_2 = A0_2.screen_scene
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = A0_2._target_selector
  if L2_2 then
    L2_2 = A0_2._target_selector
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A0_2._target_selector = nil
  end
  L2_2 = A0_2.thread
  if L2_2 then
    L2_2 = A0_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
    L2_2 = A0_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = 0
    L2_2(L3_2, L4_2)
    A0_2.thread = nil
  end
  A0_2.main_thread = nil
end

L15_1.discard = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.model
  L2_2 = L2_2.arena_oppponents
  if not L2_2 then
    return
  end
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L9_1.depths_chaos_battle_settings
    L0_3 = L0_3.arena_battle_timer
    A0_2.arena_battle_timer = L0_3
    L0_3 = {}
    L1_3 = L9_1.effects
    L1_3 = L1_3.by_name
    L1_3 = L1_3.HeroMoonWitch_ring
    L0_3.def = L1_3
    L1_3 = L2_2.center_position
    L0_3.origin = L1_3
    L1_3 = {}
    L2_3 = 15
    L3_3 = 15
    L1_3[1] = L2_3
    L1_3[2] = L3_3
    L0_3.scale = L1_3
    L1_3 = A0_2.map_effects_container
    L0_3.container = L1_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.add_effect
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = A0_2.model
    L3_3 = L2_3
    L2_3 = L2_3.add_arena_pack_to_battle
    L2_3(L3_3)
    while true do
      L2_3 = A0_2.arena_battle_timer
      if not L2_3 then
        break
      end
      L2_3 = A0_2.arena_battle_timer
      if not (0 <= L2_3) then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
    end
    L3_3 = L1_3
    L2_3 = L1_3.destroy
    L2_3(L3_3)
    L2_3 = A0_2.arena_battle_result
    if L2_3 then
      L2_3 = A0_2.arena_battle_result
      L3_3 = L8_1.battle_result_code
      L3_3 = L3_3.win
      if L2_3 == L3_3 then
        L2_3 = L0_1.pause
        L3_3 = 1.5
        L2_3(L3_3)
        L2_3 = A0_2.thread
        L3_3 = L2_3
        L2_3 = L2_3.RemoveThread
        L4_3 = A0_2.main_thread
        L2_3(L3_3, L4_3)
        L2_3 = L2_1.instance
        L2_3 = L2_3.depths_chaos
        L3_3 = L2_3
        L2_3 = L2_3.collect_arena_rewards
        L4_3 = A0_2.point_id
        L5_3 = A1_2
        L6_3 = A0_2.model
        L2_3(L3_3, L4_3, L5_3, L6_3)
        L2_3 = A0_2.thread
        L3_3 = L2_3
        L2_3 = L2_3.AddThread
        L4_3 = A0_2.main_thread
        L2_3(L3_3, L4_3)
      end
      A0_2.arena_battle_result = nil
    end
  end
  
  L3_2(L4_2, L5_2)
end

L15_1.do_arena_battle = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.arena_battle_timer
  if L1_2 < 0 then
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.do_interrupt_arena_battle
    L1_2(L2_2)
  else
    L1_2 = A0_2.ui
    L2_2 = L1_2
    L1_2 = L1_2.update_arena_timer
    L3_2 = A0_2.arena_battle_timer
    L4_2 = A0_2.model
    L4_2 = L4_2._arena_enemies_counter
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.arena_pack_is_alive
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = A0_2.model
      L2_2 = L1_2
      L1_2 = L1_2.add_arena_pack_to_battle
      L1_2(L2_2)
    end
  end
end

L15_1.update_arena_battle = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.arena_battle_result = A1_2
  A0_2.arena_battle_timer = nil
  L2_2 = A0_2.ui
  L3_2 = L2_2
  L2_2 = L2_2.update_arena_timer
  L4_2 = nil
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.ui
  L3_2 = L2_2
  L2_2 = L2_2.arena_result_popup
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.on_arena_battle_end = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    A0_2.goblin_cathed = true
    L0_3 = A0_2.ui
    L1_3 = L0_3
    L0_3 = L0_3.update_goblin_label
    L0_3(L1_3)
    L0_3 = 1
    while 0 <= L0_3 do
      L1_3 = coroutine
      L1_3 = L1_3.yield
      L1_3 = L1_3()
      L0_3 = L0_3 - L1_3
    end
    L1_3 = A0_2.thread
    L2_3 = L1_3
    L1_3 = L1_3.RemoveThread
    L3_3 = A0_2.main_thread
    L1_3(L2_3, L3_3)
    L1_3 = L2_1.instance
    L1_3 = L1_3.depths_chaos
    L2_3 = L1_3
    L1_3 = L1_3.collect_goblin_rewards
    L3_3 = A0_2.point_id
    L1_3(L2_3, L3_3)
    L1_3 = A0_2.thread
    L2_3 = L1_3
    L1_3 = L1_3.AddThread
    L3_3 = A0_2.main_thread
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.on_goblin_win = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L1_2 = L1_2.arena_oppponents
  if L1_2 then
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.do_interrupt_arena_battle
    L1_2(L2_2)
  end
end

L15_1.interrupt_other_events = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.model
  L2_2 = L2_2.config
  L2_2 = L2_2.is_summoned
  if not L2_2 then
    L2_2 = A1_2.model
    L2_2 = L2_2.self_camp
    L3_2 = A0_2.model
    L3_2 = L3_2.player_camp
    if L2_2 == L3_2 then
      L2_2 = A0_2.dead_team
      L3_2 = A1_2.model
      L3_2 = L3_2.unit_id
      L2_2[L3_2] = A1_2
    end
  end
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.remove_unit
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.remove_unit = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
end

L15_1.shake_camera_y = L17_1
return L15_1
