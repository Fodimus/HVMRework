local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L5_1.widgetType = 1
L5_1.size = 58

function L6_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._tab = A1_2
  L3_2 = A2_2.id
  A0_2.id = L3_2
  L3_2 = A2_2.def
  A0_2.def = L3_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.military_quests
  L2_2 = L1_2
  L1_2 = L1_2.get
  L3_2 = A0_2.id
  return L1_2(L2_2, L3_2)
end

L5_1.get_model = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/actions/military_missions/quest_item.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if L4_2 then
    L5_2 = #L4_2
    if L5_2 ~= 0 then
      goto lbl_17
    end
  end
  L5_2 = nil
  do return L5_2 end
  ::lbl_17::
  L5_2 = L4_2[1]
  return L5_2
end

L5_1.createWidget = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.visible = true
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  if A1_2 then
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/"
    L7_2 = A1_2
    L6_2 = L6_2 .. L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.image = L4_2
    if A2_2 then
      L4_2 = shaders
      L4_2 = L4_2.grayscaled
      L3_2.shader = L4_2
      L3_2.colour = "#969696"
    else
      L3_2.shader = nil
      L3_2.colour = "#ffffff"
    end
  else
    A0_2.image = nil
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.state
  L5_2 = L3_2.progress_target
  L6_2 = L3_2.progress
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "bg_root"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "image"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "progress"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L7_2
  L10_2 = L7_2.findWidget
  L12_2 = "status"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L7_2
  L11_2 = L7_2.findWidget
  L13_2 = "take_button"
  L11_2 = L11_2(L12_2, L13_2)
  L9_2.progressPosition = L6_2
  L9_2.progressRange = L5_2
  L13_2 = L9_2
  L12_2 = L9_2.findWidget
  L14_2 = "progress_label"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L3_1.int_to_string
  L14_2 = L6_2
  L13_2 = L13_2(L14_2)
  L14_2 = "/"
  L15_2 = L3_1.int_to_string
  L16_2 = L5_2
  L15_2 = L15_2(L16_2)
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.caption = L13_2
  L12_2 = L1_1.quest_state
  L12_2 = L12_2.active
  L12_2 = L4_2 == L12_2
  L9_2.visible = L12_2
  L12_2 = L1_1.quest_state
  L12_2 = L12_2.taken
  L12_2 = L4_2 == L12_2
  L10_2.visible = L12_2
  L12_2 = L1_1.quest_state
  L12_2 = L12_2.complete
  L12_2 = L4_2 == L12_2
  L11_2.visible = L12_2
  L12_2 = L1_1.quest_state
  L12_2 = L12_2.taken
  L12_2 = L4_2 ~= L12_2
  L7_2.enabled = L12_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "tick"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.taken
  L13_2 = L4_2 == L13_2
  L12_2.visible = L13_2
  L12_2 = L6_1
  L13_2 = L8_2
  L14_2 = A0_2.def
  L14_2 = L14_2.icon
  L15_2 = L1_1.quest_state
  L15_2 = L15_2.taken
  L15_2 = L4_2 == L15_2
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "reward_container"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L2_1.instance
  L14_2 = L13_2
  L13_2 = L13_2.server_time
  L13_2 = L13_2(L14_2)
  L14_2 = L2_1.instance
  L14_2 = L14_2.model
  L14_2 = L14_2.actions
  L14_2 = L14_2.military_missions
  L15_2 = L14_2
  L14_2 = L14_2.get_modifier
  L16_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2)
  if 1 < L14_2 then
    L15_2 = "#67EF54"
    if L15_2 then
      goto lbl_105
    end
  end
  L15_2 = "#ffffff"
  ::lbl_105::
  L16_2 = nil
  L17_2 = ipairs
  L18_2 = L3_2.rewards
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = L1_1.reward_type
    L22_2 = L22_2._tostring
    L23_2 = L21_2.type
    L22_2 = L22_2[L23_2]
    L23_2 = L2_2.apply_modifier
    L24_2 = L21_2.amount
    L25_2 = L14_2
    L23_2 = L23_2(L24_2, L25_2)
    L24_2 = true
    if L22_2 == "none" then
      L22_2 = "glory"
      L24_2 = nil
    end
    L25_2 = TRSTR
    L26_2 = "icon_"
    L27_2 = L22_2
    L26_2 = L26_2 .. L27_2
    L25_2 = L25_2[L26_2]
    L26_2 = L15_2
    L27_2 = L3_1.int_to_string
    L28_2 = L23_2
    L27_2 = L27_2(L28_2)
    L25_2 = L25_2 .. L26_2 .. L27_2
    if L16_2 then
      L26_2 = L16_2
      L27_2 = "#ffffff   "
      L28_2 = L25_2
      L16_2 = L26_2 .. L27_2 .. L28_2
    else
      L16_2 = L25_2
    end
    if L24_2 then
      L27_2 = L12_2
      L26_2 = L12_2.setUserString
      L28_2 = "create_fireworks"
      L29_2 = L22_2
      L26_2(L27_2, L28_2, L29_2)
      L27_2 = L12_2
      L26_2 = L12_2.setUserString
      L28_2 = "item_amount"
      L29_2 = L23_2
      L26_2(L27_2, L28_2, L29_2)
    end
  end
  L12_2.caption = L16_2
end

L5_1.updateWidget = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "root"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2._tab
  L4_2 = A0_2._tab
  L4_2 = L4_2.wait_quests
  L4_2 = L4_2 + 1
  L3_2.wait_quests = L4_2
  L3_2 = 0.2
  L4_2 = L4_1.build_sequency
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerScaleX
  L9_2 = L2_2.Transform
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 1
  L7_2.End = 0.05
  L7_2[1] = L8_2
  L6_2.time = L3_2
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.updateWidget
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L6_2.on_end = L8_2
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.ControllerScaleX
  L10_2 = L2_2.Transform
  L9_2 = L9_2(L10_2)
  L8_2.Begin = 0.05
  L8_2.End = 1
  L8_2[1] = L9_2
  L7_2.time = L3_2
  
  function L9_2()
    local L0_3, L1_3
    L0_3 = A0_2._tab
    L1_3 = A0_2._tab
    L1_3 = L1_3.wait_quests
    L1_3 = L1_3 - 1
    L0_3.wait_quests = L1_3
    L0_3 = A0_2._tab
    L0_3 = L0_3.wait_quests
    if L0_3 < 0 then
      L0_3 = A0_2._tab
      L0_3.wait_quests = 0
    end
  end
  
  L7_2.on_end = L9_2
  L7_2[1] = L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.Start
  L5_2(L6_2)
  L5_2 = L2_2.Thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L5_1.anim_update = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.state
  L5_2 = L3_2.progress_target
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "reward_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.caption
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L11_2 = "military_missions_quest."
  L12_2 = L3_2.id
  L13_2 = ".descr"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L11_2 = L3_1.int_to_string
  L12_2 = L5_2
  L11_2 = L11_2(L12_2)
  L9_2.progress_target = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = L1_1.quest_state
  L9_2 = L9_2.active
  if L4_2 ~= L9_2 then
    L9_2 = L1_1.quest_state
    L9_2 = L9_2.complete
    if L4_2 ~= L9_2 then
      goto lbl_42
    end
  end
  L9_2 = L8_2
  L10_2 = [[


]]
  L11_2 = "#0FE7FF"
  L12_2 = TRSTR
  L12_2 = L12_2["season_battle.reward_label"]
  L13_2 = "#FFFFFF"
  L14_2 = L7_2
  L8_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
  goto lbl_55
  ::lbl_42::
  L9_2 = L1_1.quest_state
  L9_2 = L9_2.taken
  if L4_2 == L9_2 then
    L9_2 = L8_2
    L10_2 = [[


]]
    L11_2 = "#0FE7FF"
    L12_2 = TRSTR
    L12_2 = L12_2["season_battle.reward_taken"]
    L8_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
  else
    L9_2 = nil
    return L9_2
  end
  ::lbl_55::
  return L8_2
end

L5_1.get_popup_text = L7_1
return L5_1
