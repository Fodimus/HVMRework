local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle_dialog"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.anim.edge_show"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.dialog_popup"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = 1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.widget
  L4_2.inheritsPick = true
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "content"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._bottom_panel = L4_2
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "top_panel"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._top_panel = L4_2
end

L5_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = ui_event_sound
  L2_2 = "show_hide_gui"
  L1_2(L2_2)
  L1_2 = A0_2._bottom_panel
  L1_2 = L1_2.top
  L6_1.bottom = L1_2
  L1_2 = A0_2._top_panel
  L1_2 = L1_2.top
  L6_1.top = L1_2
  L1_2 = L2_1.hide_down
  L2_2 = A0_2._bottom_panel
  L3_2 = L7_1
  L1_2(L2_2, L3_2)
  L1_2 = L2_1.hide_up
  L2_2 = A0_2._top_panel
  L3_2 = L7_1
  L1_2(L2_2, L3_2)
end

L5_1.hide_panels = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = ui_event_sound
  L2_2 = "show_hide_gui"
  L1_2(L2_2)
  L1_2 = L6_1
  if L1_2 then
    L1_2 = L6_1.bottom
    if L1_2 then
      L1_2 = A0_2._bottom_panel
      L2_2 = MyGUI
      L2_2 = L2_2.IntPoint
      L3_2 = A0_2._bottom_panel
      L3_2 = L3_2.left
      L4_2 = L6_1.bottom
      L2_2 = L2_2(L3_2, L4_2)
      L1_2.position = L2_2
    end
  end
  L1_2 = L6_1
  if L1_2 then
    L1_2 = L6_1.top
    if L1_2 then
      L1_2 = A0_2._top_panel
      L2_2 = MyGUI
      L2_2 = L2_2.IntPoint
      L3_2 = A0_2._top_panel
      L3_2 = L3_2.left
      L4_2 = L6_1.top
      L2_2 = L2_2(L3_2, L4_2)
      L1_2.position = L2_2
    end
  end
  L1_2 = {}
  L6_1 = L1_2
  L1_2 = L2_1.show_drop_up
  L2_2 = A0_2._bottom_panel
  L3_2 = L7_1
  L1_2(L2_2, L3_2)
  L1_2 = L2_1.show_drop_down
  L2_2 = A0_2._top_panel
  L3_2 = L7_1
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.scene
  if L1_2 then
    L1_2 = A0_2.widget
    L1_2.inheritsPick = true
    L1_2 = A0_2.scene
    L2_2 = L1_2
    L1_2 = L1_2.start_thread
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = L0_1.pause
      L1_3 = L7_1
      L1_3 = 2 * L1_3
      L0_3(L1_3)
      L0_3 = A0_2.widget
      L0_3.inheritsPick = false
    end
    
    L1_2(L2_2, L3_2)
  end
end

L5_1.show_panels = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.clear_gui
  L2_2(L3_2)
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.show
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2[1]
  if not L2_2 then
    L2_2 = A0_2.widget
    L2_2.inheritsPick = true
    L3_2 = A0_2
    L2_2 = A0_2.clear_gui
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_panels
  L2_2(L3_2)
end

L5_1.show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.widget
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "content"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L3_2 = L1_2.width
  L4_2 = 86
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.size = L2_2
end

L5_1.resize = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.hide_speaker_bubble
  L1_2(L2_2)
  L1_2 = A0_2.widget
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_art"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.object
  if L2_2 then
    L2_2 = L1_2.object
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
    L1_2.object = nil
    A0_2.root_h = nil
  end
  L2_2 = A0_2.widget
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "enemy_art"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.object
  if L3_2 then
    L3_2 = L2_2.object
    L4_2 = L3_2
    L3_2 = L3_2.Clear
    L3_2(L4_2)
    L2_2.object = nil
    A0_2.root_e = nil
  end
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = ""
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "descr"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = ""
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "continue"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = ""
end

L5_1.clear_gui = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.speaker_bubble
  if L1_2 then
    L1_2 = A0_2.speaker_bubble
    L1_2 = L1_2.fader
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L5_1.hide_speaker_bubble = L8_1
L8_1 = {}
L9_1 = {}
L10_1 = 40
L11_1 = 5
L12_1 = -25
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L8_1[2] = L9_1
L9_1 = {}
L10_1 = 20
L11_1 = 0
L12_1 = -20
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L8_1[45] = L9_1
L9_1 = {}
L10_1 = 35
L11_1 = 10
L12_1 = -30
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L8_1[1] = L9_1
L9_1 = {}
L10_1 = 35
L11_1 = 5
L12_1 = -25
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L8_1[582] = L9_1
L9_1 = {}
L10_1 = 30
L11_1 = -20
L12_1 = -25
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L8_1[50] = L9_1
L9_1 = {}
L10_1 = 35
L11_1 = 5
L12_1 = -25
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L8_1[516] = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.hide_speaker_bubble
  L2_2(L3_2)
  L2_2 = A1_2.speaker
  if L2_2 then
    L3_2 = L2_2.delegate
    if L3_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L3_2 = A0_2.speaker_bubble
  if not L3_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/battle/npc_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.ui
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L4_2 = L4_1
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    A0_2.speaker_bubble = L4_2
  end
  L3_2 = A0_2.speaker_bubble
  L3_2 = L3_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bubble_image"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = L3_2.width
  L5_2 = L5_2 / 2
  L6_2 = L3_2.height
  L6_2 = L6_2 / 2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Origin = L4_2
  L4_2 = L3_2.Transform
  L5_2 = L2_2.direction
  if L5_2 == -1 then
    L5_2 = -1
    if L5_2 then
      goto lbl_48
    end
  end
  L5_2 = 1
  ::lbl_48::
  L4_2.ScaleX = L5_2
  L4_2 = L2_2.delegate
  L5_2 = L4_2.root
  L6_2 = L5_2
  L5_2 = L5_2.LocalToGlobal
  L8_2 = L4_2
  L7_2 = L4_2.get_speech_pos
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = L2_2.def
  L6_2 = L6_2.id
  L6_2 = L8_1[L6_2]
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L6_2[1]
  if not L7_2 then
    L7_2 = 20
  end
  L8_2 = L6_2[2]
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = L2_2.direction
  if L9_2 == -1 then
    L9_2 = L6_2[3]
    L8_2 = L9_2 or L8_2
    if not L9_2 then
      L8_2 = 0
    end
  end
  L9_2 = A0_2.speaker_bubble
  L10_2 = L9_2
  L9_2 = L9_2.show
  L11_2 = {}
  L12_2 = L5_2.x
  L12_2 = L12_2 + L8_2
  L11_2.x = L12_2
  L12_2 = L5_2.y
  L12_2 = L12_2 + L7_2
  L11_2.y = L12_2
  L9_2(L10_2, L11_2)
end

L5_1.show_speaker_bubble = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.hide_speaker_bubble
  L1_2(L2_2)
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.hide = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.speaker_bubble
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.hide_speaker_bubble
    L1_2(L2_2)
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.speaker_bubble
    L3_2 = L3_2.widget
    L1_2(L2_2, L3_2)
    A0_2.speaker_bubble = nil
  end
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.discard = L9_1
L9_1 = {}
L10_1 = {}
L11_1 = {}
L12_1 = 596
L13_1 = 949
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_1_1 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 599
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_1_2 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 713
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_1_3 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 555
L13_1 = 930
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_1_4 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 759
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_1_5 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 632
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_1_6 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 697
L13_1 = 939
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_1_7 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 525
L13_1 = 869
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_2_1 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 545
L13_1 = 842
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_2_2 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 547
L13_1 = 861
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_2_3 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 500
L13_1 = 869
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_2_4 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 530
L13_1 = 847
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_2_5 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 567
L13_1 = 850
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_2_6 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 590
L13_1 = 941
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_45_1 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 673
L13_1 = 911
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_45_2 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 675
L13_1 = 868
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_45_3 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 950
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L10_1.scale = 0.8
L11_1 = {}
L12_1 = -110
L13_1 = 50
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.ofset = L11_1
L9_1.unit_45_4 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 950
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L10_1.scale = 0.8
L11_1 = {}
L12_1 = 110
L13_1 = 50
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.ofset = L11_1
L9_1.unit_45_5 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 950
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L10_1.scale = 0.8
L11_1 = {}
L12_1 = -110
L13_1 = 50
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.ofset = L11_1
L9_1.unit_45_6 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 950
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L11_1 = {}
L12_1 = -220
L13_1 = 0
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.ofset = L11_1
L9_1.unit_50_1 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 950
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L11_1 = {}
L12_1 = -220
L13_1 = 0
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.ofset = L11_1
L9_1.unit_50_2 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 683
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_582_1 = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = 637
L13_1 = 950
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.origin = L11_1
L9_1.unit_516_1 = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.Start
  L2_2(L3_2)
  L2_2 = A0_2.scene
  L2_2 = L2_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.start_processor = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_speaker_bubble
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.hide_speaker_bubble
    L2_2(L3_2)
  end
  if A1_2 then
    L2_2 = A1_2.art_path
    if L2_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L2_2 = A1_2.hero_unit_name
  L3_2 = A1_2.enemy_unit_name
  L4_2 = nil
  L5_2 = nil
  L6_2 = nil
  L7_2 = nil
  L8_2 = nil
  L9_2 = nil
  L10_2 = nil
  L11_2 = nil
  L12_2 = A0_2.hero_cont_prev
  L13_2 = A0_2.enemy_cont_prev
  L14_2 = A0_2.prev_hero
  L14_2 = L14_2 == L2_2
  L15_2 = A0_2.prev_enemy
  L15_2 = L15_2 == L3_2
  if L12_2 and not L14_2 then
    L16_2 = L0_1.new
    L17_2 = {}
    L18_2 = Sandbox
    L18_2 = L18_2.ControllerAlpha
    L20_2 = L12_2
    L19_2 = L12_2.GetColorModificator
    L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L19_2(L20_2)
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L17_2.Begin = 1
    L17_2.End = 0
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L4_2 = L16_2
    L16_2 = L0_1.new
    L17_2 = {}
    L18_2 = Sandbox
    L18_2 = L18_2.Processor
    L18_2 = L18_2()
    L17_2.Time = 0.5
    L17_2.Controller = L4_2
    
    function L19_2()
      local L0_3, L1_3, L2_3
      L0_3 = L12_2
      if L0_3 then
        L0_3 = L12_2
        L1_3 = L0_3
        L0_3 = L0_3.Clear
        L0_3(L1_3)
        L0_3 = A0_2.hero_cont_prev
        L1_3 = L12_2
        if L0_3 == L1_3 then
          A0_2.hero_cont_prev = nil
        end
        L0_3 = A0_2.root_h
        if L0_3 then
          L0_3 = A0_2.root_h
          L1_3 = L0_3
          L0_3 = L0_3.RemoveObject
          L2_3 = L12_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L17_2.OnEnd = L19_2
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L6_2 = L16_2
    L17_2 = A0_2
    L16_2 = A0_2.start_processor
    L18_2 = L6_2
    L16_2(L17_2, L18_2)
  end
  if L13_2 and not L15_2 then
    L16_2 = L0_1.new
    L17_2 = {}
    L18_2 = Sandbox
    L18_2 = L18_2.ControllerAlpha
    L20_2 = L13_2
    L19_2 = L13_2.GetColorModificator
    L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L19_2(L20_2)
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L17_2.Begin = 1
    L17_2.End = 0
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L8_2 = L16_2
    L16_2 = L0_1.new
    L17_2 = {}
    L18_2 = Sandbox
    L18_2 = L18_2.Processor
    L18_2 = L18_2()
    L17_2.Time = 0.5
    L17_2.Controller = L8_2
    
    function L19_2()
      local L0_3, L1_3, L2_3
      L0_3 = L13_2
      if L0_3 then
        L0_3 = L13_2
        L1_3 = L0_3
        L0_3 = L0_3.Clear
        L0_3(L1_3)
        L0_3 = A0_2.enemy_cont_prev
        L1_3 = L13_2
        if L0_3 == L1_3 then
          A0_2.enemy_cont_prev = nil
        end
        L0_3 = A0_2.root_e
        if L0_3 then
          L0_3 = A0_2.root_e
          L1_3 = L0_3
          L0_3 = L0_3.RemoveObject
          L2_3 = L13_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L17_2.OnEnd = L19_2
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L10_2 = L16_2
    L17_2 = A0_2
    L16_2 = A0_2.start_processor
    L18_2 = L10_2
    L16_2(L17_2, L18_2)
  end
  L16_2 = A0_2.widget
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "hero_art"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A0_2.root_h
  if not L17_2 then
    L17_2 = Sandbox
    L17_2 = L17_2.ContainerShader
    L17_2 = L17_2()
    L16_2.object = L17_2
    A0_2.root_h = L17_2
    L18_2 = shaders
    L18_2 = L18_2.fade
    L19_2 = L18_2
    L18_2 = L18_2.Clone
    L18_2 = L18_2(L19_2)
    L17_2.Shader = L18_2
    L18_2 = L17_2.Shader
    L19_2 = L18_2
    L18_2 = L18_2.GetFloatUniform
    L20_2 = "fade"
    L18_2 = L18_2(L19_2, L20_2)
    L18_2.Value = 0
  end
  L17_2 = A1_2.art_path
  if L2_2 then
    L18_2 = A0_2.root_h
    L19_2 = nil
    L20_2 = A0_2.prev_hero
    if L20_2 == L2_2 then
      L20_2 = A0_2.hero_cont_prev
      if L20_2 then
        L19_2 = A0_2.hero_cont_prev
    end
    else
      L21_2 = A0_2
      L20_2 = A0_2.load_art
      L22_2 = L17_2
      L23_2 = L2_2
      L24_2 = false
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
      L19_2 = L20_2
    end
    if L19_2 then
      L21_2 = L18_2
      L20_2 = L18_2.AddObject
      L22_2 = L19_2
      L20_2(L21_2, L22_2)
      L20_2 = L18_2.Shader
      L21_2 = L20_2
      L20_2 = L20_2.GetFloatUniform
      L22_2 = "fade"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = A1_2.is_hero
      if L21_2 then
        L21_2 = 0
        if L21_2 then
          goto lbl_149
        end
      end
      L21_2 = 1
      ::lbl_149::
      L20_2.Value = L21_2
      L21_2 = L0_1.new
      L22_2 = {}
      L23_2 = Sandbox
      L23_2 = L23_2.ControllerAlpha
      L25_2 = L19_2
      L24_2 = L19_2.GetColorModificator
      L24_2, L25_2, L26_2 = L24_2(L25_2)
      L23_2 = L23_2(L24_2, L25_2, L26_2)
      L22_2.Begin = 0
      L22_2.End = 1
      L22_2[1] = L23_2
      L21_2 = L21_2(L22_2)
      L5_2 = L21_2
      L21_2 = L0_1.new
      L22_2 = {}
      L23_2 = Sandbox
      L23_2 = L23_2.Processor
      L23_2 = L23_2()
      L22_2.Time = 0.5
      L22_2.Controller = L5_2
      
      function L24_2()
        local L0_3, L1_3
        L0_3 = L12_2
        if L0_3 then
          L0_3 = L12_2
          L1_3 = L19_2
          if L0_3 ~= L1_3 then
            L0_3 = L12_2
            L1_3 = L0_3
            L0_3 = L0_3.Clear
            L0_3(L1_3)
            L0_3 = A0_2.hero_cont_prev
            L1_3 = L12_2
            if L0_3 == L1_3 then
              A0_2.hero_cont_prev = nil
            end
          end
        end
      end
      
      L22_2.OnEnd = L24_2
      L22_2[1] = L23_2
      L21_2 = L21_2(L22_2)
      L7_2 = L21_2
      A0_2.hero_cont_prev = L19_2
      A0_2.prev_hero = L2_2
      L22_2 = A0_2
      L21_2 = A0_2.start_processor
      L23_2 = L7_2
      L21_2(L22_2, L23_2)
    end
  end
  L18_2 = A0_2.widget
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "enemy_art"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = A0_2.root_e
  if not L19_2 then
    L19_2 = Sandbox
    L19_2 = L19_2.ContainerShader
    L19_2 = L19_2()
    L18_2.object = L19_2
    A0_2.root_e = L19_2
    L20_2 = shaders
    L20_2 = L20_2.fade
    L21_2 = L20_2
    L20_2 = L20_2.Clone
    L20_2 = L20_2(L21_2)
    L19_2.Shader = L20_2
    L20_2 = L19_2.Shader
    L21_2 = L20_2
    L20_2 = L20_2.GetFloatUniform
    L22_2 = "fade"
    L20_2 = L20_2(L21_2, L22_2)
    L20_2.Value = 0
  end
  if L3_2 then
    L19_2 = A0_2.root_e
    L21_2 = A0_2
    L20_2 = A0_2.load_art
    L22_2 = L17_2
    L23_2 = L3_2
    L24_2 = true
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    if L20_2 then
      L22_2 = L19_2
      L21_2 = L19_2.AddObject
      L23_2 = L20_2
      L21_2(L22_2, L23_2)
      L21_2 = L19_2.Shader
      L22_2 = L21_2
      L21_2 = L21_2.GetFloatUniform
      L23_2 = "fade"
      L21_2 = L21_2(L22_2, L23_2)
      L22_2 = A1_2.is_hero
      if L22_2 then
        L22_2 = 1
        if L22_2 then
          goto lbl_226
        end
      end
      L22_2 = 0
      ::lbl_226::
      L21_2.Value = L22_2
      L22_2 = L0_1.new
      L23_2 = {}
      L24_2 = Sandbox
      L24_2 = L24_2.ControllerAlpha
      L26_2 = L20_2
      L25_2 = L20_2.GetColorModificator
      L25_2, L26_2 = L25_2(L26_2)
      L24_2 = L24_2(L25_2, L26_2)
      L23_2.Begin = 0
      L23_2.End = 1
      L23_2[1] = L24_2
      L22_2 = L22_2(L23_2)
      L9_2 = L22_2
      L22_2 = L0_1.new
      L23_2 = {}
      L24_2 = Sandbox
      L24_2 = L24_2.Processor
      L24_2 = L24_2()
      L23_2.Time = 0.5
      L23_2.Controller = L9_2
      
      function L25_2()
        local L0_3, L1_3
        L0_3 = L13_2
        if L0_3 then
          L0_3 = L13_2
          L1_3 = L20_2
          if L0_3 ~= L1_3 then
            L0_3 = L13_2
            L1_3 = L0_3
            L0_3 = L0_3.Clear
            L0_3(L1_3)
            L0_3 = A0_2.enemy_cont_prev
            L1_3 = L13_2
            if L0_3 == L1_3 then
              A0_2.enemy_cont_prev = nil
            end
          end
        end
      end
      
      L23_2.OnEnd = L25_2
      L23_2[1] = L24_2
      L22_2 = L22_2(L23_2)
      L11_2 = L22_2
      A0_2.enemy_cont_prev = L20_2
      A0_2.prev_enemy = L3_2
      L23_2 = A0_2
      L22_2 = A0_2.start_processor
      L24_2 = L11_2
      L22_2(L23_2, L24_2)
    end
  end
  L19_2 = A1_2.is_hero
  if L19_2 then
    L19_2 = "#ffc548"
    if L19_2 then
      goto lbl_264
    end
  end
  L19_2 = "#ff2419"
  ::lbl_264::
  L20_2 = A0_2.widget
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "name"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L19_2
  L22_2 = A1_2.name
  L23_2 = "#ffffff"
  L21_2 = L21_2 .. L22_2 .. L23_2
  L20_2.caption = L21_2
end

L5_1.update_gui = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = 0.25
  L5_2 = L3_1.create_delayed_container
  L6_2 = {}
  L7_2 = {}
  L8_2 = 0
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L6_2.scale = 0.5
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L9_1[A2_2]
  L9_2 = {}
  L10_2 = 0
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  if L8_2 then
    L10_2 = L8_2.ofset
    if not L10_2 then
      L10_2 = {}
      L11_2 = 0
      L12_2 = 0
      L10_2[1] = L11_2
      L10_2[2] = L12_2
    end
    if A3_2 then
      L11_2 = L8_2.origin
      L11_2 = L11_2[1]
      if L11_2 then
        goto lbl_42
      end
    end
    L11_2 = 0
    ::lbl_42::
    L9_2[1] = L11_2
    L11_2 = L8_2.origin
    L11_2 = L11_2[2]
    L11_2 = L11_2 * 0.5
    L9_2[2] = L11_2
    L11_2 = L9_2[1]
    L12_2 = L10_2[1]
    L11_2 = L11_2 + L12_2
    L9_2[1] = L11_2
    L11_2 = L9_2[2]
    L12_2 = L10_2[2]
    L11_2 = L11_2 + L12_2
    L9_2[2] = L11_2
    L11_2 = L8_2.scale
    if L11_2 then
      L11_2 = L8_2.scale
      L4_2 = L4_2 * L11_2
    end
  end
  L10_2 = L0_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.Sprite
  L12_2 = L12_2()
  L11_2.Image = L7_2
  L13_2 = {}
  L14_2 = L9_2[1]
  L14_2 = -L14_2
  L15_2 = L9_2[2]
  L15_2 = -L15_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.Pos = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L12_2 = L5_2
  L11_2 = L5_2.AddObject
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L6_2.Scale = L4_2
  if A3_2 then
    L11_2 = L6_2.ScaleX
    L11_2 = -L11_2
    L6_2.ScaleX = L11_2
  end
  return L5_2
end

L5_1.load_art = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.show_next
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._timer
  if L1_2 then
    L1_2 = ui_event_sound
    L2_2 = "tab_change"
    L1_2(L2_2)
  end
end

L5_1.show_next = L10_1
return L5_1
