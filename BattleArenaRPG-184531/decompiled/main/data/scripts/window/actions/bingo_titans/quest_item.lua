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
  L1_2 = L1_2.bingo_titans_quests
  L2_2 = L1_2
  L1_2 = L1_2.get
  L3_2 = A0_2.id
  return L1_2(L2_2, L3_2)
end

L5_1.get_model = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/actions/bingo_titans/quest_item.layout"
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L4_2 = #L3_2
    if L4_2 ~= 0 then
      goto lbl_17
    end
  end
  L4_2 = nil
  do return L4_2 end
  ::lbl_17::
  L4_2 = L3_2[1]
  return L4_2
end

L5_1.createWidget = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.visible = true
  A0_2.is_stone = false
  A0_2.frame_color = "#969696"
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.image = L3_2
  if A2_2 then
    L3_2 = shaders
    L3_2 = L3_2.grayscaled
    A0_2.shader = L3_2
    A0_2.item_color = "#969696"
  else
    A0_2.shader = nil
    A0_2.item_color = "#ffffff"
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L5_2 = L2_2
  L4_2 = L2_2.get_info
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L5_2 = L4_2.state
  L6_2 = L4_2.progress_target
  L7_2 = L4_2.progress
  L8_2 = L4_2.difficulty
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "bg_root"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.adjust_bg
  L12_2 = A1_2
  L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.findWidget
  L12_2 = "item_container"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L9_2
  L11_2 = L9_2.findWidget
  L13_2 = "progress"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L9_2
  L12_2 = L9_2.findWidget
  L14_2 = "status"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.taken
  if L5_2 ~= L13_2 then
    if L8_2 == 1 then
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "star_2"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
    elseif L8_2 == 2 then
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "star_1f"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "star_2f"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
    else
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "star_1"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "star_2"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "star_3"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
    end
  else
    L14_2 = A1_2
    L13_2 = A1_2.findWidget
    L15_2 = "star_1"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L14_2 = A1_2
    L13_2 = A1_2.findWidget
    L15_2 = "star_2"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L14_2 = A1_2
    L13_2 = A1_2.findWidget
    L15_2 = "star_3"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L14_2 = A1_2
    L13_2 = A1_2.findWidget
    L15_2 = "star_1f"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L14_2 = A1_2
    L13_2 = A1_2.findWidget
    L15_2 = "star_2f"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
  end
  if L6_2 <= L7_2 then
    L7_2 = L6_2
    L11_2.colour = "#67e600"
  end
  L11_2.progressRange = L6_2
  L11_2.progressPosition = L7_2
  L14_2 = L11_2
  L13_2 = L11_2.findWidget
  L15_2 = "progress_label"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L3_1.int_to_string
  L15_2 = L7_2
  L14_2 = L14_2(L15_2)
  L15_2 = "/"
  L16_2 = L3_1.int_to_string
  L17_2 = L6_2
  L16_2 = L16_2(L17_2)
  L14_2 = L14_2 .. L15_2 .. L16_2
  L13_2.caption = L14_2
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.taken
  L13_2 = L5_2 ~= L13_2
  L11_2.visible = L13_2
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.taken
  L13_2 = L5_2 == L13_2
  L12_2.visible = L13_2
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.taken
  L13_2 = L5_2 ~= L13_2
  L9_2.enabled = L13_2
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "red_dot"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L1_1.quest_state
  L14_2 = L14_2.complete
  L14_2 = L5_2 == L14_2
  L13_2.visible = L14_2
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "tick"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L1_1.quest_state
  L14_2 = L14_2.taken
  L14_2 = L5_2 == L14_2
  L13_2.visible = L14_2
  L13_2 = L6_1
  L14_2 = L10_2
  L15_2 = A0_2.def
  L15_2 = L15_2.icon
  L16_2 = L1_1.quest_state
  L16_2 = L16_2.taken
  L16_2 = L5_2 == L16_2
  L13_2(L14_2, L15_2, L16_2)
end

L5_1.updateWidget = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.is_taken
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "bg_root"
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 then
    L5_2 = application
    L5_2 = L5_2.resources
    L6_2 = L5_2
    L5_2 = L5_2.GetDelayedImage
    L7_2 = "gamedata/art/bingo_titans/bingo_quest_picked_bg.nxi"
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.image = L5_2
    L4_2.colour = "#67e600"
  else
    L5_2 = A0_2.picked
    if L5_2 then
      L5_2 = application
      L5_2 = L5_2.resources
      L6_2 = L5_2
      L5_2 = L5_2.GetDelayedImage
      L7_2 = "gamedata/art/bingo_titans/bingo_quest_active_white.nxi"
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.image = L5_2
      L4_2.colour = "#FFFFFF"
    else
      L5_2 = application
      L5_2 = L5_2.resources
      L6_2 = L5_2
      L5_2 = L5_2.GetDelayedImage
      L7_2 = "gamedata/art/bingo_titans/bingo_quest_bg.nxi"
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.image = L5_2
      L4_2.colour = "#FFFFFF"
    end
  end
end

L5_1.adjust_bg = L7_1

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = L3_2.state
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.caption
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L10_2 = "bingo_titans_quest."
  L11_2 = L3_2.id
  L12_2 = ".descr"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L10_2 = L3_1.int_to_string
  L11_2 = L3_2.progress_target
  L10_2 = L10_2(L11_2)
  L8_2.count = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = L1_1.quest_state
  L8_2 = L8_2.active
  if L4_2 ~= L8_2 then
    L8_2 = L1_1.quest_state
    L8_2 = L8_2.complete
    if L4_2 ~= L8_2 then
      goto lbl_44
    end
  end
  L8_2 = L7_2
  L9_2 = [[


]]
  L10_2 = "#0FE7FF"
  L11_2 = TRSTR
  L11_2 = L11_2["season_battle.reward_label"]
  L12_2 = "#FFFFFF"
  L13_2 = L6_2
  L7_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
  goto lbl_57
  ::lbl_44::
  L8_2 = L1_1.quest_state
  L8_2 = L8_2.taken
  if L4_2 == L8_2 then
    L8_2 = L7_2
    L9_2 = [[


]]
    L10_2 = "#67e600"
    L11_2 = TRSTR
    L11_2 = L11_2["season_battle.reward_taken"]
    L7_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  else
    L8_2 = nil
    return L8_2
  end
  ::lbl_57::
  return L7_2
end

L5_1.get_popup_text = L7_1
return L5_1
