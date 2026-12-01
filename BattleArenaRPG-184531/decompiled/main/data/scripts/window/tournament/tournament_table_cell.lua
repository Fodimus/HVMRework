local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.player_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = {}
L8_1[1] = "#a75914"
L8_1[2] = "#414549"
L8_1[3] = "#61360e"
L8_1[4] = "#364a69"
L9_1 = L0_1.class
L9_1 = L9_1()
L9_1.width = 114
L9_1.height = 67

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.window = A1_2
  A0_2.layout = A2_2
  A0_2._place = A3_2
  A0_2._rewards = A4_2
  L5_2 = L6_1
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/tournament/reward_popup.layout"
  L9_2 = ""
  L10_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L7_2 = {}
  L7_2.resizable = true
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.reward_popup = L5_2
  L6_2 = A2_2
  L5_2 = A2_2.findWidget
  L7_2 = "root"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L5_2(L6_2, L7_2)
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  A0_2.player = A1_2
  L2_2 = A0_2._animated
  if L2_2 then
    return
  end
  L2_2 = L4_1.instance
  L3_2 = L2_2.tournament
  L5_2 = L3_2
  L4_2 = L3_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "root"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "player_name"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "place_icon_label"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "place_icon_bg"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.findWidget
  L11_2 = "player_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L5_2
  L10_2 = L5_2.findWidget
  L12_2 = "player_score"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L5_2
  L11_2 = L5_2.findWidget
  L13_2 = "player_score_label"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L5_2
  L12_2 = L5_2.findWidget
  L14_2 = "reward_label"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L5_2
  L13_2 = L5_2.findWidget
  L15_2 = "check_mark"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L5_2
  L14_2 = L5_2.findWidget
  L16_2 = "active_frame"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L5_2
  L15_2 = L5_2.findWidget
  L17_2 = "background"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L5_2
  L16_2 = L5_2.findWidget
  L18_2 = "chest_icon"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A0_2._rewards
  if L17_2 then
    L17_2 = A0_2._rewards
    L17_2 = L17_2.chest_reward
    if L17_2 then
      L17_2 = images
      L17_2 = L17_2.icons
      L18_2 = "icon_chest_"
      L19_2 = A0_2._rewards
      L19_2 = L19_2.chest_reward
      L19_2 = L19_2.drop_line
      L18_2 = L18_2 .. L19_2
      L17_2 = L17_2[L18_2]
    end
    if L17_2 then
      L16_2.image = L17_2
    end
    L19_2 = L16_2
    L18_2 = L16_2.eventMouseButtonPressed
    
    function L20_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.reward_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
      L1_3 = A0_2._is_popup_setup
      if not L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.setup_reward_popup
        L3_3 = L17_2
        L4_3 = A0_2._rewards
        L4_3 = L4_3.reward_chest_amount
        L1_3(L2_3, L3_3, L4_3)
        A0_2._is_popup_setup = true
      end
    end
    
    L18_2(L19_2, L20_2)
  else
    L16_2.visible = false
    L17_2 = {}
    L18_2 = L5_2.position
    L18_2 = L18_2.left
    L19_2 = L5_2.size
    L19_2 = L19_2.width
    L18_2 = L18_2 + L19_2
    L19_2 = L6_2.position
    L19_2 = L19_2.left
    L18_2 = L18_2 - L19_2
    L18_2 = L18_2 - 6
    L19_2 = L6_2.size
    L19_2 = L19_2.height
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L6_2.size = L17_2
  end
  L17_2 = L5_1.name_shrinker
  L18_2 = L6_2
  L19_2 = A1_2.name
  if not L19_2 then
    L19_2 = A1_2.uid
  end
  L17_2 = L17_2(L18_2, L19_2)
  L6_2.caption = L17_2
  L17_2 = math
  L17_2 = L17_2.min
  L18_2 = A0_2._place
  L19_2 = 4
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = A0_2._place
  L7_2.caption = L18_2
  L19_2 = L7_2
  L18_2 = L7_2.setProperty
  L20_2 = "TextOutlineColour"
  L21_2 = L8_1[L17_2]
  L18_2(L19_2, L20_2, L21_2)
  L8_2.multistate = L17_2
  L18_2 = L2_1.fill_player_cell
  L19_2 = L9_2
  L20_2 = A1_2
  L18_2(L19_2, L20_2)
  L18_2 = A1_2.battle_finished
  if L18_2 then
    L18_2 = A1_2.battle_finished
    L18_2 = L18_2 == 1
  end
  L13_2.visible = L18_2
  L18_2 = A1_2.scores
  if not L18_2 then
    L18_2 = 0
  end
  L19_2 = A1_2.battle_scores
  if not L19_2 then
    L19_2 = 0
  end
  L20_2 = L0_1.format
  L21_2 = {}
  L22_2 = "#{icon_tournament_points} ${count}"
  L23_2 = L3_1.int_to_string
  L24_2 = L18_2 + L19_2
  L23_2 = L23_2(L24_2)
  L21_2.count = L23_2
  L21_2[1] = L22_2
  L20_2 = L20_2(L21_2)
  L11_2.caption = L20_2
  L20_2 = A1_2.uid
  L21_2 = L2_2.user_id
  if L20_2 == L21_2 then
    L20_2 = TRSTR
    L20_2 = L20_2["chat.user_info.it_is_you"]
    L12_2.caption = L20_2
    L15_2.multistate = 1
    L14_2.visible = true
    A0_2.status = "me"
    L10_2.inheritsPick = false
    L21_2 = L10_2
    L20_2 = L10_2.eventMouseButtonClick
    
    function L22_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_player_score_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L20_2(L21_2, L22_2)
  else
    L14_2.visible = false
    L10_2.inheritsPick = true
    L21_2 = L3_2
    L20_2 = L3_2.get_player_status
    L22_2 = A1_2.uid
    L20_2 = L20_2(L21_2, L22_2)
    if L20_2 == "win" then
      L15_2.multistate = 2
      L21_2 = "#e2c215"
      L22_2 = TRSTR
      L22_2 = L22_2.VICTORY
      L21_2 = L21_2 .. L22_2
      L12_2.caption = L21_2
    elseif L20_2 == "lose" then
      L15_2.multistate = 2
      L21_2 = "#878583"
      L22_2 = TRSTR
      L22_2 = L22_2.FAILED
      L21_2 = L21_2 .. L22_2
      L12_2.caption = L21_2
    else
      L22_2 = L3_2
      L21_2 = L3_2.compare_place
      L23_2 = A0_2._place
      L21_2 = L21_2(L22_2, L23_2)
      L23_2 = L4_2
      L22_2 = L4_2.get_win_avard
      L24_2 = L21_2
      L26_2 = L3_2
      L25_2 = L3_2.calc_league
      L25_2, L26_2, L27_2, L28_2 = L25_2(L26_2)
      L22_2, L23_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
      L15_2.multistate = 1
      L24_2 = L0_1.format
      L25_2 = {}
      L26_2 = TRSTR
      L26_2 = L26_2["tournament.opponent.beating_reward"]
      L27_2 = L3_1.int_to_string
      L28_2 = L23_2
      L27_2 = L27_2(L28_2)
      L25_2.count = L27_2
      L25_2[1] = L26_2
      L24_2 = L24_2(L25_2)
      L12_2.caption = L24_2
    end
    A0_2.status = L20_2
  end
end

L9_1.fill = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2.reward_popup
  L3_2 = L3_2.widget
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "place_taken_label"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "other_rewards"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "chest_reward"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "chest_amount"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["tournament.opponent.place_taken_reward"]
  L11_2 = A0_2._place
  L9_2.place = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L4_2.caption = L8_2
  if A1_2 then
    L6_2.image = A1_2
  else
    L6_2.visible = false
  end
  if A2_2 and 1 < A2_2 then
    L7_2.visible = true
    L8_2 = "x"
    L9_2 = A2_2
    L8_2 = L8_2 .. L9_2
    L7_2.caption = L8_2
  else
    L7_2.visible = false
  end
  L8_2 = ""
  L9_2 = ipairs
  L10_2 = A0_2._rewards
  L10_2 = L10_2.rewards
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L7_1.reward_type
    L14_2 = L14_2._tostring
    L15_2 = L13_2.type
    L14_2 = L14_2[L15_2]
    L15_2 = L8_2
    if L12_2 == 1 then
      L16_2 = ""
      if L16_2 then
        goto lbl_57
      end
    end
    L16_2 = " "
    ::lbl_57::
    L17_2 = "+ "
    L18_2 = TRSTR
    L19_2 = "icon_"
    L20_2 = L14_2
    L19_2 = L19_2 .. L20_2
    L18_2 = L18_2[L19_2]
    L19_2 = "x"
    L20_2 = L13_2.amount
    L8_2 = L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2
  end
  L9_2 = fonts
  L10_2 = L5_2.fontName
  L9_2 = L9_2[L10_2]
  L10_2 = L9_2
  L9_2 = L9_2.GetTextWidth
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L5_2.caption = L8_2
  L10_2 = L6_2.size
  L10_2 = L10_2.width
  L11_2 = L5_2.size
  L11_2 = L11_2.width
  L10_2 = L10_2 + L11_2
  L11_2 = L6_2.visible
  if L11_2 then
    L11_2 = L6_2.size
    L11_2 = L11_2.width
    if L11_2 then
      goto lbl_88
    end
  end
  L11_2 = 0
  ::lbl_88::
  L11_2 = L11_2 + L9_2
  L12_2 = L10_2 - L11_2
  L12_2 = L12_2 / 2
  L13_2 = A0_2.reward_popup
  L13_2 = L13_2._origin
  L13_2 = L13_2.top
  if 0 < L13_2 then
    L13_2 = -1
    if L13_2 then
      goto lbl_100
    end
  end
  L13_2 = 1
  ::lbl_100::
  L15_2 = L3_2
  L14_2 = L3_2.getUserString
  L16_2 = "PositionalContentOffset"
  L14_2 = L14_2(L15_2, L16_2)
  L13_2 = L13_2 * L14_2
  L14_2 = {}
  L15_2 = L9_2
  L16_2 = L5_2.size
  L16_2 = L16_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L5_2.size = L14_2
  L14_2 = {}
  L15_2 = L5_2.position
  L15_2 = L15_2.left
  L15_2 = L15_2 + L12_2
  L16_2 = L5_2.position
  L16_2 = L16_2.top
  L16_2 = L16_2 + L13_2
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L5_2.position = L14_2
  L14_2 = {}
  L15_2 = L6_2.position
  L15_2 = L15_2.left
  L15_2 = L15_2 + L12_2
  L16_2 = L6_2.position
  L16_2 = L16_2.top
  L16_2 = L16_2 + L13_2
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L6_2.position = L14_2
  L14_2 = {}
  L15_2 = L4_2.position
  L15_2 = L15_2.left
  L16_2 = L4_2.position
  L16_2 = L16_2.top
  L16_2 = L16_2 + L13_2
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L4_2.position = L14_2
end

L9_1.setup_reward_popup = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._animated
  if L1_2 then
    L1_2 = A0_2._animated
    if L1_2 == "show" then
      return
  end
  else
    L1_2 = A0_2.player
    if not L1_2 then
      A0_2._animated = "show"
      L1_2 = A0_2.layout
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "animate_root"
      L1_2 = L1_2(L2_2, L3_2)
      if L1_2 then
        L2_2 = L1_2.Transform
        L2_2.ScaleY = 0.05
        L2_2 = L1_2.Color
        L2_2.Alpha = 0
      end
    else
      A0_2._animated = "change"
    end
  end
end

L9_1.start_animate = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "animate_root"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2._animated
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.start_animate
    L3_2(L4_2)
  end
  A0_2.player = A1_2
  L3_2 = 0.2
  L4_2 = A0_2._animate_processor
  if L4_2 then
    L4_2 = L2_2.Thread
    L5_2 = L4_2
    L4_2 = L4_2.RemoveThread
    L6_2 = A0_2._animate_processor
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2._animated
  if L4_2 == "show" then
    A0_2._animated = nil
    L5_2 = A0_2
    L4_2 = A0_2.fill
    L6_2 = A0_2.player
    L4_2(L5_2, L6_2)
    L4_2 = L1_1.build_sequency
    L5_2 = {}
    L6_2 = A0_2._animate_processor
    L5_2.processor = L6_2
    L6_2 = {}
    L7_2 = {}
    L8_2 = {}
    L9_2 = Sandbox
    L9_2 = L9_2.ControllerScaleY
    L10_2 = L2_2.Transform
    L9_2 = L9_2(L10_2)
    L8_2.Begin = 0.05
    L8_2.End = 1
    L8_2[1] = L9_2
    L9_2 = {}
    L10_2 = Sandbox
    L10_2 = L10_2.ControllerAlpha
    L11_2 = L2_2.Color
    L10_2 = L10_2(L11_2)
    L9_2.Begin = 0.05
    L9_2.End = 1
    L9_2[1] = L10_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.time = L3_2
    L6_2[1] = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    A0_2._animate_processor = L4_2
  else
    L4_2 = L1_1.build_sequency
    L5_2 = {}
    L6_2 = A0_2._animate_processor
    L5_2.processor = L6_2
    L6_2 = {}
    L7_2 = {}
    L8_2 = Sandbox
    L8_2 = L8_2.ControllerScaleY
    L9_2 = L2_2.Transform
    L8_2 = L8_2(L9_2)
    L7_2.Begin = 1
    L7_2.End = 0.05
    L7_2[1] = L8_2
    L6_2.time = L3_2
    
    function L8_2()
      local L0_3, L1_3, L2_3
      A0_2._animated = nil
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill
      L2_3 = A0_2.player
      L0_3(L1_3, L2_3)
    end
    
    L6_2.on_end = L8_2
    L6_2[1] = L7_2
    L7_2 = {}
    L8_2 = {}
    L9_2 = Sandbox
    L9_2 = L9_2.ControllerScaleY
    L10_2 = L2_2.Transform
    L9_2 = L9_2(L10_2)
    L8_2.Begin = 0.05
    L8_2.End = 1
    L8_2[1] = L9_2
    L7_2.time = L3_2
    L7_2[1] = L8_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2 = L4_2(L5_2)
    A0_2._animate_processor = L4_2
  end
  L4_2 = A0_2._animate_processor
  L5_2 = L4_2
  L4_2 = L4_2.Start
  L4_2(L5_2)
  L4_2 = L2_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = A0_2._animate_processor
  L4_2(L5_2, L6_2)
end

L9_1.animate_change = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._animated
  if L2_2 then
    return
  end
  L2_2 = A0_2.status
  if L2_2 ~= "none" then
    L2_2 = A0_2.status
    if L2_2 ~= "me" then
      goto lbl_16
    end
  end
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.on_player_click
  L4_2 = A0_2.player
  L2_2(L3_2, L4_2)
  goto lbl_27
  ::lbl_16::
  L2_2 = A0_2.window
  L2_2 = L2_2.item_popup
  if L2_2 then
    L2_2 = A0_2.window
    L2_2 = L2_2.item_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["tournament.already_attacked"]
    L2_2(L3_2, L4_2, L5_2)
  end
  ::lbl_27::
end

L9_1.on_click = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.window
  L2_2 = L2_2.item_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["tournament.tournament_points_descr"]
  L2_2(L3_2, L4_2, L5_2)
end

L9_1.on_player_score_click = L10_1
return L9_1
