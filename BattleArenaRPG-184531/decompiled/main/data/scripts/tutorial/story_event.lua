local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._scene = "CampaignScene"
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A1_2.model
    L3_2 = L3_2.actions
    L3_2 = L3_2.story_event
    L4_2 = L3_2
    L3_2 = L3_2.is_active
    L5_2 = L2_2
    return L3_2(L4_2, L5_2)
  end
end

L5_1.check_start = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.current_scene
  L2_2 = L2_1.current_scene
  L2_2 = L2_2.name
  if L2_2 ~= "CampaignScene" then
    L2_2 = L2_1
    L3_2 = L2_2
    L2_2 = L2_2.present
    L4_2 = "CampaignScene"
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
  end
  A0_2.scene = L1_2
  L2_2 = L2_1.current_scene
  L2_2 = L2_2.map
  L2_2 = L2_2.on_mouse_down
  L3_2 = L1_2.map
  
  function L4_2()
    local L0_3, L1_3
  end
  
  L3_2.on_mouse_down = L4_2
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = L1_2.map
    L1_3 = L2_2
    L0_3.on_mouse_down = L1_3
  end
  
  L5_2 = L1_2
  L4_2 = L1_2.drop_modals
  L4_2(L5_2)
  L4_2 = application
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "story_event"
    L3_3.k1 = "start"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_battle_dialog
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_story_event
    L0_3(L1_3)
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "story_event"
    L3_3.k1 = "end"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L4_1
    L1_3 = L0_3
    L0_3 = L0_3.stat_whole_tutorial_done
    L0_3(L1_3)
    L0_3 = L3_2
    L0_3()
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.complete
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
end

L5_1.start = L6_1
L6_1 = 19
L7_1 = L3_1.initial_world_heroes
L7_1 = L7_1.by_no
L7_1 = L7_1[1]
L7_1 = L7_1.id

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.show_dialog
  L3_2 = {}
  L4_2 = {}
  L5_2 = L3_1.units
  L5_2 = L5_2.by_id
  L6_2 = L7_1
  L5_2 = L5_2[L6_2]
  L4_2.def = L5_2
  L3_2.hero = L4_2
  L4_2 = {}
  L5_2 = L3_1.units
  L5_2 = L5_2.by_id
  L6_2 = L6_1
  L5_2 = L5_2[L6_2]
  L4_2.def = L5_2
  L3_2.enemy = L4_2
  L1_2(L2_2, L3_2)
end

L5_1.show_battle_dialog = L8_1

function L8_1(A0_2, A1_2)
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
  L3_2 = L3_2.show
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.put_to_scene
  L5_2 = A0_2.scene
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.wait_close
  L3_2(L4_2)
end

L5_1.show_dialog = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L8_2 = L8_2["tutorial.story_event.thunder_speech_1"]
  L7_2.text = L8_2
  L8_2 = TRSTR
  L9_2 = "hero."
  L10_2 = A1_2.hero
  L10_2 = L10_2.def
  L10_2 = L10_2.id
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L7_2.name = L8_2
  L7_2.is_hero = true
  L8_2 = A1_2.hero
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
  L9_2 = L9_2["tutorial.story_event.boss_speech"]
  L8_2.text = L9_2
  L9_2 = TRSTR
  L10_2 = "hero."
  L11_2 = A1_2.enemy
  L11_2 = L11_2.def
  L11_2 = L11_2.id
  L12_2 = ".name"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L8_2.name = L9_2
  L8_2.is_hero = false
  L9_2 = A1_2.enemy
  L8_2.speker = L9_2
  L2_2[2] = L8_2
  L9_2 = {}
  if L6_2 then
    L10_2 = L6_2.icon
    L9_2.hero_unit_name = L10_2
  else
    L10_2 = A1_2.hero
    L9_2.hero = L10_2
  end
  L10_2 = A1_2.enemy
  L9_2.enemy = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2["tutorial.story_event.thunder_speech_2"]
  L9_2.text = L10_2
  L10_2 = TRSTR
  L11_2 = "hero."
  L12_2 = A1_2.hero
  L12_2 = L12_2.def
  L12_2 = L12_2.id
  L13_2 = ".name"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L9_2.name = L10_2
  L9_2.is_hero = true
  L10_2 = A1_2.hero
  L9_2.speker = L10_2
  L2_2[3] = L9_2
  return L2_2
end

L5_1.parse_dialog_data = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = require
  L2_2 = "client.actions.special_actions"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.story_event
  L4_2 = L2_2
  L3_2 = L2_2.get
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = require
    L5_2 = "window.actions.story_event.story_event_modal"
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.show_start_animation
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.wait_close
    L6_2(L7_2)
  end
end

L5_1.show_story_event = L8_1
return L5_1
