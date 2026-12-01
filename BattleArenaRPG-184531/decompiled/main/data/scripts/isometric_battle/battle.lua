local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L7_1 = "isometric_battle.pet_unit"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.isometric_battle.engine"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.chest"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "isometric_battle.decor"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L3_1
L13_1 = L13_1(L14_1)
L14_1 = Sandbox
L14_1 = L14_1.Vector2f

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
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
  L7_2 = A0_2
  L6_2 = A0_2.setup_scene
  L6_2(L7_2)
  A0_2.size = L5_2
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  A0_2.ui_layer = L6_2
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
  L8_2 = A0_2.scene
  L9_2 = L8_2
  L8_2 = L8_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.container
  L10_2 = L9_2
  L9_2 = L9_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = A0_2.root_ui
  L11_2 = L10_2
  L10_2 = L10_2.SetTransformModificator
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L7_2.Scale = 0.45
  
  function L10_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = L7_2.Scale
    L4_3 = L4_1
    L5_3 = L4_3
    L4_3 = L4_3.untransform_world
    L6_3 = {}
    L6_3.x = A1_3
    L6_3.y = A2_3
    L7_3 = 0
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    L5_3 = L14_1
    L6_3 = L4_3[1]
    L6_3 = L3_3 * L6_3
    L7_3 = application
    L7_3 = L7_3.size
    L7_3 = L7_3.width
    L7_3 = L7_3 / 2
    L6_3 = L6_3 + L7_3
    L7_3 = L4_3[2]
    L7_3 = L3_3 * L7_3
    L8_3 = application
    L8_3 = L8_3.size
    L8_3 = L8_3.height
    L8_3 = L8_3 / 2
    L7_3 = L7_3 + L8_3
    L5_3 = L5_3(L6_3, L7_3)
    L7_2.Translate = L5_3
  end
  
  A0_2.set_camera_offset = L10_2
  A0_2.ui_scale = 2.2222222222222223
  L10_2 = {}
  A0_2.units = L10_2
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
  L11_2.Order = 1000
  L11_2 = A0_2.ui_scene
  L12_2 = L11_2
  L11_2 = L11_2.AddObject
  L13_2 = A0_2.popups
  L13_2 = L13_2.container
  L11_2(L12_2, L13_2)
  A0_2.gold = 0
  A0_2.autoplay = true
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
  L11_2 = L12_1
  L12_2 = A0_2
  L13_2 = A0_2.scene
  L14_2 = A0_2.reskin
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  A0_2._decor = L11_2
end

L13_1._init = L15_1

function L15_1(A0_2)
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

L13_1.setup_scene = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.model
  L2_2 = L2_2.main_hero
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

L13_1.move_main_hero = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.Translate
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.Scale
  L5_2 = A0_2.model
  L5_2 = L5_2.main_hero
  L5_2 = L5_2.destination
  if not L5_2 then
    L5_2 = A0_2.model
    L5_2 = L5_2.main_hero
    L6_2 = {}
    L5_2.destination = L6_2
    L5_2 = A0_2.model
    L5_2 = L5_2.main_hero
    L5_2 = L5_2.destination
    L6_2 = {}
    L7_2 = 0
    L8_2 = 0
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.position = L6_2
  end
  L5_2 = A0_2.model
  L5_2 = L5_2.main_hero
  L5_2 = L5_2.destination
  L5_2 = L5_2.position
  L6_2 = A0_2.model
  L6_2 = L6_2.main_hero
  L6_2 = L6_2.position
  L6_2 = L6_2[1]
  L7_2 = A1_2.x
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L8_2 = L8_2 / 2
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 / L4_2
  L6_2 = L6_2 + L7_2
  L5_2[1] = L6_2
  L5_2 = A0_2.model
  L5_2 = L5_2.main_hero
  L5_2 = L5_2.destination
  L5_2 = L5_2.position
  L6_2 = A0_2.model
  L6_2 = L6_2.main_hero
  L6_2 = L6_2.position
  L6_2 = L6_2[2]
  L7_2 = A1_2.y
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 / L4_2
  L6_2 = L6_2 + L7_2
  L5_2[2] = L6_2
end

L13_1.set_main_hero_destination_point = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.main_unit = A1_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L3_2 = L2_2
    L2_2 = L2_2.on_set_main_unit
    L2_2(L3_2)
  end
end

L13_1.set_main_unit = L15_1

function L15_1(A0_2)
  local L1_2
end

L13_1.on_screen_resize = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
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
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "bg load time:"
  L5_2 = os
  L5_2 = L5_2.timems
  L5_2 = L5_2()
  L5_2 = L5_2 - L1_2
  L3_2(L4_2, L5_2)
end

L13_1.create_background = L15_1

function L15_1(A0_2)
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
end

L13_1.create_default_background = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = "gamedata/art/backgrounds/titans_pve_map"
  return L1_2(L2_2)
end

L13_1.get_background_file = L15_1

function L15_1(A0_2, A1_2)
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

L13_1.update_impl = L15_1

function L15_1(A0_2)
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
end

L13_1.start = L15_1
L15_1 = {}
L16_1 = {}
L17_1 = {}
L18_1 = 0.5
L19_1 = 0.75
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.center = L17_1
L16_1.visual_art = "gamedata/art/depths_chaos/isometric/common/block.nxi"
L16_1.scale = 1
L15_1.block = L16_1
L16_1 = {}
L17_1 = {}
L18_1 = 0.5
L19_1 = 0.875
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.center = L17_1
L16_1.visual_art = "gamedata/art/depths_chaos/isometric/common/tallblock.nxi"
L16_1.scale = 1
L15_1.tallblock = L16_1
L16_1 = {}
L17_1 = {}
L18_1 = 0.5
L19_1 = 0.5
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.center = L17_1
L16_1.visual_art = "gamedata/art/depths_chaos/isometric/common/floor.nxi"
L16_1.scale = 1
L15_1.floor = L16_1
L16_1 = {}
L17_1 = {}
L18_1 = 0.5
L19_1 = 0.5
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.center = L17_1
L16_1.visual_art = "gamedata/art/depths_chaos/isometric/common/floor15x15.nxi"
L16_1.scale = 1
L15_1.floor15x15 = L16_1
L16_1 = {}
L17_1 = {}
L18_1 = 0.5
L19_1 = 0.875
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.center = L17_1
L16_1.visual_art = "gamedata/art/depths_chaos/isometric/common/door2.nxi"
L16_1.scale = 1
L15_1.door = L16_1
L16_1 = {}
L17_1 = {}
L18_1 = 0.5
L19_1 = 0.85
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.center = L17_1
L16_1.visual_art = "gamedata/art/depths_chaos/isometric/common/buff_pedestal.nxi"
L16_1.scale = 2
L15_1.buff_pedestal = L16_1
L16_1 = {}
L17_1 = {}
L18_1 = 0.5
L19_1 = 0.166
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.center = L17_1
L16_1.visual_art = "gamedata/art/depths_chaos/isometric/common/base.nxi"
L16_1.scale = 1
L15_1.base = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._decor
  L2_2 = L1_2
  L1_2 = L1_2.load
  L1_2(L2_2)
end

L13_1.map_render = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = false
  L2_2 = {}
  L2_2.preload_delayed = true
  L3_2 = A0_2.ui
  L2_2.delegate = L3_2
  return L1_2, L2_2
end

L13_1.get_preload_resources_config = L16_1

function L16_1(A0_2, A1_2, A2_2)
end

L13_1.preload_resources = L16_1

function L16_1(A0_2, A1_2)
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
  L2_2 = A0_2.process_speedup
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_camera_offset
  L2_2(L3_2)
  L2_2 = A0_2._chest_anim
  if L2_2 then
    L2_2 = A0_2._chest_anim
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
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
end

L13_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L1_2 = L1_2.main_hero
  if L1_2 then
    L1_2 = A0_2.model
    L1_2 = L1_2.main_hero
    L1_2 = L1_2.delegate
    if L1_2 then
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

L13_1.update_camera_offset = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.freeze_begin = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.freeze_end = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.def
  L2_2 = L2_2.unit_type
  L3_2 = L7_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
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

L13_1.create_unit_object = L16_1

function L16_1(A0_2, A1_2, A2_2)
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
    L8_2 = L8_1.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.heal_plus
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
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

L13_1.add_unit = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.setup_background_scale = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.on_unit_die
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.on_unit_die = L16_1

function L16_1(A0_2, A1_2)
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
    elseif L2_3 then
      L3_3 = L2_3.bonfire
      if L3_3 then
        L3_3 = A0_2.model
        L4_3 = L3_3
        L3_3 = L3_3.update_units_in_battle
        L5_3 = L0_3
        L3_3(L4_3, L5_3)
      end
    end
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

L13_1.point_interact = L16_1

function L16_1(A0_2)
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

L13_1.restart_after_normal_battle = L16_1
return L13_1
