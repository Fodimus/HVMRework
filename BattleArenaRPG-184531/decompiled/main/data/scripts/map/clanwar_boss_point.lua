local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.game_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L4_1.create_delayed_container
  L2_2 = {}
  L3_2 = {}
  L4_2 = 0
  L5_2 = -17
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.pos = L3_2
  L2_2.scale = 0.5
  L1_2 = L1_2(L2_2)
  A0_2.object_ctr = L1_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2.object_ctr
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._container
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.need_show_final_boss
  L2_2 = L2_2(L3_2)
  L1_2.Visible = L2_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.def
  L2_2 = L2_2.boss_config
  L3_2 = L2_2.unit_def
  L3_2 = L3_2.skelet
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.get_animations_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.scale
  L4_2 = L4_2 * 1.7
  L5_2 = L2_1.load_skeleton_animation
  L6_2 = {}
  L6_2.skelet = L3_2
  L6_2.scale = L4_2
  L6_2.shared = true
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.object_ctr
  L7_2 = L6_2
  L6_2 = L6_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.ScaleX
  L7_2 = -L7_2
  L6_2.ScaleX = L7_2
  L7_2 = {}
  L8_2 = 100
  L9_2 = 160
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.Translate = L7_2
  L7_2 = A0_2.map
  L7_2 = L7_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = L5_2.controller
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_start_animations
  L7_2 = L7_2(L8_2)
  L8_2 = L5_2.controller
  L9_2 = L8_2
  L8_2 = L8_2.StartAnimation
  L10_2 = L7_2[1]
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2.object_ctr
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L5_2.container
  L8_2(L9_2, L10_2)
  A0_2._skeleton = L5_2
  L8_2 = A0_2._skeleton
  L8_2 = L8_2.data
  L9_2 = L8_2
  L8_2 = L8_2.GetSlotImage
  L10_2 = "Neck_2"
  L8_2 = L8_2(L9_2, L10_2)
  A0_2._image = L8_2
  L8_2 = A0_2._container_select
  L9_2 = L8_2
  L8_2 = L8_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2.ScaleX
  L9_2 = -L9_2
  L8_2.ScaleX = L9_2
end

L5_1.load_visual = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.update_visual = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.update = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = TRSTR
  L2_2 = L2_2["hero.15002.name"]
  return L2_2
end

L5_1.get_name = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.map
  L1_2 = L1_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.on_final_boss_clicked
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L5_1.on_click = L6_1

function L6_1(A0_2, A1_2)
end

L5_1.update_animation = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.get_zone_model
  L3_2 = A0_2._def
  L3_2 = L3_2.id
  return L1_2(L2_2, L3_2)
end

L5_1.get_model = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = "Idle_2"
  L1_2[1] = L2_2
  return L1_2
end

L5_1.get_start_animations = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.add_label
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.lbl_bg
  L1_2.Visible = false
  L1_2 = A0_2._label
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  A0_2._lbl_color = L1_2
end

L5_1.add_label = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
end

L5_1.fix_selection_scale = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.build_outline
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._container_select
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.TranslateX
  L2_2 = -1 * L2_2
  L2_2 = L2_2 + 100
  L1_2.TranslateX = L2_2
  L2_2 = L1_2.TranslateY
  L2_2 = L2_2 + 160
  L1_2.TranslateY = L2_2
end

L5_1.build_outline = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L5_1.skip_full_anim = L6_1
return L5_1
