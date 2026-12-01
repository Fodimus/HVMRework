local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "scenes.dungeon_scene"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.name = "DungeonRewardScene"
L4_1.is_static_scene = true
L5_1 = 1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.present = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "quests"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "drop_target_heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "drop_target_items"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "drop_target_chat"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L4_1.hide_subitems_bnt = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.anim_to_chest
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.open_chest
    L2_3 = L5_1
    L0_3(L1_3, L2_3)
    A0_2._appear_thread = nil
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._appear_thread = L2_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._appear_thread
  L2_2(L3_2, L4_2)
end

L4_1.do_map_anim = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.on_portal_clicked = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_info_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L4_1.setup_info_panel = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.update_new = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.dungeon
  L5_2 = L3_2
  L4_2 = L3_2.get_rewards
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = L0_1.pause
  L6_2 = A1_2
  L5_2(L6_2)
  while true do
    L5_2 = A0_2.top_modal
    if not L5_2 then
      break
    end
    L5_2 = A0_2.top_modal
    L6_2 = L5_2
    L5_2 = L5_2.wait_close
    L5_2(L6_2)
  end
  L5_2 = require
  L6_2 = "window.dungeon.chest_opening_modal"
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2()
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.get_drop_rewards
  L6_2 = L6_2(L7_2)
  L7_2 = L2_1
  L8_2 = L7_2
  L7_2 = L7_2.present
  L9_2 = "DungeonScene"
  L10_2 = L0_1.merge
  L11_2 = {}
  L11_2.level_up = true
  L12_2 = L6_2
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
end

L4_1.open_chest = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._appear_thread
  if L1_2 then
    L1_2 = A0_2.root_thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._appear_thread
    L1_2(L2_2, L3_2)
    A0_2._appear_thread = nil
  end
  L1_2 = A0_2._take_reward_thread
  if L1_2 then
    return
  end
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.open_chest
    L2_3 = 0
    L0_3(L1_3, L2_3)
    A0_2._take_reward_thread = nil
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._take_reward_thread = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  L3_2 = A0_2._take_reward_thread
  L1_2(L2_2, L3_2)
end

L4_1.on_chest_clicked = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.take_reward = L6_1

function L6_1(A0_2, A1_2)
end

L4_1.play_auto_battle = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.anim_to_chest
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.anim_to_chest = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L4_1.create_rewards_panel = L6_1

function L6_1(A0_2, A1_2, A2_2)
end

L4_1.take_progress_reward = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L4_1.try_close_scene = L6_1
return L4_1
