local L0_184315 = require, "utils.common"
local L0_184315, L1_184316 = L0_184315("utils.common"), "utils.common"
L1_184316 = require
local L1_184316, L2_184317 = L1_184316("tutorial.base_stage"), "tutorial.base_stage"
L2_184317 = require
local L2_184317, L3_184318 = L2_184317("ui.tutorial_fader"), "ui.tutorial_fader"
L3_184318 = require
L3_184318 = L3_184318("ui.scene_manager")
local L4_184319 = L0_184315.class, L1_184316
local L4_184319, L5_184320 = L4_184319(L1_184316), L1_184316

function L5_184320(A0_184321, A1_184322)
  L4_184319.baseclass._init(A0_184321)
  local L3_184323 = L4_184319.baseclass._init
  A0_184321._scene = "CampaignScene"
  A0_184321._timeout = 5
end

L4_184319._init = L5_184320

function L5_184320(A0_184324, A1_184325)
  local L3_184326 = L4_184319.baseclass.check_start, A0_184324, A1_184325
  do return L3_184326(A0_184324, A1_184325) end
  local L4_184327 = A0_184324
end

L4_184319.check_start = L5_184320

function L5_184320(A0_184328)
  local L1_184329
  L1_184329 = L3_184318.current_scene
  if not L1_184329 then
    L1_184329 = false
    return L1_184329
  end
  L1_184329 = L3_184318.current_scene
  L1_184329 = L1_184329.name
  if L1_184329 ~= A0_184328._scene then
    L1_184329 = false
    return L1_184329
  end
  L1_184329 = L3_184318.current_scene
  L1_184329 = L1_184329.select_stage_gui
  if not L1_184329 then
    return false
  end
  if L1_184329.closed then
    return false
  end
  local L2_184330, L3_184331 = L1_184329.get_stage_layout, L1_184329, 2
  local L2_184330, L4_184332 = L2_184330(L3_184331, 2), 2
  if not L2_184330 then
    L2_184330 = false
    return L2_184330
  end
  L2_184330 = true
  return L2_184330
end

L4_184319.wait = L5_184320

function L5_184320(A0_184333, A1_184334)
  local L2_184335
  L2_184335 = L3_184318.current_scene
  L2_184335 = L2_184335.select_stage_gui
  local L3_184336, L4_184337 = L2_184335.get_stage_layout, L2_184335, 2
  local L3_184336, L5_184338 = L3_184336(L4_184337, 2), 2
  if not L3_184336 then
    L4_184337 = false
    return L4_184337
  end
  L5_184338 = A1_184334
  L4_184337 = A1_184334.show_pointer_on_widget
  local L6_184339, L7_184340 = L3_184336.findWidget, L3_184336, "next"
  local L6_184339, L7_184340, L8_184341 = L6_184339(L7_184340, "next")
  L4_184337(L5_184338, L6_184339, L7_184340, L8_184341)
  L4_184337 = true
  return L4_184337
end

L4_184319.show_hint = L5_184320

function L5_184320(A0_184342)
  local L3_184345 = L4_184319.baseclass.start
  L3_184345(A0_184342)
  L3_184345 = application
  L3_184345 = L3_184345.thread
  L3_184345 = L3_184345.AddThread
  local L2_184344 = L3_184345, function()
    local L0_184346
    L0_184346 = A0_184342._timeout
    ::lbl_2::
    local L5_184351
    if 0 < L0_184346 then
      L5_184351 = A0_184342
      L5_184351 = L5_184351.wait
      L5_184351 = L5_184351(L5_184351)
      if not L5_184351 then
        L5_184351 = A0_184342
        L5_184351 = L5_184351.complete
        L5_184351(L5_184351)
        return
      end
      L5_184351 = coroutine
      L5_184351 = L5_184351.yield
      L5_184351 = L5_184351()
      L0_184346 = L0_184346 - L5_184351
      goto lbl_2
    end
    L5_184351 = L2_184317
    L5_184351 = L5_184351()
    if A0_184342:show_hint(L5_184351) then
      local L4_184350 = L0_184315.create_signal(), application.unsubscribeMouseDown(A0_184342)
    end
    L4_184350 = L5_184351.close
    L4_184350(L5_184351)
    L4_184350 = A0_184342
    L4_184350 = L4_184350.complete
    L4_184350(L4_184350)
    local L3_184349 = L4_184350
  end
  L3_184345(L2_184344, function()
    local L0_184346
    L0_184346 = A0_184342._timeout
    ::lbl_2::
    local L5_184351
    if 0 < L0_184346 then
      L5_184351 = A0_184342
      L5_184351 = L5_184351.wait
      L5_184351 = L5_184351(L5_184351)
      if not L5_184351 then
        L5_184351 = A0_184342
        L5_184351 = L5_184351.complete
        L5_184351(L5_184351)
        return
      end
      L5_184351 = coroutine
      L5_184351 = L5_184351.yield
      L5_184351 = L5_184351()
      L0_184346 = L0_184346 - L5_184351
      goto lbl_2
    end
    L5_184351 = L2_184317
    L5_184351 = L5_184351()
    if A0_184342:show_hint(L5_184351) then
      local L4_184350 = L0_184315.create_signal(), application.unsubscribeMouseDown(A0_184342)
    end
    L4_184350 = L5_184351.close
    L4_184350(L5_184351)
    L4_184350 = A0_184342
    L4_184350 = L4_184350.complete
    L4_184350(L4_184350)
    local L3_184349 = L4_184350
  end)
end

L4_184319.start = L5_184320
return L4_184319
