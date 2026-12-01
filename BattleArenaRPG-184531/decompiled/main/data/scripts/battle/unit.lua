local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.entity"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.unit_effects"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "battle.hp_bar"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.engine"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L3_1
L10_1 = L10_1(L11_1)
L11_1 = Sandbox
L11_1 = L11_1.Vector2f
L12_1 = battle
L12_1 = L12_1.HeroContainer
if L12_1 then
  L12_1 = battle
  L12_1 = L12_1.HeroContainer
  L10_1.container_class = L12_1
else
  L12_1 = Sandbox
  L12_1 = L12_1.ContainerShader
  L10_1.container_class = L12_1
end
L12_1 = Sandbox
L12_1 = L12_1.ContainerShader
L10_1.skeleton_container = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2.battle
  L3_2(L4_2, L5_2)
  L3_2 = battle
  L3_2 = L3_2.HeroContainer
  if L3_2 then
    L3_2 = A0_2.object_container
    L3_2.ctx = A0_2
  end
  L3_2 = A1_2.def
  L4_2 = A1_2.battle
  A0_2.def = L3_2
  A0_2.model = A1_2
  L5_2 = A1_2.unit_id
  A0_2.id = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.initialize
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L10_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  A0_2.skeleton = L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.skelet
  A0_2.skelet_name = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_skeleton
  L4_2 = A0_2.skelet_name
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.skeleton = L2_2
  L2_2 = A0_2.object_container
  L3_2 = shaders
  L3_2 = L3_2.fade
  L4_2 = L3_2
  L3_2 = L3_2.Clone
  L3_2 = L3_2(L4_2)
  L2_2.Shader = L3_2
  L2_2 = A0_2.object_container
  L2_2.Enabled = true
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.container
  L3_2 = shaders
  L3_2 = L3_2.fade
  L4_2 = L3_2
  L3_2 = L3_2.Clone
  L3_2 = L3_2(L4_2)
  L2_2.Shader = L3_2
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.container
  L2_2.Enabled = true
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.container
  L2_2 = L2_2.Shader
  L3_2 = L2_2
  L2_2 = L2_2.GetColorUniform
  L4_2 = "fadeColor"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.colorize = L2_2
  L2_2 = A0_2.object_container
  L2_2 = L2_2.Shader
  L3_2 = L2_2
  L2_2 = L2_2.GetFloatUniform
  L4_2 = "fade"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.fade_u_obj = L2_2
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.container
  L2_2 = L2_2.Shader
  L3_2 = L2_2
  L2_2 = L2_2.GetFloatUniform
  L4_2 = "fade"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.fade_u_sk = L2_2
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.container
  L2_2 = L2_2.Shader
  L3_2 = L2_2
  L2_2 = L2_2.GetFloatUniform
  L4_2 = "highligt"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.highligt = L2_2
  L2_2 = A0_2.fade_u_obj
  L2_2.Value = 0
  L2_2 = A0_2.fade_u_sk
  L2_2.Value = 0
  L2_2 = A0_2.highligt
  L2_2.Value = 0
  L2_2 = A0_2.object_container
  L2_2 = L2_2.Shader
  L3_2 = L2_2
  L2_2 = L2_2.GetColorUniform
  L4_2 = "fadeColor"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = Sandbox
  L3_2 = L3_2.Color
  L4_2 = 0
  L5_2 = 0
  L6_2 = 0
  L7_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L2_2.Value = L3_2
  L2_2 = A0_2.object_container
  L2_2 = L2_2.Shader
  L3_2 = L2_2
  L2_2 = L2_2.GetFloatUniform
  L4_2 = "highligt"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.Value = 0
  L2_2 = Sandbox
  L2_2 = L2_2.ControllerUniformFloat
  L3_2 = A0_2.highligt
  L2_2 = L2_2(L3_2)
  A0_2.highligt_ctr = L2_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.Processor
  L4_2 = L4_2()
  L5_2 = A0_2.highligt_ctr
  L3_2.Controller = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.highligt_pr = L2_2
  L2_2 = A0_2.fader
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.apply_fade_value
    L3_3 = A0_3.value
    L1_3(L2_3, L3_3)
  end
  
  L2_2.apply = L3_2
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = "Idle"
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.Update
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.skeleton
  L3_2 = {}
  L2_2.colors_stack = L3_2
  L2_2 = A0_2
  L3_2 = A0_2.skeleton
  L4_2 = A0_2.colorize
  L3_2.colorize = L4_2
  L3_2 = A0_2.skeleton
  L4_2 = Sandbox
  L4_2 = L4_2.ControllerUniformColor
  L5_2 = A0_2.colorize
  L4_2 = L4_2(L5_2)
  L3_2._colorize_ctr = L4_2
  L3_2 = A0_2.skeleton
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Processor
  L6_2 = L6_2()
  L7_2 = A0_2.skeleton
  L7_2 = L7_2._colorize_ctr
  L5_2.Controller = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2._colorize_pr = L4_2
  L3_2 = A0_2.skeleton
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L2_3 = Sandbox
    L2_3 = L2_3.Color
    L3_3 = 1
    L4_3 = 1
    L5_3 = 1
    L6_3 = 1
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = 0
    L4_3 = ipairs
    L5_3 = A0_3.colors_stack
    L4_3, L5_3, L6_3 = L4_3(L5_3)
    for L7_3, L8_3 in L4_3, L5_3, L6_3 do
      L9_3 = L8_3.a
      if L3_3 < L9_3 then
        L3_3 = L8_3.a
      end
      L10_3 = L2_3
      L9_3 = L2_3.mul
      L11_3 = L8_3
      L9_3 = L9_3(L10_3, L11_3)
      L2_3 = L9_3
    end
    L2_3.a = L3_3
    L4_3 = A0_3._colorize_ctr
    L5_3 = A0_3.colorize
    L5_3 = L5_3.Value
    L4_3.Begin = L5_3
    L4_3 = A0_3._colorize_ctr
    L4_3.End = L2_3
    L4_3 = A0_3._colorize_pr
    L4_3.Time = A1_3
    L4_3 = A0_3._colorize_pr
    L5_3 = L4_3
    L4_3 = L4_3.Stop
    L4_3(L5_3)
    L4_3 = A0_3._colorize_pr
    L5_3 = L4_3
    L4_3 = L4_3.Start
    L4_3(L5_3)
    L4_3 = L2_2.battle
    L4_3 = L4_3.thread
    L5_3 = L4_3
    L4_3 = L4_3.AddThread
    L6_3 = A0_3._colorize_pr
    L4_3(L5_3, L6_3)
  end
  
  L3_2.update_color = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  A0_2.cm = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.ControllerAlpha
  L4_2 = A0_2.cm
  L3_2 = L3_2(L4_2)
  A0_2.alpha_ctr = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Processor
  L5_2 = L5_2()
  L6_2 = A0_2.alpha_ctr
  L4_2.Controller = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.alpha_pr = L3_2
  L3_2 = L4_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  A0_2.effects = L3_2
  A0_2.dir = 0
  L3_2 = A0_2.skeleton
  L4_2 = A0_2.model
  L5_2 = L4_2
  L4_2 = L4_2.get_skelet_scale
  L4_2 = L4_2(L5_2)
  L3_2.scale = L4_2
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.transform
  L4_2 = A0_2.skeleton
  L4_2 = L4_2.scale
  L3_2.Scale = L4_2
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_unit_scale
  L3_2 = L3_2(L4_2)
  A0_2.scale = L3_2
  L3_2 = A0_2.pos_transform
  L4_2 = A0_2.scale
  L3_2.Scale = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.set_pos
  L5_2 = A0_2.model
  L5_2 = L5_2.position
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.initialize_bars
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.configure_bars
  L3_2(L4_2)
  L3_2 = L5_1.updater
  L4_2 = A0_2.object_transform
  L5_2 = "ScaleX"
  L6_2 = 2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.scale_x_updater = L3_2
  L3_2 = L5_1.updater
  L4_2 = A0_2.object_transform
  L5_2 = "ScaleY"
  L6_2 = 2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.scale_y_updater = L3_2
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.SpriteWithMask
  L4_2 = L4_2()
  L3_2.sprite = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L3_2.container = L4_2
  A0_2.skill_icon = L3_2
  L3_2 = A0_2.skill_icon
  L4_2 = A0_2.skill_icon
  L4_2 = L4_2.container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L3_2.tm = L4_2
  L3_2 = A0_2.skill_icon
  L4_2 = A0_2.skill_icon
  L4_2 = L4_2.container
  L5_2 = L4_2
  L4_2 = L4_2.GetColorModificator
  L4_2 = L4_2(L5_2)
  L3_2.cm = L4_2
  L3_2 = A0_2.skill_icon
  L4_2 = Sandbox
  L4_2 = L4_2.ControllerAlpha
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.cm
  L4_2 = L4_2(L5_2)
  L3_2.ctr = L4_2
  L3_2 = A0_2.skill_icon
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Processor
  L6_2 = L6_2()
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.ctr
  L5_2.Controller = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.pr = L4_2
  L3_2 = A0_2.skill_icon
  L3_2 = L3_2.sprite
  L4_2 = images
  L4_2 = L4_2.battle
  L4_2 = L4_2.skill_mask
  L3_2.Image = L4_2
  L3_2 = A0_2.skill_icon
  L3_2 = L3_2.sprite
  L4_2 = images
  L4_2 = L4_2.battle
  L4_2 = L4_2.skill_mask
  L3_2.Mask = L4_2
  L3_2 = A0_2.skill_icon
  L3_2 = L3_2.container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.sprite
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.skill_icon
  L3_2 = L3_2.tm
  L4_2 = A0_2.pos_transform
  L4_2 = L4_2.Translate
  L6_2 = A0_2
  L5_2 = A0_2.get_skill_icon_pos
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 + L5_2
  L3_2.Translate = L4_2
  L3_2 = A0_2.skill_icon
  L3_2 = L3_2.cm
  L3_2.Alpha = 0
  L3_2 = Sandbox
  L3_2 = L3_2.ColorizedSprite
  L3_2 = L3_2()
  L4_2 = images
  L4_2 = L4_2.battle
  L4_2 = L4_2.skill_frame
  L3_2.Image = L4_2
  L4_2 = L5_1.rank_to_color
  L5_2 = A0_2.model
  L5_2 = L5_2.rank
  L4_2 = L4_2(L5_2)
  L3_2.Color = L4_2
  L4_2 = A0_2.skill_icon
  L4_2.frame = L3_2
  L4_2 = A0_2.skill_icon
  L4_2 = L4_2.container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L10_1.initialize = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L6_1
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.is_player
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.bars = L2_2
  if A1_2 then
    L2_2 = A0_2.bars
    L2_2 = L2_2._transform
    L2_2.ScaleX = -1
  end
  L2_2 = A0_2.bars
  L3_2 = L2_2
  L2_2 = L2_2.update_pos
  L4_2 = A0_2.pos_transform
  L4_2 = L4_2.TranslateX
  L5_2 = A0_2.pos_transform
  L5_2 = L5_2.TranslateX
  L7_2 = A0_2
  L6_2 = A0_2.get_hp_pos
  L6_2, L7_2 = L6_2(L7_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end

L10_1.initialize_bars = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.create_hp_dividers
  L3_2 = A0_2.model
  L3_2 = L3_2.attribs
  L3_2 = L3_2.HP
  L4_2 = A0_2.model
  L4_2 = L4_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.create_hp_info
  L3_2 = A0_2.model
  L1_2(L2_2, L3_2)
end

L10_1.configure_bars = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.bars
  if L1_2 then
    L2_2 = L1_2.hp_dividers_contaner
    if L2_2 then
      L2_2 = L1_2._container
      L3_2 = L2_2
      L2_2 = L2_2.RemoveObject
      L4_2 = L1_2.hp_dividers_contaner
      L2_2(L3_2, L4_2)
      L1_2.hp_dividers_contaner = nil
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.configure_bars
  L2_2(L3_2)
end

L10_1.reinit_bars = L12_1
L12_1 = nx
L12_1 = L12_1.battle_utils
L12_1 = L12_1.set_default_slot_pos
if L12_1 then
  L12_1 = nx
  L12_1 = L12_1.battle_utils
  L12_1 = L12_1.set_default_slot_pos
  L13_1 = "effects_top"
  L14_1 = {}
  L15_1 = 0
  L16_1 = -750
  L14_1[1] = L15_1
  L14_1[2] = L16_1
  L12_1(L13_1, L14_1)
end
L12_1 = L11_1
L13_1 = 0
L14_1 = 0
L12_1 = L12_1(L13_1, L14_1)

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.busy_indicator
  if not L2_2 then
    L2_2 = A0_2.skeleton
  end
  if L2_2 then
    L3_2 = L2_2.object
    if L3_2 then
      goto lbl_15
    end
  end
  L3_2 = L11_1
  L4_2 = 0
  L5_2 = 0
  do return L3_2(L4_2, L5_2) end
  ::lbl_15::
  L3_2 = nx
  L3_2 = L3_2.battle_utils
  L3_2 = L3_2.get_slot_transform
  L4_2 = L2_2.object
  L5_2 = A1_2
  L6_2 = A0_2.root
  L7_2 = L12_1
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L12_1
  return L3_2
end

L10_1.get_slot_pos = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_slot_pos
  L3_2 = "effects_top"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_unit_scale
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.y
  L3_2 = L3_2 + 20
  L3_2 = L3_2 * L2_2
  L1_2.y = L3_2
  L3_2 = L1_2.x
  L3_2 = L3_2 * L2_2
  L1_2.x = L3_2
  return L1_2
end

L10_1.get_hp_pos = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_slot_pos
  L3_2 = "effects_top"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_unit_scale
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.y
  L3_2 = L3_2 - 10
  L3_2 = L3_2 * L2_2
  L1_2.y = L3_2
  L3_2 = L1_2.x
  L3_2 = L3_2 * L2_2
  L1_2.x = L3_2
  return L1_2
end

L10_1.get_skill_icon_pos = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_slot_pos
  L3_2 = "effects_top"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_unit_scale
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.y
  L3_2 = L3_2 + 30
  L1_2.y = L3_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.zoomed
  if L3_2 then
    L3_2 = L1_2.y
    L3_2 = L3_2 + 12
    L1_2.y = L3_2
  end
  L3_2 = L1_2.x
  L3_2 = L3_2 * L2_2
  L1_2.x = L3_2
  return L1_2
end

L10_1.get_speech_pos = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.put_to_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ui_scene
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.bars
  L4_2 = L4_2._container
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ui_scene
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.skill_icon
  L4_2 = L4_2.container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.bars
  L2_2 = L2_2._transform
  L2_2 = L2_2.ScaleX
  if L2_2 < 0 then
    L2_2 = A0_2.bars
    L2_2 = L2_2._transform
    L3_2 = A1_2.ui_scale
    L2_2.ScaleY = L3_2
    L2_2 = A0_2.bars
    L2_2 = L2_2._transform
    L3_2 = A1_2.ui_scale
    L3_2 = -L3_2
    L2_2.ScaleX = L3_2
  else
    L2_2 = A0_2.bars
    L2_2 = L2_2._transform
    L3_2 = A1_2.ui_scale
    L2_2.Scale = L3_2
  end
  L2_2 = A0_2.skeleton
  L3_2 = L2_2
  L2_2 = L2_2.update_color
  L4_2 = 0.01
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scale_x_updater
  L3_2 = L2_2
  L2_2 = L2_2.force
  L2_2(L3_2)
  L2_2 = A0_2.scale_y_updater
  L3_2 = L2_2
  L2_2 = L2_2.force
  L2_2(L3_2)
  L2_2 = A0_2.scale_x_updater
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scale_y_updater
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = 0
  L2_2(L3_2, L4_2)
end

L10_1.put_to_battle = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.update_position
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.pos_transform
  L1_2 = L1_2.TranslateX
  L2_2 = A0_2.pos_transform
  L2_2 = L2_2.TranslateY
  L3_2 = A0_2.bars
  L4_2 = L3_2
  L3_2 = L3_2.update_pos
  L5_2 = L1_2
  L6_2 = L2_2
  L8_2 = A0_2
  L7_2 = A0_2.get_hp_pos
  L7_2, L8_2 = L7_2(L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_skill_icon_pos
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.x
  L4_2 = L4_2 + L1_2
  L3_2.x = L4_2
  L4_2 = L3_2.y
  L4_2 = L4_2 + L2_2
  L3_2.y = L4_2
  L4_2 = A0_2.skill_icon
  L4_2 = L4_2.tm
  L4_2.Translate = L3_2
end

L10_1.update_position = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.is_dead
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.skeleton
  L3_2 = L2_2
  L2_2 = L2_2.calc_bounding_box
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.GlobalToLocal
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.PointInside
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L10_1.check_touch = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L10_1.show_hp_bar = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.skelet_name
  if L2_2 ~= A1_2 then
    L2_2 = A0_2.skeleton
    L3_2 = A0_2.skeleton
    L3_2 = L3_2.container
    L4_2 = L3_2
    L3_2 = L3_2.RemoveObject
    L5_2 = A0_2.skeleton
    L5_2 = L5_2.object
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.load_skeleton
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.skeleton = L3_2
    A0_2.skelet_name = A1_2
    L3_2 = A0_2.skeleton
    L3_2 = L3_2.container
    L4_2 = L2_2.container
    L4_2 = L4_2.Shader
    L3_2.Shader = L4_2
    L3_2 = A0_2.skeleton
    L4_2 = {}
    L3_2.colors_stack = L4_2
    L3_2 = A0_2.skeleton
    L4_2 = L2_2.colorize
    L3_2.colorize = L4_2
    L3_2 = A0_2.skeleton
    L4_2 = L2_2._colorize_ctr
    L3_2._colorize_ctr = L4_2
    L3_2 = A0_2.skeleton
    L4_2 = L2_2._colorize_pr
    L3_2._colorize_pr = L4_2
    L3_2 = A0_2.skeleton
    L4_2 = L2_2.update_color
    L3_2.update_color = L4_2
    L3_2 = A0_2.skeleton
    L4_2 = A0_2.model
    L5_2 = L4_2
    L4_2 = L4_2.get_skelet_scale
    L4_2 = L4_2(L5_2)
    L3_2.scale = L4_2
    L3_2 = A0_2.skeleton
    L3_2 = L3_2.transform
    L4_2 = A0_2.skeleton
    L4_2 = L4_2.scale
    L3_2.Scale = L4_2
  end
end

L10_1.use_skelet = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "destroy unit "
  L4_2 = A0_2.model
  L4_2 = L4_2.unit_id
  L2_2(L3_2, L4_2)
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.destroy
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.remove_unit
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.effects
  L3_2 = L2_2
  L2_2 = L2_2.destroy
  L2_2(L3_2)
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.controller
    if L2_2 then
      L2_2 = A0_2.skeleton
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.Clear
      L2_2(L3_2)
      L2_2 = A0_2.skeleton
      L2_2 = L2_2.controller
      L2_2.OnEvent = nil
      L2_2 = A0_2.skeleton
      L2_2.controller = nil
    end
  end
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.container
    if L2_2 then
      L2_2 = A0_2.skeleton
      L2_2 = L2_2.container
      L3_2 = L2_2
      L2_2 = L2_2.Clear
      L2_2(L3_2)
      L2_2 = A0_2.skeleton
      L2_2.container = nil
    end
  end
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.object
    if L2_2 then
      L2_2 = A0_2.skeleton
      L2_2 = L2_2.object
      L3_2 = L2_2
      L2_2 = L2_2.Clear
      L2_2(L3_2)
      L2_2 = A0_2.skeleton
      L2_2.object = nil
    end
  end
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.discard
    if L2_2 then
      L2_2 = A0_2.skeleton
      L3_2 = L2_2
      L2_2 = L2_2.discard
      L2_2(L3_2)
    end
  end
  L2_2 = {}
  A0_2.skeleton = L2_2
  L2_2 = A0_2.bars
  L2_2 = L2_2._container
  L3_2 = L2_2
  L2_2 = L2_2.RemoveFromScene
  L2_2(L3_2)
  L2_2 = A0_2.alpha_pr
  if L2_2 then
    L2_2 = A0_2.alpha_pr
    L2_2.OnEnd = nil
  end
  L2_2 = A0_2.highligt_pr
  if L2_2 then
    L2_2 = A0_2.highligt_pr
    L2_2.OnEnd = nil
  end
  L2_2 = A0_2.skill_icon
  if L2_2 then
    L2_2 = A0_2.skill_icon
    L2_2 = L2_2.pr
    if L2_2 then
      L2_2 = A0_2.skill_icon
      L2_2 = L2_2.pr
      L2_2.OnEnd = nil
    end
  end
end

L10_1.destroy = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.destroy
  L3_2 = nil
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.effects
  if L1_2 then
    L1_2 = A0_2.effects
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.model
  if L1_2 then
    L1_2 = A0_2.model
    L1_2.delegate = nil
    A0_2.model = nil
  end
  L1_2 = A0_2.object_container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
end

L10_1.discard = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = A1_2
  L6_2 = L0_1.iif
  L7_2 = A2_2
  L8_2 = 0
  L9_2 = 1
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
end

L10_1.start_animation = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.skeleton
  L2_2 = L1_2
  L1_2 = L1_2.stop_last_sound
  L1_2(L2_2)
end

L10_1.interrupt_sound = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.AddAnimation
  L5_2 = A1_2
  L6_2 = L0_1.iif
  L7_2 = A2_2
  L8_2 = 0
  L9_2 = 1
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
end

L10_1.add_animation = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = 0
  L4_2 = A0_2.z_speed
  if L4_2 then
    L4_2 = A2_2
    L5_2 = A0_2.model
    L5_2 = L5_2.frozen_model
    if L5_2 then
    else
      L4_2 = A2_2 or L4_2
      if not (0 < A2_2) or not A2_2 then
        L4_2 = 1
      end
    end
    L5_2 = A0_2.height
    L6_2 = A0_2.z_speed
    L6_2 = L6_2 * A1_2
    L6_2 = L6_2 * L4_2
    L5_2 = L5_2 + L6_2
    L6_2 = A0_2.z_speed
    L7_2 = L2_1.gravity
    L7_2 = L7_2 * A1_2
    L7_2 = L7_2 * L4_2
    L6_2 = L6_2 + L7_2
    A0_2.z_speed = L6_2
    if L5_2 < 0 then
      A0_2.z_speed = nil
      L5_2 = 0
    end
    A0_2.height = L5_2
  end
end

L10_1.update_v_position = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.is_dead
  if L2_2 then
    L2_2 = A0_2.bars
    L3_2 = L2_2
    L2_2 = L2_2.update_hp
    L4_2 = 0
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = A0_2.bars
    L3_2 = L2_2
    L2_2 = L2_2.update_hp
    L4_2 = A0_2.model
    L5_2 = L4_2
    L4_2 = L4_2.get_visible_hp
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2 / 100
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

L10_1.update_hp = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.container
  L2_2 = A0_2.colorize
  L2_2 = L2_2.Alpha
  L2_2 = 0 < L2_2
  L1_2.Enabled = L2_2
end

L10_1.update_shader_enable = L13_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.model
  L3_2 = L2_2.speeder
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = 1
  L5_2 = 1
  L6_2 = L2_2.buff_effects
  L6_2 = L6_2.frozen
  if L6_2 then
    L3_2 = 0
  else
    L6_2 = L2_2.frozen_model
    if L6_2 then
      L3_2 = 0
      L5_2 = 0
    else
      L6_2 = A0_2.battle
      L6_2 = L6_2.is_move_forward
      if L6_2 then
        L4_2 = 1
      end
    end
  end
  L6_2 = L2_2.animation_speed
  if not L6_2 then
    L6_2 = 1
  end
  L4_2 = L4_2 * L6_2
  L6_2 = A0_2.skeleton
  L7_2 = L6_2
  L6_2 = L6_2.set_speed
  L8_2 = L3_2 * L4_2
  L9_2 = A0_2.battle
  if L9_2 then
    L9_2 = A0_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.get_speedup
    L9_2 = L9_2(L10_2)
    if L9_2 then
      goto lbl_42
    end
  end
  L9_2 = 1
  ::lbl_42::
  L8_2 = L8_2 * L9_2
  L6_2(L7_2, L8_2)
  L6_2 = L10_1.baseclass
  L6_2 = L6_2.update
  L7_2 = A0_2
  L8_2 = A1_2 * L3_2
  L8_2 = L8_2 * L4_2
  L9_2 = A1_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.effects
  L7_2 = L6_2
  L6_2 = L6_2.update
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.process_fade
  L6_2(L7_2)
  L6_2 = A0_2.object_container
  L7_2 = A0_2.fade_u_obj
  L7_2 = L7_2.Value
  L7_2 = 0 < L7_2
  L6_2.Enabled = L7_2
  L6_2 = A0_2.skeleton
  L6_2 = L6_2.container
  if L6_2 then
    L6_2 = L13_1
    L7_2 = A0_2
    L6_2(L7_2)
  end
  L6_2 = A0_2.is_dead
  if L6_2 then
    L3_2 = 1
    L7_2 = A0_2
    L6_2 = A0_2.update_v_position
    L8_2 = A1_2
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_position
    L6_2(L7_2)
    L6_2 = A0_2.bars
    L7_2 = L6_2
    L6_2 = L6_2.update_hp
    L8_2 = 0
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A0_2.bars
    L7_2 = L6_2
    L6_2 = L6_2.dead
    L6_2(L7_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.update_hp
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.battle
  L6_2 = L6_2.active
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.do_update_position
    L8_2 = L3_2
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.get_runtime_scale
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = A0_2.scale_x_updater
  L8_2.value = L6_2
  L8_2 = A0_2.scale_y_updater
  L8_2.value = L7_2
  L9_2 = A0_2
  L8_2 = A0_2.update_v_position
  L10_2 = A1_2
  L11_2 = L3_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2.scale_x_updater
  L8_2 = L8_2.value
  L9_2 = A0_2.scale_x_updater
  L9_2 = L9_2.current
  L8_2 = L8_2 * L9_2
  if L8_2 < 0 then
    L8_2 = A0_2.scale_x_updater
    L9_2 = L8_2
    L8_2 = L8_2.force
    L8_2(L9_2)
  end
  L8_2 = A0_2.scale_x_updater
  L9_2 = L8_2
  L8_2 = L8_2.update
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.scale_y_updater
  L9_2 = L8_2
  L8_2 = L8_2.update
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.root
  L9_2 = A0_2.position
  L9_2 = L9_2.y
  L10_2 = A0_2.scale_y_updater
  L10_2 = L10_2.current
  L10_2 = L10_2 - 1
  L10_2 = L10_2 * 10
  L9_2 = L9_2 + L10_2
  L8_2.Order = L9_2
  L9_2 = A0_2
  L8_2 = A0_2.update_position
  L8_2(L9_2)
  L8_2 = battle
  L8_2 = L8_2.HeroContainer
  if L8_2 then
    L8_2 = A0_2.object_container
    L9_2 = L8_2
    L8_2 = L8_2.Update
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
    L8_2 = A0_2.busy_indicator
    if L8_2 then
      L8_2 = A0_2.object_container
      L8_2 = L8_2.IsReady
      if L8_2 then
        L8_2 = A0_2.busy_indicator
        L8_2 = L8_2.container
        L9_2 = L8_2
        L8_2 = L8_2.RemoveFromScene
        L8_2(L9_2)
        L8_2 = A0_2.busy_indicator
        L8_2 = L8_2.controller
        L9_2 = L8_2
        L8_2 = L8_2.Clear
        L8_2(L9_2)
        L8_2 = A0_2.busy_indicator
        L9_2 = L8_2
        L8_2 = L8_2.release
        L8_2(L9_2)
        A0_2.busy_indicator = nil
        L8_2 = A0_2.effects
        L9_2 = L8_2
        L8_2 = L8_2.update_parent
        L10_2 = A0_2.skeleton
        L8_2(L9_2, L10_2)
      end
    end
  end
end

L10_1.update = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.model
  L4_2 = L3_2.battle
  L4_2 = L4_2.tick
  L5_2 = A0_2.offline
  if not L5_2 then
    L5_2 = A0_2.tick
    if L5_2 ~= L4_2 then
      A0_2.tick = L4_2
      L5_2 = L3_2.position
      L6_2 = L3_2.velocity
      L7_2 = A0_2.position
      L8_2 = L5_2[1]
      L7_2.x = L8_2
      L7_2 = A0_2.position
      L8_2 = L5_2[2]
      L7_2.y = L8_2
      L7_2 = A0_2.velocity
      L8_2 = L6_2[1]
      L8_2 = L8_2 * A1_2
      L7_2.x = L8_2
      L7_2 = A0_2.velocity
      L8_2 = L6_2[2]
      L8_2 = L8_2 * A1_2
      L7_2.y = L8_2
  end
  else
    L5_2 = A0_2.position
    L6_2 = A0_2.position
    L6_2 = L6_2.x
    L7_2 = A0_2.velocity
    L7_2 = L7_2.x
    L7_2 = L7_2 * A2_2
    L6_2 = L6_2 + L7_2
    L5_2.x = L6_2
    L5_2 = A0_2.position
    L6_2 = A0_2.position
    L6_2 = L6_2.y
    L7_2 = A0_2.velocity
    L7_2 = L7_2.y
    L7_2 = L7_2 * A2_2
    L6_2 = L6_2 + L7_2
    L5_2.y = L6_2
  end
end

L10_1.do_update_position = L14_1

function L14_1(A0_2)
  local L1_2
end

L10_1.move = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.start_position
  L4_2 = 1 - A2_2
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.target_position
  L4_2 = L4_2 * A2_2
  L3_2 = L3_2 + L4_2
  A0_2.position = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_position
  L3_2(L4_2)
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A0_2
  L5_2 = A1_2 * 1.2
  L6_2 = A1_2 * 1.2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.move_out = L14_1
L14_1 = L0_1.class
L14_1 = L14_1()

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = Sandbox
  L5_2 = L5_2.Color
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.color = L5_2
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.unit = A1_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.skeleton
  L3_2 = L3_2.colors_stack
  L4_2 = A0_2.color
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.skeleton
  L3_2 = L2_2
  L2_2 = L2_2.update_color
  L4_2 = 0.05
  L2_2(L3_2, L4_2)
end

L14_1.apply = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.skeleton
  L1_2 = L1_2.colors_stack
  if L1_2 then
    L1_2 = L0_1.remove
    L2_2 = A0_2.unit
    L2_2 = L2_2.skeleton
    L2_2 = L2_2.colors_stack
    L3_2 = A0_2.color
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.unit
    L1_2 = L1_2.skeleton
    L2_2 = L1_2
    L1_2 = L1_2.update_color
    L3_2 = 0.5
    L1_2(L2_2, L3_2)
  end
end

L14_1.destroy = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = L14_1
  L2_2.color = L3_2
  L3_2 = "return shader_functions."
  L4_2 = A1_2
  L3_2 = L3_2 .. L4_2
  L4_2 = {}
  L4_2.shader_functions = L2_2
  L5_2 = assert
  L6_2 = load
  L7_2 = L3_2
  L8_2 = "shader_"
  L9_2 = tostring
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L9_2 = "t"
  L10_2 = L4_2
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = L5_2
  return L6_2()
end

L10_1.apply_shader = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = A1_2.scale
  if L3_2 then
    L3_2 = A1_2.scale
    L3_2 = L3_2[1]
    if L3_2 then
      goto lbl_10
    end
  end
  L3_2 = 1
  ::lbl_10::
  L2_2[1] = L3_2
  L3_2 = A1_2.scale
  if L3_2 then
    L3_2 = A1_2.scale
    L3_2 = L3_2[2]
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = 1
  ::lbl_19::
  L2_2[2] = L3_2
  L3_2 = nil
  L4_2 = A1_2.name
  if L4_2 ~= "empty" then
    L4_2 = A0_2.effects
    L5_2 = L4_2
    L4_2 = L4_2.add
    L6_2 = A1_2.def
    L7_2 = L2_2
    L8_2 = A1_2.external
    L9_2 = A1_2.need_owner_stack
    L10_2 = A1_2.type
    L11_2 = A1_2.reflection
    L12_2 = A1_2.loop_off
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L3_2 = L4_2
  end
  L4_2 = A1_2.unremovable_effect
  L3_2.unremovable_effect = L4_2
  if L3_2 then
    L4_2 = L3_2.count
    if L4_2 ~= 1 then
      goto lbl_76
    end
  end
  L4_2 = A1_2.def
  L4_2 = L4_2.shader
  if L4_2 then
    L4_2 = A1_2.def
    L4_2 = L4_2.shader
    if L4_2 ~= "" then
      L5_2 = A0_2
      L4_2 = A0_2.apply_shader
      L6_2 = A1_2.def
      L6_2 = L6_2.shader
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = A1_2.shader_finish
      if L5_2 then
        L6_2 = L4_2
        L5_2 = L4_2.apply
        L7_2 = A0_2
        L5_2(L6_2, L7_2)
        L5_2 = L0_1.call_delayed
        L6_2 = A0_2.battle
        L6_2 = L6_2.thread
        L7_2 = 0.05
        L8_2 = L4_2.destroy
        L9_2 = L4_2
        L5_2(L6_2, L7_2, L8_2, L9_2)
      else
        L6_2 = L4_2
        L5_2 = L4_2.apply
        L7_2 = A0_2
        L5_2(L6_2, L7_2)
      end
      if L3_2 then
        L3_2.shader = L4_2
      else
        L3_2 = L4_2
      end
    end
  end
  ::lbl_76::
  return L3_2
end

L10_1.play_effect = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.start_animation
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.animated_busy_indicator
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L10_1.do_action = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.busy_indicator
  if L2_2 then
    if A1_2 == "Move" or A1_2 == "Death" or A1_2 == "Cheer" then
      L2_2 = A0_2.busy_indicator
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.StartAnimation
      L4_2 = A1_2
      L5_2 = L0_1.iif
      L6_2 = A1_2 ~= "Death"
      L7_2 = 0
      L8_2 = 1
      L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
      A0_2.busy_indicator_action = A1_2
    else
      if A1_2 ~= "ult" then
        L2_2 = string
        L2_2 = L2_2.find
        L3_2 = A1_2
        L4_2 = "atk"
        L2_2 = L2_2(L3_2, L4_2)
        if not L2_2 then
          goto lbl_48
        end
      end
      L2_2 = A0_2.busy_indicator
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.StartAnimation
      L4_2 = "Attack"
      L5_2 = 1
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = A0_2.busy_indicator
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.AddAnimation
      L4_2 = "Idle"
      L5_2 = 0
      L2_2(L3_2, L4_2, L5_2)
      A0_2.busy_indicator_action = "Idle"
      goto lbl_58
      ::lbl_48::
      L2_2 = A0_2.busy_indicator_action
      if L2_2 ~= "Idle" then
        L2_2 = A0_2.busy_indicator
        L2_2 = L2_2.controller
        L3_2 = L2_2
        L2_2 = L2_2.StartAnimation
        L4_2 = "Idle"
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
        A0_2.busy_indicator_action = "Idle"
      end
    end
  end
  ::lbl_58::
end

L10_1.animated_busy_indicator = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.is_dead
  if L1_2 then
    return
  end
  A0_2.is_dead = true
  L1_2 = battle
  L1_2 = L1_2.HeroContainer
  if L1_2 then
    L1_2 = A0_2.object_container
    L2_2 = L1_2
    L1_2 = L1_2.ResetBusy
    L1_2(L2_2)
  end
  L1_2 = A0_2.model
  L2_2 = L1_2.action_duration
  L3_2 = L1_2.is_summoned
  if L3_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_22
    end
  end
  L3_2 = 2
  ::lbl_22::
  L4_2 = L1_2.is_death_with_effect
  if L4_2 then
    L3_2 = 0
  end
  L4_2 = L2_2 + L3_2
  if L4_2 <= 0 then
    L5_2 = A0_2
    L4_2 = A0_2.destroy
    L6_2 = A0_2.battle
    L4_2(L5_2, L6_2)
  else
    L4_2 = L1_2.is_disapear_when_die
    if not L4_2 then
      L4_2 = L1_2.is_disapear_when_die
      if nil ~= L4_2 then
        goto lbl_43
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.start_with_delay
    L6_2 = L2_2 + L3_2
    
    function L7_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.disapear
      L2_3 = A0_2.thread
      L0_3(L1_3, L2_3)
    end
    
    L4_2(L5_2, L6_2, L7_2)
  end
  ::lbl_43::
  L4_2 = A0_2.model
  L4_2 = L4_2.money
  if L4_2 and 0 < L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.drop_money
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L10_1.on_dead = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.alpha_ctr
  L3_2 = A0_2.cm
  L3_2 = L3_2.Alpha
  L2_2.Begin = L3_2
  L2_2 = A0_2.alpha_ctr
  L3_2 = A1_2.alpha
  L2_2.End = L3_2
  L2_2 = A0_2.alpha_pr
  L3_2 = A1_2.time
  L2_2.Time = L3_2
  L2_2 = A0_2.alpha_pr
  L3_2 = L2_2
  L2_2 = L2_2.Stop
  L2_2(L3_2)
  L2_2 = A0_2.alpha_pr
  L3_2 = L2_2
  L2_2 = L2_2.Start
  L2_2(L3_2)
  L2_2 = A1_2.thread
  if not L2_2 then
    L2_2 = A0_2.thread
  end
  L4_2 = L2_2
  L3_2 = L2_2.AddThread
  L5_2 = A0_2.alpha_pr
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.end_function
  if L3_2 then
    L3_2 = A0_2.alpha_pr
    L4_2 = A1_2.end_function
    L3_2.OnEnd = L4_2
  end
end

L10_1.make_visible = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.make_visible
  L4_2 = {}
  L4_2.alpha = 0
  L4_2.time = 0.5
  L4_2.thread = A1_2
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.destroy
    L2_3 = A0_2.battle
    L0_3(L1_3, L2_3)
  end
  
  L4_2.end_function = L5_2
  L2_2(L3_2, L4_2)
end

L10_1.disapear = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.str
  L3_2 = tonumber
  L4_2 = A1_2.str
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L7_1.int_to_string
    L4_2 = A1_2.str
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
    L3_2 = A1_2.field
    if L3_2 ~= "cure" then
      L3_2 = A1_2.field
      if L3_2 ~= "energy" then
        goto lbl_20
      end
    end
    L3_2 = "+"
    L4_2 = L2_2
    L2_2 = L3_2 .. L4_2
  end
  ::lbl_20::
  L3_2 = nil
  L4_2 = A1_2.field
  if L4_2 then
    L4_2 = L8_1.format_unit_popup
    L5_2 = A1_2.my_hero
    if not L5_2 then
      L5_2 = A0_2.model
      L6_2 = L5_2
      L5_2 = L5_2.is_player
      L5_2 = L5_2(L6_2)
    end
    L6_2 = A1_2.bonus_atk
    if L6_2 then
      L6_2 = "bonus_"
      L7_2 = A1_2.field
      L6_2 = L6_2 .. L7_2
      if L6_2 then
        goto lbl_40
      end
    end
    L6_2 = A1_2.field
    ::lbl_40::
    L7_2 = L2_2
    L8_2 = A1_2.def_ult
    if not L8_2 then
      L8_2 = A1_2.bCrit
    end
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L3_2 = L4_2
  end
  L4_2 = A1_2.pause
  L5_2 = A0_2._prev_popup_time
  if L5_2 then
    L5_2 = A0_2._prev_popup_time
    L6_2 = A0_2.model
    L6_2 = L6_2.battle
    L6_2 = L6_2.tick
    if L5_2 == L6_2 then
      goto lbl_59
    end
  end
  A0_2._popup_pause = 0
  goto lbl_62
  ::lbl_59::
  L5_2 = A0_2._popup_pause
  L5_2 = L5_2 + 0.2
  A0_2._popup_pause = L5_2
  ::lbl_62::
  if not L4_2 then
    L4_2 = A0_2._popup_pause
  end
  L5_2 = A0_2.model
  L5_2 = L5_2.battle
  L5_2 = L5_2.tick
  A0_2._prev_popup_time = L5_2
  L5_2 = A0_2.battle
  L5_2 = L5_2.popups
  L6_2 = L5_2
  L5_2 = L5_2.add_popup
  L7_2 = L3_2 or L7_2
  if not L3_2 then
    L7_2 = A1_2.str
  end
  L8_2 = L2_1
  L9_2 = L8_2
  L8_2 = L8_2.transform_world
  L10_2 = A0_2.model
  L10_2 = L10_2.position
  L11_2 = 120
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = 100
  L10_2 = A1_2.color
  L11_2 = L4_2
  L12_2 = A1_2.on_end
  L13_2 = A1_2.big_size
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end

L10_1.add_popup = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.add_popup
  L4_2 = {}
  L5_2 = tostring
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = A1_2
  L6_2, L7_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2.icon_gold
  L5_2 = L5_2 .. L6_2
  L4_2.str = L5_2
  L4_2.pause = 0.5
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2.battle
    L2_3 = L1_3
    L1_3 = L1_3.add_gold
    L3_3 = A1_2
    L4_3 = A0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L4_2.on_end = L5_2
  L2_2(L3_2, L4_2)
end

L10_1.drop_money = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = L2_1.gravity
  L2_2 = -L2_2
  L2_2 = A1_2 * L2_2
  L2_2 = L2_2 * 0.5
  A0_2.z_speed = L2_2
end

L10_1.knock_up = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.controller
  if L2_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.SetTime
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L10_1.set_action_elapsed = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.start_with_delay
  L4_2 = A1_2
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.do_action
    L2_3 = "Cheer"
    L3_3 = true
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.cheer = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.fade_u_obj
  L2_2.Value = A1_2
  L2_2 = A0_2.fade_u_sk
  L2_2.Value = A1_2
end

L10_1.apply_fade_value = L15_1

function L15_1(A0_2)
  local L1_2
  A0_2._freezed = true
end

L10_1.freeze = L15_1

function L15_1(A0_2)
  local L1_2
  A0_2._freezed = false
end

L10_1.unfreeze = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.need_fade_unit
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = 1
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = 0
  ::lbl_11::
  L2_2 = A0_2._freezed
  if L2_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.fader
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L10_1.process_fade = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.highligt_ctr
  L2_2 = A0_2.highligt
  L2_2 = L2_2.Value
  L1_2.Begin = L2_2
  L1_2 = A0_2.highligt_ctr
  L1_2.End = 0.2
  L1_2 = A0_2.highligt_pr
  L1_2.Time = 0.05
  L1_2 = A0_2.highligt_pr
  L2_2 = L1_2
  L1_2 = L1_2.Stop
  L1_2(L2_2)
  L1_2 = A0_2.highligt_pr
  L2_2 = L1_2
  L1_2 = L1_2.Start
  L1_2(L2_2)
  L1_2 = A0_2.highligt_pr
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L0_1.call_delayed
    L1_3 = A0_2.battle
    L1_3 = L1_3.thread
    L2_3 = 0.05
    
    function L3_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_2.highligt_ctr
      L1_4 = A0_2.highligt
      L1_4 = L1_4.Value
      L0_4.Begin = L1_4
      L0_4 = A0_2.highligt_ctr
      L0_4.End = 0
      L0_4 = A0_2.highligt_pr
      L0_4.Time = 0.1
      L0_4 = A0_2.highligt_pr
      L0_4.OnEnd = nil
      L0_4 = A0_2.highligt_pr
      L1_4 = L0_4
      L0_4 = L0_4.Stop
      L0_4(L1_4)
      L0_4 = A0_2.highligt_pr
      L1_4 = L0_4
      L0_4 = L0_4.Start
      L0_4(L1_4)
      L0_4 = A0_2.battle
      L0_4 = L0_4.thread
      L1_4 = L0_4
      L0_4 = L0_4.AddThread
      L2_4 = A0_2.highligt_pr
      L0_4(L1_4, L2_4)
    end
    
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L1_2.OnEnd = L2_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.highligt_pr
  L1_2(L2_2, L3_2)
end

L10_1.do_highligt = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.skill_icon
  L3_2 = L3_2.tm
  L3_2.Scale = 1
  if not A2_2 then
    L3_2 = L1_1.skill_slots
    L3_2 = L3_2.by_id
    L4_2 = A0_2.model
    L4_2 = L4_2.def
    L4_2 = L4_2.id
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.groups
    L4_2 = L3_2.by_skill_id
    L4_2 = L4_2[A1_2]
    A2_2 = L4_2.icon
  end
  L3_2 = L5_1.get_skill_icon
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.Width
  L5_2 = L3_2.Height
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.skill_mask
  L8_2 = L3_2
  L7_2 = L3_2.SetSize
  L9_2 = L6_2.Width
  L10_2 = L6_2.Height
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = {}
  L8_2 = L4_2 / 2
  L9_2 = L5_2 / 2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L3_2.Hotspot = L7_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.sprite
  L7_2.Image = L3_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.sprite
  L7_2.Mask = L6_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.frame
  L8_2 = images
  L8_2 = L8_2.battle
  L8_2 = L8_2.skill_frame
  L7_2.Image = L8_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.frame
  L8_2 = L5_1.rank_to_color
  L9_2 = A0_2.model
  L9_2 = L9_2.rank
  L8_2 = L8_2(L9_2)
  L7_2.Color = L8_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.ctr
  L8_2 = A0_2.skill_icon
  L8_2 = L8_2.cm
  L8_2 = L8_2.Alpha
  L7_2.Begin = L8_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.ctr
  L7_2.End = 1
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  L7_2.Time = 0.2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  L8_2 = L7_2
  L7_2 = L7_2.Stop
  L7_2(L8_2)
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  L8_2 = L7_2
  L7_2 = L7_2.Start
  L7_2(L8_2)
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L0_1.call_delayed
    L1_3 = A0_2.battle
    L1_3 = L1_3.thread
    L2_3 = 0.7
    
    function L3_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.ctr
      L1_4 = A0_2.skill_icon
      L1_4 = L1_4.cm
      L1_4 = L1_4.Alpha
      L0_4.Begin = L1_4
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.ctr
      L0_4.End = 0
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L0_4.Time = 0.2
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L0_4.OnEnd = nil
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L1_4 = L0_4
      L0_4 = L0_4.Stop
      L0_4(L1_4)
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L1_4 = L0_4
      L0_4 = L0_4.Start
      L0_4(L1_4)
      L0_4 = A0_2.battle
      L0_4 = L0_4.thread
      L1_4 = L0_4
      L0_4 = L0_4.AddThread
      L2_4 = A0_2.skill_icon
      L2_4 = L2_4.pr
      L0_4(L1_4, L2_4)
    end
    
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2.OnEnd = L8_2
  L7_2 = A0_2.battle
  L7_2 = L7_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = A0_2.skill_icon
  L9_2 = L9_2.pr
  L7_2(L8_2, L9_2)
end

L10_1.show_skill = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = L1_1.relics
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  return L2_2
end

L10_1.get_relic_def = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.skill_icon
  L2_2 = L2_2.tm
  L2_2.Scale = 1
  L3_2 = A0_2
  L2_2 = A0_2.get_relic_def
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = L5_1.get_relic_icon
  L4_2 = L2_2.skill
  L4_2 = L4_2.icon
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.Width
  L5_2 = L3_2.Height
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.relic_mask
  L8_2 = L3_2
  L7_2 = L3_2.SetSize
  L9_2 = L6_2.Width
  L10_2 = L6_2.Height
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = {}
  L8_2 = L4_2 / 2
  L9_2 = L5_2 / 2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L3_2.Hotspot = L7_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.sprite
  L7_2.Image = L3_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.sprite
  L7_2.Mask = L6_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.frame
  L8_2 = images
  L8_2 = L8_2.battle
  L8_2 = L8_2.relic_frame
  L7_2.Image = L8_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.frame
  L8_2 = L5_1.quality_to_color
  L9_2 = L2_2.quality
  L8_2 = L8_2(L9_2)
  L7_2.Color = L8_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.ctr
  L8_2 = A0_2.skill_icon
  L8_2 = L8_2.cm
  L8_2 = L8_2.Alpha
  L7_2.Begin = L8_2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.ctr
  L7_2.End = 1
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  L7_2.Time = 0.2
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  L8_2 = L7_2
  L7_2 = L7_2.Stop
  L7_2(L8_2)
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  L8_2 = L7_2
  L7_2 = L7_2.Start
  L7_2(L8_2)
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L0_1.call_delayed
    L1_3 = A0_2.battle
    L1_3 = L1_3.thread
    L2_3 = 0.7
    
    function L3_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.ctr
      L1_4 = A0_2.skill_icon
      L1_4 = L1_4.cm
      L1_4 = L1_4.Alpha
      L0_4.Begin = L1_4
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.ctr
      L0_4.End = 0
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L0_4.Time = 0.2
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L0_4.OnEnd = nil
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L1_4 = L0_4
      L0_4 = L0_4.Stop
      L0_4(L1_4)
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L1_4 = L0_4
      L0_4 = L0_4.Start
      L0_4(L1_4)
      L0_4 = A0_2.battle
      L0_4 = L0_4.thread
      L1_4 = L0_4
      L0_4 = L0_4.AddThread
      L2_4 = A0_2.skill_icon
      L2_4 = L2_4.pr
      L0_4(L1_4, L2_4)
    end
    
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2.OnEnd = L8_2
  L7_2 = A0_2.battle
  L7_2 = L7_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = A0_2.skill_icon
  L9_2 = L9_2.pr
  L7_2(L8_2, L9_2)
end

L10_1.show_relic = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.skill_icon
  L1_2 = L1_2.tm
  L1_2.Scale = 1
  L1_2 = L5_1.get_skill_icon
  L2_2 = "resonance_"
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L4_2 = "_icon"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.Width
  L3_2 = L1_2.Height
  L4_2 = images
  L4_2 = L4_2.battle
  L4_2 = L4_2.skill_mask
  L6_2 = L1_2
  L5_2 = L1_2.SetSize
  L7_2 = L4_2.Width
  L8_2 = L4_2.Height
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = L2_2 / 2
  L7_2 = L3_2 / 2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L1_2.Hotspot = L5_2
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.sprite
  L5_2.Image = L1_2
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.sprite
  L5_2.Mask = L4_2
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.frame
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.resonance_frame
  L5_2.Image = L6_2
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.frame
  L5_2.Color = "#ffffff"
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.ctr
  L6_2 = A0_2.skill_icon
  L6_2 = L6_2.cm
  L6_2 = L6_2.Alpha
  L5_2.Begin = L6_2
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.ctr
  L5_2.End = 1
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.pr
  L5_2.Time = 0.2
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.pr
  L6_2 = L5_2
  L5_2 = L5_2.Stop
  L5_2(L6_2)
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.pr
  L6_2 = L5_2
  L5_2 = L5_2.Start
  L5_2(L6_2)
  L5_2 = A0_2.skill_icon
  L5_2 = L5_2.pr
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L0_1.call_delayed
    L1_3 = A0_2.battle
    L1_3 = L1_3.thread
    L2_3 = 0.7
    
    function L3_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.ctr
      L1_4 = A0_2.skill_icon
      L1_4 = L1_4.cm
      L1_4 = L1_4.Alpha
      L0_4.Begin = L1_4
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.ctr
      L0_4.End = 0
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L0_4.Time = 0.2
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L0_4.OnEnd = nil
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L1_4 = L0_4
      L0_4 = L0_4.Stop
      L0_4(L1_4)
      L0_4 = A0_2.skill_icon
      L0_4 = L0_4.pr
      L1_4 = L0_4
      L0_4 = L0_4.Start
      L0_4(L1_4)
      L0_4 = A0_2.battle
      L0_4 = L0_4.thread
      L1_4 = L0_4
      L0_4 = L0_4.AddThread
      L2_4 = A0_2.skill_icon
      L2_4 = L2_4.pr
      L0_4(L1_4, L2_4)
    end
    
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L5_2.OnEnd = L6_2
  L5_2 = A0_2.battle
  L5_2 = L5_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = A0_2.skill_icon
  L7_2 = L7_2.pr
  L5_2(L6_2, L7_2)
end

L10_1.show_resonance = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.update_relic
  L3_2 = A0_2.model
  L1_2(L2_2, L3_2)
end

L10_1.update_relic = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.update_hp_info
  L3_2 = A0_2.model
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.battle
  L1_2 = L1_2.ui
  L2_2 = L1_2
  L1_2 = L1_2.on_update_hp_info
  L3_2 = A0_2.model
  L1_2(L2_2, L3_2)
end

L10_1.update_hp_info = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = require
  L2_2 = "utils.animation"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.play_skeleton_animation
  L3_2 = {}
  L3_2.skelet = "/images/animations/hero_loading.nxa"
  L3_2.scale = 0.15
  L4_2 = {}
  L5_2 = "Idle"
  L4_2[1] = L5_2
  L3_2.play = L4_2
  L4_2 = A0_2.thread
  if not L4_2 then
    L4_2 = application
    L4_2 = L4_2.thread
  end
  L3_2.thread = L4_2
  L3_2.dnt_remove = true
  L2_2 = L2_2(L3_2)
  A0_2.busy_indicator = L2_2
  A0_2.busy_indicator_action = "Idle"
  L3_2 = L10_1.attach_load_bar
  L4_2 = L2_2
  L5_2 = A0_2.thread
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.container
  return L3_2
end

L10_1.create_busy = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.object
  L3_2 = L2_2
  L2_2 = L2_2.GetSlot
  L4_2 = "effects_centre"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = require
    L4_2 = "utils.animation"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.play_skeleton_animation
    L5_2 = {}
    L5_2.skelet = "/images/animations/hero_load_bar.nxa"
    L6_2 = {}
    L7_2 = "Loop"
    L6_2[1] = L7_2
    L5_2.play = L6_2
    L6_2 = A1_2 or L6_2
    if not A1_2 then
      L6_2 = application
      L6_2 = L6_2.thread
    end
    L5_2.thread = L6_2
    L5_2.dnt_remove = true
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.object
    L6_2 = L5_2
    L5_2 = L5_2.SetAttachement
    L7_2 = "effects_centre"
    L8_2 = L4_2.container
    L5_2(L6_2, L7_2, L8_2)
  end
end

L10_1.attach_load_bar = L15_1
return L10_1
