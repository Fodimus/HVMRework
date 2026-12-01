local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.depths_chaos_normal_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.stage_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = L3_1.create_background
L5_1.create_background = L6_1
L6_1 = L3_1.align_top_to_background
L5_1.align_top_to_background = L6_1
L6_1 = L3_1.get_background_anim
L5_1.get_background_anim = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.anim_bg_name
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.load_background
  L3_2 = A0_2
  L2_2(L3_2)
  if not L1_2 or L1_2 == "" then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_background_anim
  L4_2 = L1_2
  L5_2 = "_back"
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.background_anim_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L2_2.container
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = "Loop"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2.controller
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_background_anim
  L5_2 = L1_2
  L6_2 = "_front"
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.background_top_anim_container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L3_2.container
  L7_2 = 2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Loop"
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
end

L5_1.load_background = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.bg_name = A2_2
  A0_2.anim_bg_name = A3_2
  L4_2 = L5_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = nil
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._pause_level
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 + 1
  A0_2._pause_level = L1_2
  L1_2 = A0_2._pause_level
  if L1_2 == 1 then
    L1_2 = A0_2.model
    L1_2 = L1_2.time
    A0_2._pause_time = L1_2
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L2_1.camp
    L3_2 = L3_2.both
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L5_2 = L4_2.state
      L6_2 = L2_1.unit_state
      L6_2 = L6_2.move
      if L5_2 == L6_2 then
        L6_2 = L4_2
        L5_2 = L4_2.do_idle
        L5_2(L6_2)
      end
      L6_2 = L4_2
      L5_2 = L4_2.is_alive
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = L4_2.delegate
        L6_2 = L5_2
        L5_2 = L5_2.freeze
        L5_2(L6_2)
      end
      L4_2.process_ai_disabled = true
    end
    L2_2 = A0_2
    L1_2 = A0_2.freeze_begin
    L1_2(L2_2)
  end
end

L5_1.pause_battle = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._pause_level
  if not L1_2 then
    L1_2 = error
    L2_2 = "_pause_level nil"
    L1_2(L2_2)
  end
  L1_2 = A0_2._pause_level
  L1_2 = L1_2 - 1
  A0_2._pause_level = L1_2
  L1_2 = A0_2._pause_level
  if L1_2 < 0 then
    L1_2 = error
    L2_2 = "_pause_level < 0"
    L1_2(L2_2)
  end
  L1_2 = A0_2._pause_level
  if L1_2 == 0 then
    A0_2._pause_level = nil
    L2_2 = A0_2
    L1_2 = A0_2.freeze_end
    L1_2(L2_2)
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L2_1.camp
    L3_2 = L3_2.both
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L4_2.process_ai_disabled = nil
      L5_2 = L4_2.delegate
      L6_2 = L5_2
      L5_2 = L5_2.unfreeze
      L5_2(L6_2)
    end
  end
end

L5_1.resume_battle = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.do_tick
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._pause_level
  if L1_2 then
    L1_2 = A0_2._pause_level
    if 0 < L1_2 then
      L1_2 = A0_2.model
      L2_2 = A0_2._pause_time
      if not L2_2 then
        L2_2 = A0_2.model
        L2_2 = L2_2.time
      end
      L1_2.time = L2_2
    end
  end
end

L5_1.do_tick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.model
  L1_2 = L1_2.battle_id
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = L4_1.isometric_tutorial_battle_settings
  L2_2 = L2_2.battle_bg_stage
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2[L1_2]
  if not L3_2 then
    L3_2 = 1
  end
  L3_2 = L3_2 - 1
  L4_2 = 0
  L5_2 = A0_2.background
  L5_2 = L5_2.Width
  L6_2 = A0_2.background_container
  L7_2 = L6_2
  L6_2 = L6_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.ScaleX
  L5_2 = L5_2 * L6_2
  if L3_2 ~= 0 then
    L7_2 = A0_2
    L6_2 = A0_2.get_screen_step
    L6_2 = L6_2(L7_2)
    L4_2 = L6_2
  end
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L6_2 = L5_2 - L6_2
  L7_2 = L4_2 * L3_2
  L6_2 = L6_2 - L7_2
  L7_2 = A0_2.background_container
  L8_2 = L7_2
  L7_2 = L7_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = -L6_2
  L7_2.TranslateX = L8_2
  L7_2 = -L6_2
  A0_2.start_offset = L7_2
end

L5_1.setup_background_offset = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.background
  L1_2 = L1_2.Width
  L2_2 = A0_2.background_container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.ScaleX
  L1_2 = L1_2 * L2_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.width
  L2_2 = L1_2 - L2_2
  L2_2 = L2_2 * 0.5
  return L2_2
end

L5_1.get_screen_step = L6_1
return L5_1
