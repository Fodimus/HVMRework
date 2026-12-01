local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.base_stage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.mr_stat"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "platform.social"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = "MainScene"
  L3_2 = "CampaignScene"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2._scene = L1_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L6_1.check_start = L7_1
L7_1 = 19
L8_1 = L3_1.initial_world_heroes
L8_1 = L8_1.by_no
L8_1 = L8_1[1]
L8_1 = L8_1.id

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "client.context"
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.current_scene
  L3_2 = L2_1.current_scene
  L3_2 = L3_2.name
  if L3_2 ~= "CampaignScene" then
    L3_2 = L2_1
    L4_2 = L3_2
    L3_2 = L3_2.present
    L5_2 = "CampaignScene"
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  A0_2.scene = L2_2
  L3_2 = L2_2.gui
  L4_2 = L3_2.enabled
  L3_2.enabled = false
  L5_2 = L2_1.current_scene
  L5_2 = L5_2.map
  L5_2 = L5_2.on_mouse_down
  L6_2 = L2_2.map
  
  function L7_2()
    local L0_3, L1_3
  end
  
  L6_2.on_mouse_down = L7_2
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = L2_2.map
    L1_3 = L5_2
    L0_3.on_mouse_down = L1_3
  end
  
  L7_2 = application
  L7_2 = L7_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L4_2
    L3_2.enabled = L0_3
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "choose_side"
    L3_3.k1 = "start"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_battle_dialog
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_choose_side_offer
    L2_3 = L1_2
    L0_3(L1_3, L2_3)
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "choose_side"
    L3_3.k1 = "1"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L4_1
    L1_3 = L0_3
    L0_3 = L0_3.stat_whole_tutorial_done
    L0_3(L1_3)
    L0_3 = L6_2
    L0_3()
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.complete
    L0_3(L1_3)
    L0_3 = L5_1
    if L0_3 then
      L0_3 = L5_1.send_tutorial_stat
      if L0_3 then
        L0_3 = L5_1.send_tutorial_stat
        L1_3 = "completed"
        L0_3(L1_3)
      end
    end
    L0_3 = L5_1
    if L0_3 then
      L0_3 = L5_1.send_gameplay_event
      if L0_3 then
        L0_3 = L5_1.send_gameplay_event
        L1_3 = "stop"
        L0_3(L1_3)
      end
    end
    L0_3 = L2_2.map
    L1_3 = L0_3
    L0_3 = L0_3.on_chapter_selected
    L2_3 = 1
    L0_3(L1_3, L2_3)
    while true do
      L0_3 = L2_2.select_stage_gui
      if L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
  end
  
  L7_2(L8_2, L9_2)
end

L6_1.start = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.show_dialog
  L3_2 = {}
  L4_2 = {}
  L5_2 = L3_1.units
  L5_2 = L5_2.by_id
  L6_2 = L8_1
  L5_2 = L5_2[L6_2]
  L4_2.def = L5_2
  L3_2.hero = L4_2
  L4_2 = {}
  L5_2 = L3_1.units
  L5_2 = L5_2.by_id
  L6_2 = L7_1
  L5_2 = L5_2[L6_2]
  L4_2.def = L5_2
  L3_2.enemy = L4_2
  L1_2(L2_2, L3_2)
end

L6_1.show_battle_dialog = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.npc_battle_dialog
  if not L2_2 then
    L2_2 = require
    L3_2 = "battle.battle_dialog"
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.scene
    L3_2 = L3_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "_Main"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/battle/dialog_battle_popup.layout"
    L8_2 = ""
    L9_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L6_2 = A0_2.scene
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    A0_2.npc_battle_dialog = L4_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.parse_dialog_data
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.put_to_scene
  L5_2 = A0_2.scene
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.wait_close
  L3_2(L4_2)
end

L6_1.show_dialog = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = A1_2.hero
  L3_2 = L3_2.def
  L3_2 = L3_2.id
  L4_2 = require
  L5_2 = "client.context"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.heroes
  L5_2 = L5_2[L3_2]
  L6_2 = L5_2
  L5_2 = L5_2.dump
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.active_skin
  if L6_2 then
    L6_2 = L3_1.skins
    L6_2 = L6_2.by_id
    L7_2 = L5_2.active_skin
    L6_2 = L6_2[L7_2]
    if L6_2 then
      goto lbl_24
    end
  end
  L6_2 = nil
  ::lbl_24::
  L7_2 = {}
  if L6_2 then
    L8_2 = L6_2.icon
    L7_2.hero_unit_name = L8_2
  else
    L8_2 = A1_2.hero
    L7_2.hero = L8_2
  end
  L8_2 = A1_2.enemy
  L7_2.enemy = L8_2
  L8_2 = TRSTR
  L8_2 = L8_2["tutorial.open_campaign.boss_speech_offer"]
  L7_2.text = L8_2
  L8_2 = TRSTR
  L9_2 = "hero."
  L10_2 = A1_2.enemy
  L10_2 = L10_2.def
  L10_2 = L10_2.id
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L7_2.name = L8_2
  L7_2.is_hero = false
  L8_2 = A1_2.enemy
  L7_2.speker = L8_2
  L2_2[1] = L7_2
  L8_2 = {}
  if L6_2 then
    L9_2 = L6_2.icon
    L8_2.hero_unit_name = L9_2
  else
    L9_2 = A1_2.hero
    L8_2.hero = L9_2
  end
  L9_2 = A1_2.enemy
  L8_2.enemy = L9_2
  L9_2 = TRSTR
  L9_2 = L9_2["tutorial.open_campaign.thunder_speech_offer"]
  L8_2.text = L9_2
  L9_2 = TRSTR
  L10_2 = "hero."
  L11_2 = A1_2.hero
  L11_2 = L11_2.def
  L11_2 = L11_2.id
  L12_2 = ".name"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L8_2.name = L9_2
  L8_2.is_hero = true
  L9_2 = A1_2.hero
  L8_2.speker = L9_2
  L2_2[2] = L8_2
  return L2_2
end

L6_1.parse_dialog_data = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = require
  L3_2 = "client.actions.special_actions"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.choose_side
  L5_2 = L3_2
  L4_2 = L3_2.get
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = require
    L6_2 = "window.choose_side.choose_side_modal"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L6_2 = L6_2()
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.wait_close
    L7_2(L8_2)
  end
end

L6_1.show_choose_side_offer = L9_1
return L6_1
