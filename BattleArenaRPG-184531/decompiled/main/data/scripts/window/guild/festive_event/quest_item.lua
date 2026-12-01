local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()
L6_1.widgetType = 1
L7_1 = {}
L7_1.halloween = "halloween_quest_bg"
L7_1.cyberd = "nx_reward_bg_story"
L7_1.lunar = "nx_reward_prem_bg_story"

function L8_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._tab = A1_2
  L3_2 = A1_2._reskin
  A0_2._reskin = L3_2
  L3_2 = A2_2.show_id
  A0_2._idx = L3_2
end

L6_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.festive_quests
  L2_2 = L1_2
  L1_2 = L1_2.get_by_show_id
  L3_2 = A0_2._idx
  return L1_2(L2_2, L3_2)
end

L6_1.get_model = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/guild/festive_event/quest_item.layout"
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
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "bg_root_skin"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.changeWidgetSkin
  L8_2 = A0_2._reskin
  L8_2 = L7_1[L8_2]
  if not L8_2 then
    L8_2 = L7_1.cyberd
  end
  L6_2(L7_2, L8_2)
  return L4_2
end

L6_1.createWidget = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2
  if A1_2 then
    if A2_2 then
      L3_2 = shaders
      L3_2 = L3_2.grayscaled
      if L3_2 then
        goto lbl_10
      end
    end
    L3_2 = nil
    ::lbl_10::
    A0_2.shader = L3_2
    A0_2.colour = "#969696"
  else
    A0_2.shader = nil
    A0_2.colour = "#ffffff"
  end
end

function L9_1(A0_2, A1_2, A2_2)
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
    L4_2 = L8_1
    L5_2 = L3_2
    L6_2 = A2_2
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  else
    A0_2.image = nil
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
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
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "restart_button"
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.progressPosition = L6_2
  L9_2.progressRange = L5_2
  L14_2 = L9_2
  L13_2 = L9_2.findWidget
  L15_2 = "progress_label"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L3_1.int_to_string
  L15_2 = L6_2
  L14_2 = L14_2(L15_2)
  L15_2 = "/"
  L16_2 = L3_1.int_to_string
  L17_2 = L5_2
  L16_2 = L16_2(L17_2)
  L14_2 = L14_2 .. L15_2 .. L16_2
  L13_2.caption = L14_2
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.active
  L13_2 = L4_2 == L13_2
  L9_2.visible = L13_2
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.taken
  L13_2 = L4_2 == L13_2
  L10_2.visible = L13_2
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.complete
  L13_2 = L4_2 == L13_2
  L11_2.visible = L13_2
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.taken
  L13_2 = L4_2 == L13_2
  L12_2.visible = L13_2
  L13_2 = L1_1.quest_state
  L13_2 = L13_2.taken
  L13_2 = L4_2 == L13_2
  L14_2 = L1_1.quest_state
  L14_2 = L14_2.taken
  L14_2 = L4_2 ~= L14_2
  L7_2.enabled = L14_2
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "tick"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.visible = L13_2
  L14_2 = L9_1
  L15_2 = L8_2
  L16_2 = L3_2.icon
  L17_2 = L13_2
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "reward_container"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L1_1.quest_state
  L15_2 = L15_2.taken
  L15_2 = L4_2 ~= L15_2
  L14_2.visible = L15_2
  L15_2 = {}
  L16_2 = L2_1.instance
  L17_2 = L16_2
  L16_2 = L16_2.server_time
  L16_2 = L16_2(L17_2)
  L17_2 = L2_1.instance
  L17_2 = L17_2.model
  L17_2 = L17_2.actions
  L17_2 = L17_2.festive_event
  L18_2 = L17_2
  L17_2 = L17_2.get_modifier
  L19_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2)
  if 1 < L17_2 then
    L18_2 = "#67EF54"
    if L18_2 then
      goto lbl_120
    end
  end
  L18_2 = "#ffffff"
  ::lbl_120::
  if L13_2 then
    L18_2 = "#969696"
  end
  L19_2 = ipairs
  L20_2 = L3_2.rewards
  L19_2, L20_2, L21_2 = L19_2(L20_2)
  for L22_2, L23_2 in L19_2, L20_2, L21_2 do
    L24_2 = L2_2.apply_modifier
    L25_2 = L23_2.amount
    L26_2 = L17_2
    L24_2 = L24_2(L25_2, L26_2)
    L25_2 = L23_2.type
    L26_2 = L1_1.reward_type
    L26_2 = L26_2.festive_item
    if L25_2 == L26_2 then
      L26_2 = L14_2
      L25_2 = L14_2.findWidget
      L27_2 = "cards_icon"
      L25_2 = L25_2(L26_2, L27_2)
      L27_2 = L14_2
      L26_2 = L14_2.findWidget
      L28_2 = "cards_amount"
      L26_2 = L26_2(L27_2, L28_2)
      L27_2 = application
      L27_2 = L27_2.resources
      L28_2 = L27_2
      L27_2 = L27_2.GetDelayedImage
      L29_2 = "gamedata/art/festive_event/"
      L30_2 = A0_2._reskin
      L31_2 = "/elements_rnd.nxi"
      L29_2 = L29_2 .. L30_2 .. L31_2
      L27_2 = L27_2(L28_2, L29_2)
      L25_2.image = L27_2
      L27_2 = L18_2
      L28_2 = "x"
      L29_2 = L3_1.int_to_string
      L30_2 = L24_2
      L29_2 = L29_2(L30_2)
      L27_2 = L27_2 .. L28_2 .. L29_2
      L26_2.caption = L27_2
      L27_2 = table
      L27_2 = L27_2.insert
      L28_2 = L15_2
      L29_2 = L25_2
      L27_2(L28_2, L29_2)
      L27_2 = table
      L27_2 = L27_2.insert
      L28_2 = L15_2
      L29_2 = L26_2
      L27_2(L28_2, L29_2)
      L27_2 = L8_1
      L28_2 = L25_2
      L29_2 = L13_2
      L27_2(L28_2, L29_2)
    else
      L25_2 = L23_2.type
      L26_2 = L1_1.reward_type
      L26_2 = L26_2.none
      if L25_2 == L26_2 then
        L26_2 = L14_2
        L25_2 = L14_2.findWidget
        L27_2 = "scores_icon"
        L25_2 = L25_2(L26_2, L27_2)
        L27_2 = L14_2
        L26_2 = L14_2.findWidget
        L28_2 = "scores_amount"
        L26_2 = L26_2(L27_2, L28_2)
        L27_2 = L18_2
        L28_2 = "x"
        L29_2 = L3_1.int_to_string
        L30_2 = L24_2
        L29_2 = L29_2(L30_2)
        L27_2 = L27_2 .. L28_2 .. L29_2
        L26_2.caption = L27_2
        L27_2 = application
        L27_2 = L27_2.resources
        L28_2 = L27_2
        L27_2 = L27_2.GetDelayedImage
        L29_2 = "gamedata/art/festive_event/"
        L30_2 = A0_2._reskin
        L31_2 = "/scores.nxi"
        L29_2 = L29_2 .. L30_2 .. L31_2
        L27_2 = L27_2(L28_2, L29_2)
        L25_2.image = L27_2
        L27_2 = table
        L27_2 = L27_2.insert
        L28_2 = L15_2
        L29_2 = L25_2
        L27_2(L28_2, L29_2)
        L27_2 = table
        L27_2 = L27_2.insert
        L28_2 = L15_2
        L29_2 = L26_2
        L27_2(L28_2, L29_2)
        L27_2 = L8_1
        L28_2 = L25_2
        L29_2 = L13_2
        L27_2(L28_2, L29_2)
      end
    end
  end
  L19_2 = {}
  L19_2[2] = true
  L19_2[4] = true
  L20_2 = L5_1.center_widgets_in_container_h
  L21_2 = L14_2
  L22_2 = L15_2
  L23_2 = nil
  L24_2 = L19_2
  L20_2(L21_2, L22_2, L23_2, L24_2)
end

L6_1.updateWidget = L10_1

function L10_1(A0_2, A1_2)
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

L6_1.anim_update = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.state
  L6_2 = L4_2.progress_target
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L10_2 = "festive_event_quest."
  L11_2 = L4_2.id
  L12_2 = ".descr"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L10_2 = L3_1.int_to_string
  L11_2 = L6_2
  L10_2 = L10_2(L11_2)
  L8_2.progress_target = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L2_2.title = L7_2
  L8_2 = L1_1.quest_state
  L8_2 = L8_2.active
  if L5_2 ~= L8_2 then
    L8_2 = L1_1.quest_state
    L8_2 = L8_2.complete
    if L5_2 ~= L8_2 then
      goto lbl_111
    end
  end
  L8_2 = "#0FE7FF"
  L9_2 = TRSTR
  L9_2 = L9_2["season_battle.reward_label"]
  L10_2 = "#FFFFFF"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L2_2.description = L8_2
  L8_2 = L2_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L2_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.actions
  L9_2 = L9_2.festive_event
  L10_2 = L9_2
  L9_2 = L9_2.get_modifier
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  if 1 < L9_2 then
    L10_2 = "#67EF54"
    if L10_2 then
      goto lbl_57
    end
  end
  L10_2 = "#ffffff"
  ::lbl_57::
  L11_2 = ipairs
  L12_2 = L4_2.rewards
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L3_2.apply_modifier
    L17_2 = L15_2.amount
    L18_2 = L9_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L15_2.type
    L18_2 = L1_1.reward_type
    L18_2 = L18_2.festive_item
    if L17_2 == L18_2 then
      L17_2 = application
      L17_2 = L17_2.resources
      L18_2 = L17_2
      L17_2 = L17_2.GetDelayedImage
      L19_2 = "gamedata/art/festive_event/"
      L20_2 = A0_2._reskin
      L21_2 = "/elements_rnd.nxi"
      L19_2 = L19_2 .. L20_2 .. L21_2
      L17_2 = L17_2(L18_2, L19_2)
      L2_2.cards_image = L17_2
      L17_2 = L10_2
      L18_2 = "x"
      L19_2 = L3_1.int_to_string
      L20_2 = L16_2
      L19_2 = L19_2(L20_2)
      L17_2 = L17_2 .. L18_2 .. L19_2
      L2_2.cards_amount = L17_2
    else
      L17_2 = L15_2.type
      L18_2 = L1_1.reward_type
      L18_2 = L18_2.none
      if L17_2 == L18_2 then
        L17_2 = L10_2
        L18_2 = "x"
        L19_2 = L3_1.int_to_string
        L20_2 = L16_2
        L19_2 = L19_2(L20_2)
        L17_2 = L17_2 .. L18_2 .. L19_2
        L2_2.scores_amount = L17_2
        L17_2 = application
        L17_2 = L17_2.resources
        L18_2 = L17_2
        L17_2 = L17_2.GetDelayedImage
        L19_2 = "gamedata/art/festive_event/"
        L20_2 = A0_2._reskin
        L21_2 = "/scores.nxi"
        L19_2 = L19_2 .. L20_2 .. L21_2
        L17_2 = L17_2(L18_2, L19_2)
        L2_2.scores_image = L17_2
      end
    end
  end
  goto lbl_123
  ::lbl_111::
  L8_2 = L1_1.quest_state
  L8_2 = L8_2.taken
  if L5_2 == L8_2 then
    L8_2 = "#0FE7FF"
    L9_2 = TRSTR
    L9_2 = L9_2["season_battle.reward_taken"]
    L8_2 = L8_2 .. L9_2
    L2_2.complete = L8_2
  else
    L8_2 = nil
    return L8_2
  end
  ::lbl_123::
  return L2_2
end

L6_1.get_popup_data = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    return
  end
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "root"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.isTypeOf
    L5_2 = "AnimatedWidget"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L3_2 = 0.2
  L4_2 = A0_2._tab
  L5_2 = A0_2._tab
  L5_2 = L5_2.hide_quests
  L5_2 = L5_2 + 1
  L4_2.hide_quests = L5_2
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
    local L0_3, L1_3
    L0_3 = A0_2._tab
    L1_3 = A0_2._tab
    L1_3 = L1_3.hide_quests
    L1_3 = L1_3 - 1
    L0_3.hide_quests = L1_3
    L0_3 = A0_2._tab
    L0_3 = L0_3.hide_quests
    if L0_3 < 0 then
      L0_3 = A0_2._tab
      L0_3.hide_quests = 0
    end
  end
  
  L6_2.on_end = L8_2
  L6_2[1] = L7_2
  L5_2[1] = L6_2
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

L6_1.hide_anim = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    return
  end
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "root"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.isTypeOf
    L5_2 = "AnimatedWidget"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L3_2 = L2_2.Transform
  L3_2.ScaleX = 0.05
end

L6_1.hide = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    return
  end
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "root"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.isTypeOf
    L5_2 = "AnimatedWidget"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L3_2 = 0.2
  L4_2 = L4_1.build_sequency
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerScaleX
  L9_2 = L2_2.Transform
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 0.05
  L7_2.End = 1
  L7_2[1] = L8_2
  L6_2.time = L3_2
  L6_2[1] = L7_2
  L5_2[1] = L6_2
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

L6_1.show_anim = L10_1
return L6_1
