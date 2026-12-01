local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.engine"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = 1
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = require
  L1_2 = "battle.resources_loader"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2.preload_animation
  L2_2 = L1_2
  L3_2 = "/images/animations/select_target_circle.nxa"
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = "/images/animations/select_target_arrow.nxa"
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = "/images/animations/select_target_runway.nxa"
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = "/images/animations/select_target_range.nxa"
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = "/images/animations/select_target_hl.nxa"
  L2_2(L3_2)
end

L7_1.preload_resources = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A0_2.battle = A1_2
  A0_2.owner = A2_2
  L4_2 = A2_2
  L3_2 = A2_2.get_manual_skill_select_type
  L3_2 = L3_2(L4_2)
  A0_2.select_type = L3_2
  A0_2.activated = false
  A0_2.activate_time = 0
  L3_2 = "/images/animations/select_target_circle.nxa"
  L4_2 = "Loop_"
  L6_2 = A0_2
  L5_2 = A0_2.get_color
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L5_2 = A0_2.select_type
  L6_2 = L5_1.skill_target_select_type
  L6_2 = L6_2.direction
  if L5_2 == L6_2 then
    L5_2 = A0_2.owner
    L5_2 = L5_2.manual_skill
    L6_2 = L5_2
    L5_2 = L5_2.get_manual_range
    L5_2 = L5_2(L6_2)
    if L5_2 < 800 then
      L3_2 = "/images/animations/select_target_arrow.nxa"
    else
      L3_2 = "/images/animations/select_target_runway.nxa"
    end
    L4_2 = "Arrow_R"
  else
    L5_2 = A0_2.select_type
    L6_2 = L5_1.skill_target_select_type
    L6_2 = L6_2.area
    if L5_2 ~= L6_2 then
      L5_2 = A0_2.select_type
      L6_2 = L5_1.skill_target_select_type
      L6_2 = L6_2.aoe_area
      if L5_2 ~= L6_2 then
        goto lbl_44
      end
    end
    L5_2 = "LoopSize_"
    L7_2 = A0_2
    L6_2 = A0_2.get_color
    L6_2 = L6_2(L7_2)
    L4_2 = L5_2 .. L6_2
    goto lbl_50
    ::lbl_44::
    L5_2 = A0_2.select_type
    L6_2 = L5_1.skill_target_select_type
    L6_2 = L6_2.none
    if L5_2 == L6_2 then
      L3_2 = nil
    end
  end
  ::lbl_50::
  A0_2.need_range = true
  L5_2 = 0.5
  L6_2 = 1
  L7_2 = Sandbox
  L7_2 = L7_2.ColorModificator
  L7_2 = L7_2()
  L8_2 = Sandbox
  L8_2 = L8_2.ColorModificator
  L8_2 = L8_2()
  L9_2 = Sandbox
  L9_2 = L9_2.ColorModificator
  L9_2 = L9_2()
  L10_2 = Sandbox
  L10_2 = L10_2.ColorModificator
  L10_2 = L10_2()
  L11_2 = L2_1.updater
  L12_2 = L7_2
  L13_2 = "Alpha"
  L14_2 = 2
  L15_2 = 0
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  A0_2.fade_center = L11_2
  L11_2 = L2_1.updater
  L12_2 = L8_2
  L13_2 = "Alpha"
  L14_2 = 2
  L15_2 = 0
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  A0_2.fade_left = L11_2
  L11_2 = L2_1.updater
  L12_2 = L9_2
  L13_2 = "Alpha"
  L14_2 = 2
  L15_2 = 0
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  A0_2.fade_right = L11_2
  L11_2 = A0_2.fade_center
  L12_2 = L11_2
  L11_2 = L11_2.force
  L11_2(L12_2)
  L11_2 = A0_2.fade_left
  L12_2 = L11_2
  L11_2 = L11_2.force
  L11_2(L12_2)
  L11_2 = A0_2.fade_right
  L12_2 = L11_2
  L11_2 = L11_2.force
  L11_2(L12_2)
  L11_2 = L2_1.updater
  L12_2 = L10_2
  L13_2 = "Alpha"
  L14_2 = 2
  L15_2 = 0
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  A0_2.active_fade = L11_2
  L11_2 = A0_2.active_fade
  L12_2 = L11_2
  L11_2 = L11_2.force
  L11_2(L12_2)
  A0_2.active = false
  if L3_2 then
    L11_2 = L1_1.load_skeleton_animation
    L12_2 = {}
    L12_2.skelet = L3_2
    L13_2 = L5_2 * L6_2
    L12_2.scale = L13_2
    L12_2.mix = 0
    L11_2 = L11_2(L12_2)
    A0_2.effect = L11_2
    L11_2 = A0_2.effect
    L11_2.anim_name = L4_2
    L11_2 = A0_2.effect
    L11_2 = L11_2.controller
    L12_2 = L11_2
    L11_2 = L11_2.StartAnimation
    L13_2 = L4_2
    L14_2 = 0
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = A0_2.select_type
    L12_2 = L5_1.skill_target_select_type
    L12_2 = L12_2.direction
    if L11_2 == L12_2 then
      L11_2 = A0_2.effect
      L11_2 = L11_2.transform
      L12_2 = L3_1
      L13_2 = L12_2
      L12_2 = L12_2.transform_world
      L14_2 = A2_2.position
      L15_2 = 0
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2.Translate = L12_2
    end
    L11_2 = A0_2.effect
    L11_2 = L11_2.container
    L12_2 = L11_2
    L11_2 = L11_2.SetColorModificator
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L11_2 = A0_2.select_type
  L12_2 = L5_1.skill_target_select_type
  L12_2 = L12_2.area
  if L11_2 ~= L12_2 then
    L11_2 = A0_2.select_type
    L12_2 = L5_1.skill_target_select_type
    L12_2 = L12_2.aoe_area
    if L11_2 ~= L12_2 then
      goto lbl_154
    end
  end
  L12_2 = A0_2
  L11_2 = A0_2.build_circle
  L11_2(L12_2)
  ::lbl_154::
  L11_2 = A0_2.need_range
  if L11_2 then
    L11_2 = L1_1.load_skeleton_animation
    L12_2 = {}
    L12_2.skelet = "/images/animations/select_target_range.nxa"
    L13_2 = L5_2 * L6_2
    L12_2.scale = L13_2
    L12_2.mix = 0
    L11_2 = L11_2(L12_2)
    A0_2.range_left = L11_2
    L11_2 = A0_2.range_left
    L11_2 = L11_2.transform
    L12_2 = A0_2.range_left
    L12_2 = L12_2.transform
    L12_2 = L12_2.Scale
    L12_2 = -L12_2
    L11_2.ScaleX = L12_2
    L11_2 = A0_2.range_left
    L11_2 = L11_2.controller
    L12_2 = L11_2
    L11_2 = L11_2.StartAnimation
    L13_2 = "Loop"
    L14_2 = 0
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = A0_2.range_left
    L11_2 = L11_2.container
    L12_2 = L11_2
    L11_2 = L11_2.SetColorModificator
    L13_2 = L8_2
    L11_2(L12_2, L13_2)
    L11_2 = L1_1.load_skeleton_animation
    L12_2 = {}
    L12_2.skelet = "/images/animations/select_target_range.nxa"
    L13_2 = L5_2 * L6_2
    L12_2.scale = L13_2
    L12_2.mix = 0
    L11_2 = L11_2(L12_2)
    A0_2.range_right = L11_2
    L11_2 = A0_2.range_right
    L11_2 = L11_2.controller
    L12_2 = L11_2
    L11_2 = L11_2.StartAnimation
    L13_2 = "Loop"
    L14_2 = 0
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = A0_2.range_right
    L11_2 = L11_2.container
    L12_2 = L11_2
    L11_2 = L11_2.SetColorModificator
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
    L11_2 = L1_1.load_skeleton_animation
    L12_2 = {}
    L12_2.skelet = "/images/animations/select_target_hl.nxa"
    L13_2 = L5_2 * L6_2
    L12_2.scale = L13_2
    L12_2.mix = 0
    L11_2 = L11_2(L12_2)
    A0_2.range_center = L11_2
    L11_2 = A0_2.range_center
    L11_2 = L11_2.controller
    L12_2 = L11_2
    L11_2 = L11_2.StartAnimation
    L13_2 = "Loop"
    L14_2 = 0
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = A0_2.range_center
    L11_2 = L11_2.container
    L12_2 = L11_2
    L11_2 = L11_2.SetColorModificator
    L13_2 = L7_2
    L11_2(L12_2, L13_2)
  end
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = "Red"
  L2_2 = A0_2.owner
  L2_2 = L2_2.manual_skill
  L2_2 = L2_2.def
  L2_2 = L2_2.target_select_visual
  if L2_2 then
    L3_2 = L5_1.skill_target_select_visual
    L3_2 = L3_2.heal
    if L2_2 == L3_2 then
      L1_2 = "Green"
    else
      L3_2 = L5_1.skill_target_select_visual
      L3_2 = L3_2.teleport
      if L2_2 == L3_2 then
        L1_2 = "Blue"
      else
        L3_2 = L5_1.skill_target_select_visual
        L3_2 = L3_2.exchange
        if L2_2 == L3_2 then
          L1_2 = "Yellow"
        end
      end
    end
  end
  return L1_2
end

L7_1.get_color = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.effect
  L2_2 = L1_2
  L1_2 = L1_2.get_attachment_image
  L3_2 = "CircleFill1"
  L4_2 = "PNG/0008_1"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = {}
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Sprite
  L5_2 = L5_2()
  L4_2.Image = L1_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.spr1 = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Sprite
  L5_2 = L5_2()
  L4_2.Image = L1_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.spr2 = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = battle
  L5_2 = L5_2.CircleDraw
  L5_2 = L5_2()
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.target_circle_line
  L4_2.Image = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.circle = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L2_2.spr1_ctr = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L2_2.spr2_ctr = L3_2
  A0_2._circle = L2_2
  L2_2 = A0_2._circle
  L2_2 = L2_2.spr1_ctr
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._circle
  L4_2 = L4_2.spr1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._circle
  L2_2 = L2_2.spr2_ctr
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._circle
  L4_2 = L4_2.spr2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.owner
  L2_2 = L2_2.manual_skill
  L2_2 = L2_2.def
  L2_2 = L2_2.target_select_radius
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.set_area_r
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.set_area_r
    L5_2 = 128
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.effect
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.SetAttachement
  L5_2 = "CircleBorder"
  L6_2 = A0_2._circle
  L6_2 = L6_2.circle
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.effect
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.SetAttachement
  L5_2 = "CircleFill1"
  L6_2 = A0_2._circle
  L6_2 = L6_2.spr1_ctr
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.effect
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.SetAttachement
  L5_2 = "CircleFill2"
  L6_2 = A0_2._circle
  L6_2 = L6_2.spr2_ctr
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.build_circle = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._circle
  if L2_2 then
    L2_2 = 3.9
    L3_2 = A0_2._circle
    L3_2 = L3_2.circle
    L4_2 = A1_2 * L2_2
    L3_2.r = L4_2
    L3_2 = A0_2._circle
    L3_2 = L3_2.spr1_ctr
    L4_2 = A1_2 * L2_2
    L4_2 = L4_2 / 210
    L3_2.Scale = L4_2
    L3_2 = A0_2._circle
    L3_2 = L3_2.spr2_ctr
    L4_2 = A1_2 * L2_2
    L4_2 = L4_2 / 210
    L3_2.Scale = L4_2
  end
end

L7_1.set_area_r = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.fade_left
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.fade_right
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.fade_center
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.active_fade
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.activate_time
  L2_2 = L2_2 + A1_2
  A0_2.activate_time = L2_2
  L2_2 = A0_2.effect
  if L2_2 then
    L2_2 = A0_2.effect
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.need_range
  if L2_2 then
    L2_2 = A0_2.range_left
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.range_right
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.range_center
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.select_type
  L3_2 = L5_1.skill_target_select_type
  L3_2 = L3_2.direction
  if L2_2 == L3_2 then
    L2_2 = A0_2.effect
    L2_2 = L2_2.transform
    L3_2 = L3_1
    L4_2 = L3_2
    L3_2 = L3_2.transform_world
    L5_2 = A0_2.owner
    L5_2 = L5_2.position
    L6_2 = 0
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2.Translate = L3_2
  end
  L2_2 = A0_2.need_range
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_range
    L2_2(L3_2)
  end
  L2_2 = A0_2.destroyed
  if L2_2 then
    L2_2 = A0_2.fade_left
    L2_2.value = 0
    L2_2 = A0_2.fade_right
    L2_2.value = 0
    L2_2 = A0_2.fade_center
    L2_2.value = 0
    L2_2 = A0_2.active_fade
    L2_2.value = 0
    L2_2 = A0_2.fade_center
    L2_2 = L2_2.current
    if L2_2 <= 0 then
      L3_2 = A0_2
      L2_2 = A0_2.destroy
      L2_2(L3_2)
      L2_2 = true
      return L2_2
    end
  end
end

L7_1.update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.active
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2.select_type
  L3_2 = L5_1.skill_target_select_type
  L3_2 = L3_2.none
  if L2_2 == L3_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = A0_2.target_position
  end
  if not L2_2 then
    L3_2 = {}
    return L3_2
  end
  L3_2 = A0_2.owner
  L3_2 = L3_2.manual_skill
  L4_2 = L3_2
  L3_2 = L3_2.select_manual_target
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L7_1.find_target = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.effect
  if L1_2 then
    L1_2 = A0_2.effect
    L2_2 = L1_2
    L1_2 = L1_2.stop
    L1_2(L2_2)
  end
  L1_2 = A0_2.need_range
  if L1_2 then
    L1_2 = A0_2.range_right
    L2_2 = L1_2
    L1_2 = L1_2.stop
    L1_2(L2_2)
    L1_2 = A0_2.range_left
    L2_2 = L1_2
    L1_2 = L1_2.stop
    L1_2(L2_2)
    L1_2 = A0_2.range_center
    L2_2 = L1_2
    L1_2 = L1_2.stop
    L1_2(L2_2)
  end
end

L7_1.stop_animation = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.stop_animation
  L1_2(L2_2)
  L1_2 = A0_2.effect
  if L1_2 then
    L1_2 = A0_2.effect
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2.effect = nil
  end
  L1_2 = A0_2.need_range
  if L1_2 then
    L1_2 = A0_2.range_right
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2.range_right = nil
    L1_2 = A0_2.range_left
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2.range_left = nil
    L1_2 = A0_2.range_center
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2.range_center = nil
  end
end

L7_1.destroy = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.effect
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.AddObject
    L4_2 = A0_2.effect
    L4_2 = L4_2.container
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.effect
    L2_2 = L2_2.container
    L2_2.Order = -2000
  end
  L2_2 = A0_2.need_range
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.AddObject
    L4_2 = A0_2.range_left
    L4_2 = L4_2.container
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.range_left
    L2_2 = L2_2.container
    L2_2.Order = -1000
    L3_2 = A1_2
    L2_2 = A1_2.AddObject
    L4_2 = A0_2.range_right
    L4_2 = L4_2.container
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.range_right
    L2_2 = L2_2.container
    L2_2.Order = -1000
    L3_2 = A1_2
    L2_2 = A1_2.AddObject
    L4_2 = A0_2.range_center
    L4_2 = L4_2.container
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.range_center
    L2_2 = L2_2.container
    L2_2.Order = -1500
  end
end

L7_1.put_to_scene = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.owner
  L1_2 = L1_2.manual_skill
  L2_2 = L1_2
  L1_2 = L1_2.get_manual_range
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.owner
  L2_2 = L2_2.position
  L3_2 = {}
  L4_2 = L2_2[1]
  L4_2 = L4_2 - L1_2
  L5_2 = L2_2[2]
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2 = L3_2
  L3_2 = A0_2.range_left
  L3_2 = L3_2.transform
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.transform_world
  L6_2 = L2_2
  L7_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2.Translate = L4_2
  L3_2 = A0_2.owner
  L3_2 = L3_2.position
  L4_2 = {}
  L5_2 = L3_2[1]
  L5_2 = L5_2 + L1_2
  L6_2 = L3_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2 = L4_2
  L4_2 = A0_2.range_right
  L4_2 = L4_2.transform
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.transform_world
  L7_2 = L3_2
  L8_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.Translate = L5_2
  L4_2 = A0_2.range_center
  L4_2 = L4_2.transform
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.transform_world
  L7_2 = A0_2.owner
  L7_2 = L7_2.position
  L8_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.Translate = L5_2
end

L7_1.update_range = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1
  L3_2 = L2_2
  L2_2 = L2_2.untransform_world
  L4_2 = A1_2
  L5_2 = 0
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2[2]
  L4_2 = L4_1.stage_rect
  L4_2 = L4_2.maxY
  if L3_2 > L4_2 then
    L3_2 = L4_1.stage_rect
    L3_2 = L3_2.maxY
    L2_2[2] = L3_2
  end
  L3_2 = L2_2[2]
  L4_2 = L4_1.stage_rect
  L4_2 = L4_2.minY
  if L3_2 < L4_2 then
    L3_2 = L4_1.stage_rect
    L3_2 = L3_2.minY
    L2_2[2] = L3_2
  end
  return L2_2
end

L7_1.get_world_pos = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._start_pos
  if not L2_2 then
    L2_2 = {}
    L3_2 = A0_2.owner
    L3_2 = L3_2.position
    L3_2 = L3_2[1]
    L3_2 = L3_2 + 10
    L4_2 = A0_2.owner
    L4_2 = L4_2.position
    L4_2 = L4_2[2]
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    A0_2.target_position = L2_2
    A0_2._start_pos = A1_2
  end
  L2_2 = A0_2._start_pos
  L2_2 = A1_2 - L2_2
  L3_2 = L2_2
  L2_2 = L2_2.length
  L2_2 = L2_2(L3_2)
  if 50 < L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_world_pos
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2[1]
    L5_2 = A0_2.owner
    L5_2 = L5_2.position
    L5_2 = L5_2[1]
    L4_2 = L4_2 > L5_2
    if L4_2 then
      L5_2 = "Arrow_R"
      if L5_2 then
        goto lbl_38
      end
    end
    L5_2 = "Arrow_L"
    ::lbl_38::
    L6_2 = A0_2.effect
    L6_2 = L6_2.anim_name
    if L6_2 ~= L5_2 then
      L6_2 = A0_2.effect
      L6_2.anim_name = L5_2
      L6_2 = A0_2.effect
      L6_2 = L6_2.controller
      L7_2 = L6_2
      L6_2 = L6_2.StartAnimation
      L8_2 = L5_2
      L9_2 = 0
      L6_2(L7_2, L8_2, L9_2)
      A0_2._start_pos = A1_2
    end
    L6_2 = not L4_2
    A0_2.show_left_range = L6_2
    A0_2.target_position = L3_2
  end
end

L7_1.move_direction = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_world_pos
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2[1]
  L4_2 = A0_2.owner
  L4_2 = L4_2.position
  L4_2 = L4_2[1]
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 < 0
  A0_2.show_left_range = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.find_target
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = #L3_2
    if 0 < L4_2 then
      L4_2 = L3_2[1]
      L2_2 = L4_2.position
      L4_2 = L2_2[1]
      L5_2 = A0_2.owner
      L5_2 = L5_2.position
      L5_2 = L5_2[1]
      L4_2 = L4_2 - L5_2
      L4_2 = L4_2 < 0
      A0_2.show_left_range = L4_2
      L4_2 = A0_2.effect
      L4_2 = L4_2.transform
      L5_2 = L3_1
      L6_2 = L5_2
      L5_2 = L5_2.transform_world
      L7_2 = L2_2
      L8_2 = 0
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L4_2.Translate = L5_2
  end
  else
    L2_2 = nil
    L4_2 = A0_2.active_fade
    L4_2.value = 0
  end
  A0_2.target_position = L2_2
  L4_2 = A0_2.fade_left
  L4_2.value = 1
  L4_2 = A0_2.fade_right
  L4_2.value = 1
end

L7_1.move_unit = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_world_pos
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2[1]
  L4_2 = A0_2.owner
  L4_2 = L4_2.position
  L4_2 = L4_2[1]
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 < 0
  A0_2.show_left_range = L3_2
end

L7_1.move_none = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_world_pos
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2[1]
  L4_2 = A0_2.owner
  L4_2 = L4_2.position
  L4_2 = L4_2[1]
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 < 0
  A0_2.show_left_range = L3_2
  L3_2 = L4_1.calc_distance_sq
  L4_2 = L2_2
  L5_2 = A0_2.owner
  L5_2 = L5_2.position
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.owner
  L4_2 = L4_2.manual_skill
  L4_2 = L4_2.max_range
  L5_2 = A0_2.select_type
  L6_2 = L5_1.skill_target_select_type
  L6_2 = L6_2.area
  if L5_2 == L6_2 then
    L5_2 = A0_2.owner
    L5_2 = L5_2.manual_skill
    L5_2 = L5_2.def
    L5_2 = L5_2.target_select_radius
    L4_2 = L4_2 - L5_2
  end
  L5_2 = L4_2 * L4_2
  if L3_2 > L5_2 then
    L5_2 = math
    L5_2 = L5_2.sqrt
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L5_2 = L4_2 / L5_2
    L6_2 = A0_2.owner
    L6_2 = L6_2.position
    L6_2 = L6_2[1]
    L7_2 = L2_2[1]
    L8_2 = A0_2.owner
    L8_2 = L8_2.position
    L8_2 = L8_2[1]
    L7_2 = L7_2 - L8_2
    L7_2 = L7_2 * L5_2
    L6_2 = L6_2 + L7_2
    L2_2[1] = L6_2
    L6_2 = A0_2.owner
    L6_2 = L6_2.position
    L6_2 = L6_2[2]
    L7_2 = L2_2[2]
    L8_2 = A0_2.owner
    L8_2 = L8_2.position
    L8_2 = L8_2[2]
    L7_2 = L7_2 - L8_2
    L7_2 = L7_2 * L5_2
    L6_2 = L6_2 + L7_2
    L2_2[2] = L6_2
  end
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.transform_world
  L7_2 = L2_2
  L8_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.effect
  L6_2 = L6_2.transform
  L6_2.Translate = L5_2
  A0_2.target_position = L2_2
end

L7_1.move_default = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.active = true
  L3_2 = A0_2.fade_center
  L3_2.value = 1
  L3_2 = A0_2.active_fade
  L3_2.value = 1
  L3_2 = "move_"
  L4_2 = L5_1.skill_target_select_type
  L4_2 = L4_2._tostring
  L5_2 = A0_2.select_type
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2 .. L4_2
  L4_2 = A0_2[L3_2]
  if not L4_2 then
    L4_2 = A0_2.move_default
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.fade_left
  L5_2 = A0_2.show_left_range
  if L5_2 then
    L5_2 = 1
    if L5_2 then
      goto lbl_27
    end
  end
  L5_2 = 0
  ::lbl_27::
  L4_2.value = L5_2
  L4_2 = A0_2.fade_right
  L5_2 = A0_2.show_left_range
  if L5_2 then
    L5_2 = 0
    if L5_2 then
      goto lbl_36
    end
  end
  L5_2 = 1
  ::lbl_36::
  L4_2.value = L5_2
  L4_2 = A0_2.need_range
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.update_range
    L4_2(L5_2)
  end
end

L7_1.move = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.active
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = A0_2.select_type
  L2_2 = L5_1.skill_target_select_type
  L2_2 = L2_2.none
  if L1_2 == L2_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "cast manual skill with manual control"
  L1_2(L2_2)
  L1_2 = A0_2.target_position
  return L1_2
end

L7_1.position = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.active
  if not L1_2 then
    L1_2 = A0_2.activate_time
    L2_2 = L6_1
    L1_2 = L1_2 > L2_2
  end
  return L1_2
end

L7_1.need_move = L8_1
return L7_1
