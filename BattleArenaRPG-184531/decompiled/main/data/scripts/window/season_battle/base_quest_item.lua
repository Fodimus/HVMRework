local L0_282366, L11_282377, L12_282378 = require, "utils.common", nil
L0_282366 = L0_282366(L11_282377)
L11_282377 = require
L12_282378 = "model.defs"
L11_282377 = L11_282377(L12_282378)
L12_282378 = require
local L12_282378, L3_282369 = L12_282378("model.constants"), "model.constants"
L3_282369 = require
local L3_282369, L4_282370 = L3_282369("client.context"), "client.context"
L4_282370 = require
local L4_282370, L5_282371 = L4_282370("ui.string"), "ui.string"
L5_282371 = require
local L5_282371, L6_282372 = L5_282371("ui.utils"), "ui.utils"
L6_282372 = require
local L6_282372, L7_282373 = L6_282372("utils.time"), "utils.time"
L7_282373 = require
local L7_282373, L8_282374 = L7_282373("ui.rewards_fill"), "ui.rewards_fill"
L8_282374 = require
local L8_282374, L9_282375 = L8_282374("ui.drop_target"), "ui.drop_target"
L9_282375 = require
L9_282375 = L9_282375("utils.animation")
local L10_282376 = L0_282366.class()
L10_282376.widgetType = 1
L10_282376.size = 58

function L10_282376._init(A0_282379, A1_282380)
  A0_282379._tab = A1_282380
end

function L10_282376.createWidget(A0_282381, A1_282382, A2_282383, A3_282384)
  local L4_282385, L5_282386 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/season_battle/quest_item.layout"
  local L6_282387 = "ui/season_battle/quest_item.layout", ""
  local L7_282388 = "", A1_282382
  local L4_282385, L8_282389 = L4_282385(L5_282386, L6_282387, L7_282388, A1_282382), A1_282382
  if L4_282385 then
    L5_282386 = #L4_282385
    if L5_282386 ~= 0 then
      goto lbl_17
    end
  end
  L5_282386 = nil
  do return L5_282386 end
  ::lbl_17::
  L5_282386 = L4_282385[1]
  return L5_282386
end

function L10_282376.updateWidget(A0_282400, A1_282401)
  local L2_282402, L3_282403, L4_282404 = A0_282400:get_info(), A0_282400, nil
  L3_282403 = L2_282402.state
  L4_282404 = math
  L4_282404 = L4_282404.min
  L4_282404 = L4_282404(A0_282400.progress_target, L2_282402:get_progress())
  local L5_282405 = A1_282401.findWidget, A1_282401, "image"
  L5_282405 = L5_282405(A1_282401, "image")
  local L6_282406 = A1_282401.findWidget, A1_282401, "clock"
  L6_282406 = L6_282406(A1_282401, "clock")
  local L7_282407 = A1_282401.findWidget, A1_282401, "progress"
  L7_282407 = L7_282407(A1_282401, "progress")
  local L8_282408 = A1_282401.findWidget, A1_282401, "status"
  L8_282408 = L8_282408(A1_282401, "status")
  L7_282407.progressPosition = L4_282404
  L7_282407.progressRange = A0_282400.progress_target
  L7_282407.visible = L3_282403 == L2_282368.quest_state.active or L3_282403 == L2_282368.quest_state.complete
  A1_282401:findWidget("progress_label").caption = L4_282370.int_to_string(L4_282404) .. "/" .. L4_282370.int_to_string(A0_282400.progress_target)
  A1_282401:findWidget("common_bg").visible = L3_282403 == L2_282368.quest_state.active and not L2_282402:is_video_quest() or L3_282403 == L2_282368.quest_state.inactive
  A1_282401:findWidget("complete_bg").visible = L3_282403 == L2_282368.quest_state.complete or L2_282402:is_video_quest() and L3_282403 == L2_282368.quest_state.active
  A1_282401:findWidget("taken_bg").visible = L3_282403 == L2_282368.quest_state.taken
  A1_282401:findWidget("notification").visible = L3_282403 == L2_282368.quest_state.complete
  A1_282401:findWidget("tick").visible = L3_282403 == L2_282368.quest_state.taken
  if L3_282403 == L2_282368.quest_state.inactive then
    L5_282405.visible = false
    L6_282406.visible = true
  else
    L5_282405.visible = true
    L6_282406.visible = false
    L11_282377(L5_282405, A0_282400.def.icon, L3_282403 == L2_282368.quest_state.taken)
  end
  if L3_282403 == L2_282368.quest_state.taken then
    L8_282408.visible = true
    L8_282408.caption = TRSTR["quest.taken"]
  else
    L8_282408.visible = false
  end
  local L9_282409 = A1_282401.findWidget, A1_282401, "reward_container"
  L9_282409 = L9_282409(A1_282401, "reward_container")
  L9_282409:destroyAllChilds()
  local L10_282410 = L2_282402:get_reward_amount()
  if L3_282403 ~= L2_282368.quest_state.taken and L3_282403 ~= L2_282368.quest_state.inactive then
    L9_282409:createWidget("ImageWidget", "ng_common_image_keep_aspect", MyGUI.IntCoord(20, 2, 16, 16), MyGUI.Align(), "icon").image = images.icons.currency.season_progress
    L9_282409:createWidget("ImageWidget", "ng_common_image_keep_aspect", MyGUI.IntCoord(20, 2, 16, 16), MyGUI.Align(), "icon").inheritsPick = true
    local L19_282419 = L9_282409:createWidget("ImageWidget", "ng_common_image_keep_aspect", MyGUI.IntCoord(20, 2, 16, 16), MyGUI.Align(), "icon"), L9_282409.createWidget, L9_282409, "TextBox", "ng_label_autosize", MyGUI.IntCoord, 40, 0, 48, 20
    local L20_282420 = L9_282409.createWidget, L9_282409, "TextBox", "ng_label_autosize", MyGUI.IntCoord(40, 0, 48, 20)
    L20_282420 = L20_282420(L9_282409, "TextBox", "ng_label_autosize", MyGUI.IntCoord(40, 0, 48, 20), MyGUI.Align(), "amount")
    L20_282420:setProperty("FontName", "ng_main_10")
    L20_282420:setProperty("TextAlign", "Left VCenter")
    L20_282420.caption = L4_282370.int_to_string(L10_282410)
  end
  L20_282420 = A1_282401
  L19_282419 = A1_282401.findWidget
  L19_282419 = L19_282419(L20_282420, "pass_level")
  L20_282420 = A0_282400.pass_level
  if L20_282420 then
    L19_282419.visible = true
    L20_282420 = images
    L20_282420 = L20_282420.icons
    L20_282420 = L20_282420.season_battle
    local L13_282413 = A0_282400.pass_level, "_pass"
    local L13_282413, L14_282414 = L13_282413 .. "_pass", "_pass"
    repeat
      L20_282420 = L20_282420[L13_282413]
      L19_282419.image = L20_282420
      do break end -- pseudo-goto
      L19_282419.visible = false
    until true
  end
end

function L10_282376.make_taken(A0_282421, A1_282422, A2_282423)
  if A2_282423 then
    A0_282421.id = A2_282423.id
    A0_282421.def = A2_282423.def
    A0_282421.progress_target = A2_282423:get_progress_target()
  end
  local L3_282424, L4_282425 = A0_282421.updateWidget, A0_282421, A1_282422
  L3_282424(L4_282425, A1_282422)
  local L5_282426 = A1_282422
end

function L10_282376.animate_pick(A0_282427, A1_282428, A2_282429, A3_282430)
  local L4_282431, L5_282432 = A2_282429.findWidget, A2_282429, "root"
  local L4_282431, L6_282433 = L4_282431(L5_282432, "root"), "root"
  if not L4_282431 then
    return
  end
  L5_282432 = 0.2
  L6_282433 = L9_282375.build_sequency
  local L12_282439 = {
    {
      {
        Sandbox.ControllerScaleX(L4_282431.Transform),
        Begin = 1,
        End = 0.05
      },
      time = L5_282432,
      on_end = function()
        local L1_282440 = A0_282427.make_taken, A0_282427, A2_282429
        local L2_282441 = A0_282427, A2_282429, A3_282430
        L1_282440(L2_282441, A2_282429, A3_282430)
        local L3_282442 = A2_282429
      end
    },
    {
      {
        Sandbox.ControllerScaleX(L4_282431.Transform),
        Begin = 0.05,
        End = 1
      },
      time = L5_282432
    }
  }, {
    {
      Sandbox.ControllerScaleX(L4_282431.Transform),
      Begin = 1,
      End = 0.05
    },
    time = L5_282432,
    on_end = function()
      local L1_282440 = A0_282427.make_taken, A0_282427, A2_282429
      local L2_282441 = A0_282427, A2_282429, A3_282430
      L1_282440(L2_282441, A2_282429, A3_282430)
      local L3_282442 = A2_282429
    end
  }, {
    {
      Sandbox.ControllerScaleX(L4_282431.Transform),
      Begin = 0.05,
      End = 1
    },
    time = L5_282432
  }, {
    Sandbox.ControllerScaleX(L4_282431.Transform),
    Begin = 0.05,
    End = 1
  }, Sandbox.ControllerScaleX(L4_282431.Transform)
  L6_282433 = L6_282433(L12_282439)
  L12_282439 = L6_282433.Start
  L12_282439(L6_282433)
  L12_282439 = L4_282431.Thread
  L12_282439 = L12_282439.AddThread
  local L8_282435 = L12_282439, L6_282433
  L12_282439(L8_282435, L6_282433)
  local L9_282436 = L6_282433
end

return L10_282376
