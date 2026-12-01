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
L6_1 = "ui.tutorial_fader"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.actions.special_actions"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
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

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A1_2.model
    L3_2 = L3_2.campaign_battle_pass
    L4_2 = L3_2
    L3_2 = L3_2.is_active
    L5_2 = L2_2
    return L3_2(L4_2, L5_2)
  end
end

L7_1.check_start = L8_1
L8_1 = L3_1.initial_world_heroes
L8_1 = L8_1.by_no
L8_1 = L8_1[1]
L8_1 = L8_1.id

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L7_1.baseclass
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
  
  L4_2 = require
  L5_2 = "client.context"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "campaign_bp"
    L3_3.k1 = "start"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L5_1
    L1_3 = {}
    L2_3 = A0_2.thread
    L1_3.thread = L2_3
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.force_hide_pointer
    L1_3(L2_3)
    L1_3 = L6_1.campaign_bp
    L3_3 = L1_3
    L2_3 = L1_3.on_click
    L2_3 = L2_3(L3_3)
    L2_3._block_close = true
    while true do
      L3_3 = L2_3._is_show_started
      if not L3_3 then
        break
      end
      L3_3 = coroutine
      L3_3 = L3_3.yield
      L3_3()
    end
    L4_3 = L2_3
    L3_3 = L2_3.lock
    L3_3(L4_3)
    L4_3 = L0_3
    L3_3 = L0_3.hide
    L3_3(L4_3)
    L3_3 = L2_3.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "reward_1"
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L0_3
    L4_3 = L0_3.hide_hole_widget
    L4_3(L5_3)
    L5_3 = L0_3
    L4_3 = L0_3.show
    L6_3 = L3_3
    L4_3(L5_3, L6_3)
    L5_3 = L0_3
    L4_3 = L0_3.force_hide_pointer
    L4_3(L5_3)
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.show_battle_dialog
    L6_3 = TRSTR
    L6_3 = L6_3["campaign_bp.tutorial_dialog_1"]
    L4_3(L5_3, L6_3)
    L5_3 = L0_3
    L4_3 = L0_3.hide_hole_widget
    L4_3(L5_3)
    L4_3 = L4_2.instance
    L4_3 = L4_3.model
    L4_3 = L4_3.campaign_battle_pass
    L5_3 = L4_3
    L4_3 = L4_3.get_rewards
    L4_3 = L4_3(L5_3)
    L5_3 = L4_3.rewards
    L5_3 = L5_3.by_id_sorted
    L5_3 = #L5_3
    L6_3 = L2_3.root
    L7_3 = L6_3
    L6_3 = L6_3.findWidget
    L8_3 = "reward_"
    L9_3 = L5_3
    L8_3 = L8_3 .. L9_3
    L6_3 = L6_3(L7_3, L8_3)
    L3_3 = L6_3
    L7_3 = L0_3
    L6_3 = L0_3.show
    L8_3 = L3_3
    L6_3(L7_3, L8_3)
    L7_3 = L0_3
    L6_3 = L0_3.force_hide_pointer
    L6_3(L7_3)
    L6_3 = A0_2
    L7_3 = L6_3
    L6_3 = L6_3.show_battle_dialog
    L8_3 = TRSTR
    L8_3 = L8_3["campaign_bp.tutorial_dialog_2"]
    L6_3(L7_3, L8_3)
    L7_3 = L2_3
    L6_3 = L2_3.unlock
    L6_3(L7_3)
    L2_3._block_close = false
    L7_3 = L0_3
    L6_3 = L0_3.hide
    L6_3(L7_3)
    L6_3 = application
    L6_3 = L6_3.stat
    L7_3 = L6_3
    L6_3 = L6_3.send_event
    L8_3 = "tutorial"
    L9_3 = {}
    L10_3 = "tutorial"
    L9_3.k1 = "end"
    L9_3[1] = L10_3
    L6_3(L7_3, L8_3, L9_3)
    L6_3 = L4_1
    L7_3 = L6_3
    L6_3 = L6_3.stat_whole_tutorial_done
    L6_3(L7_3)
    L6_3 = L3_2
    L6_3()
    L6_3 = A0_2
    L7_3 = L6_3
    L6_3 = L6_3.complete
    L6_3(L7_3)
  end
  
  L5_2(L6_2, L7_2)
end

L7_1.start = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_dialog
  L4_2 = {}
  L5_2 = {}
  L6_2 = L3_1.units
  L6_2 = L6_2.by_id
  L7_2 = L8_1
  L6_2 = L6_2[L7_2]
  L5_2.def = L6_2
  L4_2.hero = L5_2
  L4_2.text = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.show_battle_dialog = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/battle/dialog_battle_popup.layout"
    L7_2 = ""
    L8_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = MyGUI
    L5_2 = L5_2.LayerManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.attachToLayerNode
    L7_2 = "TutorialPopups"
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L2_2
    L6_2 = L4_2
    L7_2 = A0_2.scene
    L8_2 = nil
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    A0_2.npc_battle_dialog = L5_2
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

L7_1.show_dialog = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L4_2 = A1_2.hero
  L4_2 = L4_2.def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.active_skin
  if L4_2 then
    L4_2 = L3_1.skins
    L4_2 = L4_2.by_id
    L5_2 = L3_2.active_skin
    L4_2 = L4_2[L5_2]
    if L4_2 then
      goto lbl_23
    end
  end
  L4_2 = nil
  ::lbl_23::
  L5_2 = {}
  L6_2 = {}
  if L4_2 then
    L7_2 = L4_2.icon
    L6_2.hero_unit_name = L7_2
  else
    L7_2 = A1_2.hero
    L6_2.hero = L7_2
  end
  L7_2 = A1_2.text
  L6_2.text = L7_2
  L7_2 = TRSTR
  L8_2 = "hero."
  L9_2 = A1_2.hero
  L9_2 = L9_2.def
  L9_2 = L9_2.id
  L10_2 = ".name"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L6_2.name = L7_2
  L6_2.is_hero = true
  L5_2[1] = L6_2
  return L5_2
end

L7_1.parse_dialog_data = L9_1
return L7_1
