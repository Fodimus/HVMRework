local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "isometric_battle.tutorial.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "isometric_battle.tutorial.quest_decor"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "isometric_battle.tutorial.quest_unit"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.isometric_battle.engine"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "isometric_battle.tutorial.task_point"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "tutorial.isometric.quests.base"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1
  L2_2 = A0_2
  L3_2 = A0_2.scene
  L4_2 = A0_2.reskin
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._decor = L1_2
end

L8_1.init_decor = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1
  L3_2 = A1_2
  L4_2 = A0_2.inverted
  return L2_2(L3_2, L4_2)
end

L8_1.create_unit_object = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
end

L8_1.create_light_effect = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
end

L8_1.collect_battle_chest = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L0_1.pause
    L1_3 = A2_2
    L0_3(L1_3)
    L0_3 = A0_2.thread
    L1_3 = L0_3
    L0_3 = L0_3.RemoveThread
    L2_3 = A0_2.main_thread
    L0_3(L1_3, L2_3)
    L0_3 = L4_1.instance
    L1_3 = A0_2.model
    L2_3 = L1_3
    L1_3 = L1_3.get_data_to_store
    L1_3 = L1_3(L2_3)
    L2_3 = L0_3.isometric_tutorial
    L3_3 = L2_3
    L2_3 = L2_3.collect_quest_map_money_item
    L4_3 = A1_2
    L5_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3)
    L3_3 = A0_2.ui
    L4_3 = L3_3
    L3_3 = L3_3.drop_chest_rewards
    L5_3 = L2_3
    L6_3 = {}
    L7_3 = A1_2
    L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_3 = A0_2.thread
    L4_3 = L3_3
    L3_3 = L3_3.AddThread
    L5_3 = A0_2.main_thread
    L3_3(L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
end

L8_1.collect_money_chest = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = {}
    L3_2 = {}
    L4_2 = {}
    L5_2 = ipairs
    L6_2 = A1_2.quests
    if not L6_2 then
      L6_2 = {}
    end
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2._quest_model
      L11_2 = L10_2
      L10_2 = L10_2.is_complete
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = L9_2._quest_model
        L11_2 = L10_2
        L10_2 = L10_2.is_taken
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L3_2
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        else
          L10_2 = L9_2._quest_model
          L11_2 = L10_2
          L10_2 = L10_2.need_start
          L10_2 = L10_2(L11_2)
          if L10_2 then
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = L4_2
            L12_2 = L9_2
            L10_2(L11_2, L12_2)
          end
        end
      end
    end
    L5_2 = L3_2[1]
    if L5_2 then
      L5_2 = ipairs
      L6_2 = L3_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L11_2 = L9_2
        L10_2 = L9_2.after_taken
        L10_2(L11_2)
        L10_2 = L0_1.filter
        L11_2 = A1_2.quests
        
        function L12_2(A0_3)
          local L1_3, L2_3
          L1_3 = A0_3.quest_id
          L2_3 = L9_2.quest_id
          L1_3 = L1_3 ~= L2_3
          return L1_3
        end
        
        L10_2(L11_2, L12_2)
      end
    end
    L5_2 = L2_2[1]
    if L5_2 then
      L5_2 = L2_2[1]
      L7_2 = L5_2
      L6_2 = L5_2.on_complete_person_click
      L6_2(L7_2)
      return
    end
    L5_2 = L4_2[1]
    if L5_2 then
      L5_2 = L4_2[1]
      L7_2 = L5_2
      L6_2 = L5_2.on_not_started_person_click
      L6_2(L7_2)
      return
    end
    L5_2 = A1_2.quests
    if not L5_2 then
      L5_2 = {}
    end
    L5_2 = L5_2[1]
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.on_active_person_click
      L6_2(L7_2)
    else
      L6_2 = L7_1.on_person_click
      L7_2 = A1_2
      L6_2(L7_2)
    end
  end
end

L8_1.on_quest_person_click = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.tile_size
  L2_2 = L2_2 / 64
  L3_2 = L6_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.put_to_battle
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.load_visual
  L6_2 = {}
  L6_2.scale = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.pointer_effect
  if L4_2 then
    L4_2 = L3_2.pointer_effect
    L4_2 = L4_2.container
    if L4_2 then
      L4_2 = L3_2.pointer_effect
      L4_2 = L4_2.container
      L5_2 = L4_2
      L4_2 = L4_2.GetTransformModificator
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2.TranslateY
      L5_2 = L5_2 - 40
      L4_2.TranslateY = L5_2
    end
  end
end

L8_1.add_battle_task_point = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.model
  L2_2 = L2_2.main_hero
  if L2_2 then
    L3_2 = A1_2.activator
    if L3_2 then
      L3_2 = A1_2.activator
      L3_2.time_to_activation = 0.1
    end
  end
end

L8_1.on_battle_unit_click = L9_1
return L8_1
