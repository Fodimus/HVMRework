local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "scenes.isometric_tutorial_normal_battle_scene"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "scenes.isometric_tutorial_tower_battle_scene"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.isometric_tutorial_tower"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._ctx = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_cache
  L2_2(L3_2)
  L2_2 = L8_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.tower_context = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2._opponents = L1_2
end

L9_1.reset_cache = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = {}
L12_1.unlock = 0
L11_1[1] = L12_1
L12_1 = {}
L12_1.unlock = 5
L12_1.show_step = 1
L11_1[2] = L12_1
L12_1 = {}
L12_1.unlock = 25
L12_1.show_step = 1
L12_1.step = 1
L11_1[45] = L12_1
L10_1.team = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = L10_1[A1_2]
  return L2_2
end

L9_1.get_screenplay = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = L10_1.team
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.isometric_tutorial
  L4_2 = L4_2.config
  L4_2 = L4_2.step
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.isometric_tutorial
  L6_2 = L5_2
  L5_2 = L5_2.get_all_accessible_heroes
  L5_2 = L5_2(L6_2)
  L6_2 = pairs
  L7_2 = A0_2._ctx
  L7_2 = L7_2.model
  L7_2 = L7_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = tonumber
    L12_2 = L10_2.id
    L11_2 = L11_2(L12_2)
    L12_2 = L5_2[L11_2]
    if L12_2 then
      L12_2 = nil
      L13_2 = L2_2[L11_2]
      if L13_2 then
        L14_2 = L13_2.unlock
        if L14_2 then
          L14_2 = L13_2.unlock
          if L3_2 >= L14_2 then
            L14_2 = L13_2.unlock
            if L3_2 == L14_2 then
              L14_2 = L13_2.step
              if L14_2 then
                L14_2 = L13_2.step
                if L4_2 >= L14_2 then
                  L15_2 = L10_2
                  L14_2 = L10_2.dump
                  L14_2 = L14_2(L15_2)
                  L12_2 = L14_2
                end
            end
            else
              L15_2 = L10_2
              L14_2 = L10_2.dump
              L14_2 = L14_2(L15_2)
              L12_2 = L14_2
            end
          end
      end
      else
        L15_2 = L10_2
        L14_2 = L10_2.dump
        L14_2 = L14_2(L15_2)
        L12_2 = L14_2
      end
      if L12_2 then
        L14_2 = L5_2[L11_2]
        L12_2.priority = L14_2
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L1_2
        L16_2 = L12_2
        L14_2(L15_2, L16_2)
      end
    end
  end
  L6_2 = #L1_2
  if 5 < L6_2 then
    L6_2 = table
    L6_2 = L6_2.sort
    L7_2 = L1_2
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      if L2_3 == L3_3 then
        L2_3 = A0_3.id
        L3_3 = A1_3.id
        L2_3 = L2_3 > L3_3
        return L2_3
      end
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L6_2(L7_2, L8_2)
    L6_2 = {}
    L7_2 = 1
    L8_2 = 5
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L1_2[L10_2]
      L6_2[L10_2] = L11_2
    end
    return L6_2
  else
    return L1_2
  end
end

L9_1.get_user_squad = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.main_hero
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.do_idle
    L4_2(L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.stop_move
    L4_2(L5_2)
  end
  L4_2 = {}
  L5_2 = A1_2.model
  L5_2 = L5_2.isometric_type
  if L5_2 then
    L5_2 = A1_2.model
    L5_2 = L5_2.isometric_type
    if L5_2 == "quests" then
      L5_2 = A2_2._interest_type
      if L5_2 == "battle_unit" then
        L6_2 = A0_2
        L5_2 = A0_2.do_quest_battle
        L7_2 = A2_2.battle_id
        L8_2 = A1_2
        L9_2 = A2_2
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
        L4_2.battle = L5_2
        L6_2 = L5_2
        L7_2 = L4_2
        return L6_2, L7_2
      end
      L5_2 = false
      return L5_2
    end
  end
  L5_2 = A2_2._interest_type
  if L5_2 == "battle_unit" then
    L6_2 = A0_2
    L5_2 = A0_2.do_battle
    L7_2 = A2_2.battle_id
    L8_2 = A1_2
    L9_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L4_2.battle = L5_2
    L6_2 = L5_2
    L7_2 = L4_2
    return L6_2, L7_2
  else
    L5_2 = A2_2._interest_type
    if L5_2 == "battle_tower" then
      L5_2 = A0_2.tower_context
      L6_2 = A2_2.poi_id
      L5_2.tower_id = L6_2
      L5_2 = A0_2.tower_context
      L6_2 = A1_2.model
      L6_2 = L6_2.main_hero
      L6_2 = L6_2.sp
      L5_2.start_attack_value = L6_2
      L5_2 = A2_2.delegate
      if L5_2 then
        L5_2 = A2_2.delegate
        L5_2 = L5_2.clear_hover
        if L5_2 then
          L5_2 = A2_2.delegate
          L6_2 = L5_2
          L5_2 = L5_2.clear_hover
          L5_2(L6_2)
        end
      end
      L6_2 = A0_2
      L5_2 = A0_2.do_tower_battle
      L7_2 = A2_2
      L8_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      return L5_2
    end
  end
  L5_2 = false
  return L5_2
end

L9_1.room_interact_controller = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.poi_id
  L4_2 = L1_1.isometric_tutorial_tower_battle
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L7_1
  L6_2 = L5_2
  L5_2 = L5_2.present
  L7_2 = L6_1.name
  L8_2 = {}
  L8_2.tower_id = L3_2
  L8_2.stage = 0
  L8_2.parent_battle = A2_2
  L8_2.tower_poi = A1_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = true
  return L5_2
end

L9_1.do_tower_battle = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = L1_1.isometric_tutorial_battles
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A3_2.unit
  L6_2 = L5_2.def
  L6_2 = L6_2.id
  L7_2 = L1_1.units
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L9_2 = A0_2
  L8_2 = A0_2.get_user_squad
  L8_2 = L8_2(L9_2)
  L9_2 = A3_2.include_tutor
  if L9_2 then
    L9_2 = A3_2.include_tutor
    if L9_2 == "tutor_pack" then
      L9_2 = A0_2._ctx
      L9_2 = L9_2.model
      L9_2 = L9_2.actions
      L9_2 = L9_2.tutor_pack
      L10_2 = L9_2
      L9_2 = L9_2.get_def
      L9_2 = L9_2(L10_2)
      L10_2 = L1_1
      L11_2 = L10_2
      L10_2 = L10_2.get_action_extra_data
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = L10_2.hero_id
        if L11_2 then
          L11_2 = L10_2.hero_level
          if not L11_2 then
            L11_2 = 1
          end
          L12_2 = L3_1.get_ideal
          L13_2 = L10_2.hero_id
          L14_2 = L11_2
          L15_2 = L11_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L13_2 = L10_2.hero_stars
          if not L13_2 then
            L13_2 = 1
          end
          L12_2.stars = L13_2
          L13_2 = {}
          L12_2.equip = L13_2
          L13_2 = L2_1.unit_type
          L13_2 = L13_2.mercenary
          L12_2.type = L13_2
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L8_2
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
  end
  else
    L9_2 = A3_2.include_tutor
    if L9_2 then
      L9_2 = A3_2.include_tutor
      if L9_2 == "rescue" then
        L9_2 = L1_1.initial_world_heroes
        L9_2 = L9_2.by_no
        L9_2 = L9_2[3]
        if not L9_2 then
          L9_2 = {}
        end
        L10_2 = L9_2.id
        if not L10_2 then
          L10_2 = 0
        end
        L11_2 = A0_2._ctx
        L11_2 = L11_2.model
        L11_2 = L11_2.heroes
        L11_2 = L11_2[L10_2]
        L13_2 = L11_2
        L12_2 = L11_2.is_unlocked
        L12_2 = L12_2(L13_2)
        if L12_2 then
          L12_2 = L0_1.ifind
          L13_2 = L8_2
          
          function L14_2(A0_3)
            local L1_3, L2_3
            L1_3 = A0_3.id
            L2_3 = L10_2
            L1_3 = L1_3 == L2_3
            return L1_3
          end
          
          L12_2, L13_2 = L12_2(L13_2, L14_2)
          if L13_2 then
          else
            L14_2 = #L8_2
            if L14_2 < 5 then
              L15_2 = L11_2
              L14_2 = L11_2.dump
              L14_2 = L14_2(L15_2)
              L15_2 = table
              L15_2 = L15_2.insert
              L16_2 = L8_2
              L17_2 = L14_2
              L15_2(L16_2, L17_2)
            end
          end
        end
      end
    end
  end
  L9_2 = L7_1.current_scene
  L10_2 = L9_2
  L9_2 = L9_2.play_normal_battle_transition
  L9_2 = L9_2(L10_2)
  if not L9_2 then
    L9_2 = false
    return L9_2
  end
  L9_2 = L7_1
  L10_2 = L9_2
  L9_2 = L9_2.present
  L11_2 = L5_1.name
  L12_2 = {}
  L12_2.scene_type = "isometric_tutorial"
  L12_2.units = L8_2
  L13_2 = A0_2._ctx
  L14_2 = L13_2
  L13_2 = L13_2.server_time
  L13_2 = L13_2(L14_2)
  L12_2.start_at = L13_2
  L12_2.parent_battle = A2_2
  L13_2 = A3_2.include_tutor
  L12_2.include_tutor = L13_2
  L13_2 = {}
  L14_2 = L4_2.id
  L13_2.battle_id = L14_2
  L13_2.battle_def = L4_2
  L14_2 = {}
  L15_2 = L5_2.level
  L14_2.level = L15_2
  L15_2 = L7_2.name
  L14_2.avatar = L15_2
  L15_2 = TRSTR
  L16_2 = "hero."
  L17_2 = L6_2
  L18_2 = ".name"
  L16_2 = L16_2 .. L17_2 .. L18_2
  L15_2 = L15_2[L16_2]
  L14_2.name = L15_2
  L13_2.user = L14_2
  L13_2.battle_unit = L5_2
  L12_2.opponent = L13_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = true
  return L9_2
end

L9_1.do_battle = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.isometric_tutorial_complete
  L3_2 = {}
  L3_2.line = "intro"
  L3_2.stage = 0
  L3_2.progress = A1_2
  L2_2 = L2_2(L3_2)
  return L2_2
end

L9_1.create_normal_battle_end_command = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.apply_result
  if L2_2 then
    L2_2 = A1_2.apply_result
    L2_2 = L2_2.unit_to_kill
    if L2_2 then
      L2_2 = A1_2.battle
      L2_2 = L2_2.model
      L3_2 = L2_2
      L2_2 = L2_2.do_apply_kill_unit
      L4_2 = A1_2.apply_result
      L4_2 = L4_2.unit_to_kill
      L2_2(L3_2, L4_2)
    end
    L2_2 = A1_2.apply_result
    L2_2 = L2_2.unit_to_win
    if L2_2 then
      L2_2 = A1_2.battle
      L2_2 = L2_2.model
      L3_2 = L2_2
      L2_2 = L2_2.do_apply_win_unit
      L4_2 = A1_2.apply_result
      L4_2 = L4_2.unit_to_win
      L2_2(L3_2, L4_2)
    end
    L2_2 = A1_2.battle_drop_rewards
    if L2_2 then
      L2_2 = A1_2.battle
      L3_2 = L2_2
      L2_2 = L2_2.drop_battle_rewards
      L4_2 = A1_2.battle_drop_rewards
      L5_2 = 0.5
      L2_2(L3_2, L4_2, L5_2)
    end
    L2_2 = A1_2.apply_result
    L2_2 = L2_2.attach_quest
    if L2_2 then
      L2_2 = L1_1.isometric_quests
      L2_2 = L2_2.by_id
      L3_2 = A1_2.apply_result
      L3_2 = L3_2.attach_quest
      L3_2 = L3_2.id
      L2_2 = L2_2[L3_2]
      if L2_2 then
        L3_2 = "isometric_quest_"
        L4_2 = L2_2.line_type
        L3_2 = L3_2 .. L4_2
        L4_2 = A0_2[L3_2]
        if L4_2 then
          L6_2 = L4_2
          L5_2 = L4_2.on_battle_win
          L7_2 = A1_2.apply_result
          L7_2 = L7_2.attach_quest
          L5_2(L6_2, L7_2)
        end
      end
    end
  end
  L2_2 = A1_2.battle_type
  if L2_2 then
    L2_2 = A1_2.battle_type
    if L2_2 == "battle_tower" then
      L2_2 = A1_2.finished
      if L2_2 then
        L2_2 = A1_2.battle
        L2_2 = L2_2.model
        L2_2 = L2_2.main_hero
        if L2_2 then
          L3_2 = A0_2.tower_context
          L4_2 = L3_2
          L3_2 = L3_2.stage_def
          L3_2 = L3_2(L4_2)
          L4_2 = A0_2.tower_context
          L5_2 = L4_2
          L4_2 = L4_2.hero_attack_data
          L6_2 = L3_2
          L4_2 = L4_2(L5_2, L6_2)
          L6_2 = L2_2
          L5_2 = L2_2.change_sp
          L7_2 = L2_2.sp
          L7_2 = L4_2 - L7_2
          L8_2 = 0
          L5_2(L6_2, L7_2, L8_2)
          L5_2 = A1_2.battle
          L5_2 = L5_2.update_tower_chest
          if L5_2 then
            L5_2 = A1_2.battle
            L6_2 = L5_2
            L5_2 = L5_2.update_tower_chest
            L5_2(L6_2)
          end
        end
      else
        L2_2 = A1_2.tower_poi
        L2_2.interacted = false
        L2_2 = A0_2.tower_context
        L3_2 = L2_2
        L2_2 = L2_2.reset
        L2_2(L3_2)
        L2_2 = A1_2.battle
        L2_2 = L2_2.model
        L3_2 = L2_2
        L2_2 = L2_2.do_apply_tower_battle
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L9_1.return_from_normal_battle = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L4_2 = A1_2.proto
  L4_2 = L4_2.island_id
  L3_2.island_id = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.chest_id
  L3_2.chest_id = L4_2
  A2_2.chest_collected = L3_2
  L3_2 = L4_1.isometric_tutorial_complete
  L4_2 = {}
  L4_2.line = "intro"
  L4_2.stage = 0
  L4_2.progress = A2_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.collect_chest
  L6_2 = L3_2
  L7_2 = A1_2
  return L4_2(L5_2, L6_2, L7_2)
end

L9_1.collect_battle_chest = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L4_2 = A1_2.proto
  L4_2 = L4_2.island_id
  L3_2.island_id = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.money_item_id
  L3_2.money_item_id = L4_2
  A2_2.money_collected = L3_2
  L3_2 = L4_1.isometric_tutorial_complete
  L4_2 = {}
  L4_2.line = "intro"
  L4_2.stage = 0
  L4_2.progress = A2_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.collect_money
  L6_2 = L3_2
  L7_2 = A1_2
  return L4_2(L5_2, L6_2, L7_2)
end

L9_1.collect_money_item = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = L3_2.get_locker
    if L5_2 then
      L6_2 = L3_2
      L5_2 = L3_2.get_locker
      L7_2 = "gold"
      L5_2 = L5_2(L6_2, L7_2)
    end
    if L5_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L4_2
      L8_2 = {}
      L8_2.locker = L5_2
      L10_2 = L5_2
      L9_2 = L5_2.get_diff
      L9_2 = L9_2(L10_2)
      L8_2.count = L9_2
      L8_2._item = A2_2
      L6_2(L7_2, L8_2)
      L7_2 = L3_2
      L6_2 = L3_2.remove_locker
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
    L7_2 = L3_2
    L6_2 = L3_2.free
    L6_2(L7_2)
    return L4_2
  end
end

L9_1.collect_money = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = L3_2.get_locker
    if L5_2 then
      L6_2 = L3_2
      L5_2 = L3_2.get_locker
      L7_2 = "gold"
      L5_2 = L5_2(L6_2, L7_2)
    end
    if L5_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L4_2
      L8_2 = {}
      L8_2.locker = L5_2
      L10_2 = L5_2
      L9_2 = L5_2.get_diff
      L9_2 = L9_2(L10_2)
      L8_2.count = L9_2
      L8_2._item = A2_2
      L6_2(L7_2, L8_2)
      L7_2 = L3_2
      L6_2 = L3_2.remove_locker
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = L3_2.get_locker
    if L6_2 then
      L7_2 = L3_2
      L6_2 = L3_2.get_locker
      L8_2 = "gems"
      L6_2 = L6_2(L7_2, L8_2)
    end
    if L6_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L4_2
      L9_2 = {}
      L9_2.locker = L6_2
      L11_2 = L6_2
      L10_2 = L6_2.get_diff
      L10_2 = L10_2(L11_2)
      L9_2.count = L10_2
      L9_2._item = A2_2
      L7_2(L8_2, L9_2)
      L8_2 = L3_2
      L7_2 = L3_2.remove_locker
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
    L7_2 = L3_2.get_locker
    if L7_2 then
      L8_2 = L3_2
      L7_2 = L3_2.get_locker
      L9_2 = "energy"
      L7_2 = L7_2(L8_2, L9_2)
    end
    if L7_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L4_2
      L10_2 = {}
      L10_2.locker = L7_2
      L12_2 = L7_2
      L11_2 = L7_2.get_diff
      L11_2 = L11_2(L12_2)
      L10_2.count = L11_2
      L10_2._item = A2_2
      L8_2(L9_2, L10_2)
      L9_2 = L3_2
      L8_2 = L3_2.remove_locker
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
    L9_2 = L3_2
    L8_2 = L3_2.free
    L8_2(L9_2)
    L8_2 = A1_2.loot_rewards
    L9_2 = L4_2
    L10_2 = L8_2
    return L9_2, L10_2
  end
end

L9_1.collect_chest = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.drop
  if L2_2 then
    L3_2 = {}
    L4_2 = L2_2.get_locker
    if L4_2 then
      L5_2 = L2_2
      L4_2 = L2_2.get_locker
      L6_2 = "gold"
      L4_2 = L4_2(L5_2, L6_2)
    end
    if L4_2 then
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L3_2
      L7_2 = {}
      L7_2.locker = L4_2
      L9_2 = L4_2
      L8_2 = L4_2.get_diff
      L8_2 = L8_2(L9_2)
      L7_2.count = L8_2
      L5_2(L6_2, L7_2)
      L6_2 = L2_2
      L5_2 = L2_2.remove_locker
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
    L6_2 = L2_2
    L5_2 = L2_2.free
    L5_2(L6_2)
    L5_2 = L3_2
    L6_2 = A1_2.loot
    if not L6_2 then
      L6_2 = {}
    end
    return L5_2, L6_2
  end
end

L9_1.prepear_battle_drop_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = L1_1.initial_world_heroes
  L2_2 = L2_2.by_no
  L2_2 = L2_2[1]
  L3_2 = {}
  L4_2 = L2_2
  L3_2[1] = L4_2
  L1_2.heroes = L3_2
  L1_2.start_island = 1
  L3_2 = L7_1
  L4_2 = L3_2
  L3_2 = L3_2.present
  L5_2 = "IsometricTutorialScene"
  L6_2 = L1_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_tutorial = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.initial_world_heroes
  L1_2 = L1_2.by_no
  L1_2 = L1_2[1]
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.isometric_tutorial
  L3_2 = L2_2
  L2_2 = L2_2.get_progress_data
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = L1_2
  L3_2[1] = L4_2
  L2_2.heroes = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.prepear_scene_data
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  return L2_2
end

L9_1.get_tutorial_progress_data = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2._ctx
  L4_2 = L4_2.tutorial
  L4_2 = L4_2._lines
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 == "intro" then
      L2_2 = L7_2
      break
    end
  end
  L3_2 = A1_2.progress
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A1_2.step
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = L2_2.stages
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2._stage
    if not L11_2 then
      break
    end
    L11_2 = L10_2._stage
    if L3_2 >= L11_2 then
      L5_2 = L10_2
    else
      break
    end
  end
  if L5_2 then
    L6_2 = require
    L7_2 = "tutorial."
    L8_2 = L5_2._class_name
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2.get_progress_data
    L8_2 = L3_2
    L9_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.island_id
    A1_2.start_island = L8_2
  end
end

L9_1.prepear_scene_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.initial_world_heroes
  L1_2 = L1_2.by_no
  L1_2 = L1_2[1]
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.isometric_quests
  L3_2 = L2_2
  L2_2 = L2_2.get_progress_data
  L4_2 = A0_2._ctx
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = {}
  L4_2 = L1_2
  L3_2[1] = L4_2
  L2_2.heroes = L3_2
  return L2_2
end

L9_1.get_quests_map_progress_data = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L4_2 = A1_2.proto
  L4_2 = L4_2.island_id
  L3_2.island_id = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.money_item_id
  L3_2.money_item_id = L4_2
  A2_2.money_collected = L3_2
  L3_2 = L4_1.isometric_quest_map_collect
  L4_2 = {}
  L4_2.data = A2_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.collect_money
  L6_2 = L3_2
  L7_2 = A1_2
  return L4_2(L5_2, L6_2, L7_2)
end

L9_1.collect_quest_map_money_item = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.isometric_quest_map_collect
  L3_2 = {}
  L3_2.data = A1_2
  L2_2 = L2_2(L3_2)
  return L2_2
end

L9_1.create_quest_battle_end_command = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
  if A2_2 then
    L3_2 = A1_2
    L4_2 = A0_2._ctx
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.team
    L4_2 = L4_2.level
    return L3_2, L4_2
  end
  L3_2 = L1_1.isometric_tutorial_battle_settings
  L3_2 = L3_2.battle_mons_add_level
  if not L3_2 then
    L3_2 = 5
  end
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L4_2 = L4_2 + L3_2
  L5_2 = {}
  L6_2 = pairs
  L7_2 = A1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L9_2 == "waves" then
      L11_2 = {}
      L5_2.waves = L11_2
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = {}
        L17_2 = L5_2.waves
        L17_2[L14_2] = L16_2
        L17_2 = pairs
        L18_2 = L15_2
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          if L20_2 == "monsters" then
            L22_2 = {}
            L16_2.monsters = L22_2
            L22_2 = ipairs
            L23_2 = L21_2
            L22_2, L23_2, L24_2 = L22_2(L23_2)
            for L25_2, L26_2 in L22_2, L23_2, L24_2 do
              L27_2 = {}
              L28_2 = L16_2.monsters
              L28_2[L25_2] = L27_2
              L28_2 = pairs
              L29_2 = L26_2
              L28_2, L29_2, L30_2 = L28_2(L29_2)
              for L31_2, L32_2 in L28_2, L29_2, L30_2 do
                L27_2[L31_2] = L32_2
              end
              L27_2.level = L4_2
            end
          else
            L16_2[L20_2] = L21_2
          end
        end
      end
    else
      L5_2[L9_2] = L10_2
    end
  end
  L6_2 = L5_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L9_1.path_battle_def = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L4_2 = L1_1.isometric_tutorial_battles
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A3_2.unit
  L6_2 = nil
  L7_2 = require
  L8_2 = "window.isometric_tutor.quests.hero_choose_modal"
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.get_user_squad
  L8_2 = L8_2(L9_2)
  L9_2 = L7_2
  L10_2 = "isometric_quest"
  L11_2 = {}
  L11_2.squad = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.show
  L10_2(L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.wait_close
  L10_2(L11_2)
  L10_2 = L9_2.accepted
  if L10_2 then
    L11_2 = L9_2
    L10_2 = L9_2.get_selected_list
    L10_2 = L10_2(L11_2)
    L6_2 = L10_2
  end
  if L6_2 then
    L11_2 = A0_2
    L10_2 = A0_2.path_battle_def
    L12_2 = L4_2
    L13_2 = A3_2.fix_level
    L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = L5_2.def
    L12_2 = L12_2.id
    L13_2 = L1_1.units
    L13_2 = L13_2.by_id
    L13_2 = L13_2[L12_2]
    L14_2 = {}
    L15_2 = ipairs
    L16_2 = L6_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = A0_2._ctx
      L20_2 = L20_2.model
      L20_2 = L20_2.heroes
      L21_2 = L19_2.id
      L20_2 = L20_2[L21_2]
      L22_2 = L20_2
      L21_2 = L20_2.dump
      L21_2 = L21_2(L22_2)
      L14_2[L18_2] = L21_2
    end
    L15_2 = A3_2.unit
    L15_2 = L15_2.config
    L15_2 = L15_2.quest_id
    if L15_2 then
      L15_2 = application
      L15_2 = L15_2.stat
      L16_2 = L15_2
      L15_2 = L15_2.send_event
      L17_2 = "battle_start"
      L18_2 = {}
      L19_2 = "star_quest"
      L20_2 = A3_2.unit
      L20_2 = L20_2.config
      L20_2 = L20_2.quest_progress
      L18_2.k1 = L20_2
      L18_2[1] = L19_2
      L15_2(L16_2, L17_2, L18_2)
    else
      L15_2 = application
      L15_2 = L15_2.stat
      L16_2 = L15_2
      L15_2 = L15_2.send_event
      L17_2 = "battle_start"
      L18_2 = {}
      L19_2 = "isometric_quest"
      L20_2 = A3_2.unit
      L20_2 = L20_2.proto
      L20_2 = L20_2.island_id
      L18_2.k1 = L20_2
      L18_2[1] = L19_2
      L15_2(L16_2, L17_2, L18_2)
    end
    L15_2 = L7_1
    L16_2 = L15_2
    L15_2 = L15_2.present
    L17_2 = L5_1.name
    L18_2 = {}
    L18_2.scene_type = "isometric_quest"
    L18_2.units = L14_2
    L19_2 = A0_2._ctx
    L20_2 = L19_2
    L19_2 = L19_2.server_time
    L19_2 = L19_2(L20_2)
    L18_2.start_at = L19_2
    L18_2.parent_battle = A2_2
    L19_2 = {}
    L20_2 = L10_2.id
    L19_2.battle_id = L20_2
    L19_2.battle_def = L10_2
    L20_2 = {}
    L20_2.level = L11_2
    L21_2 = L13_2.name
    L20_2.avatar = L21_2
    L21_2 = TRSTR
    L22_2 = "hero."
    L23_2 = L12_2
    L24_2 = ".name"
    L22_2 = L22_2 .. L23_2 .. L24_2
    L21_2 = L21_2[L22_2]
    L20_2.name = L21_2
    L19_2.user = L20_2
    L19_2.battle_unit = L5_2
    L18_2.opponent = L19_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = true
    return L15_2
  else
    L10_2 = A2_2.model
    L11_2 = L10_2
    L10_2 = L10_2.push_away_hero
    L12_2 = L5_2
    L10_2(L11_2, L12_2)
    L10_2 = false
    return L10_2
  end
end

L9_1.do_quest_battle = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.def
  L2_2 = L2_2.line_type
  L3_2 = require
  L4_2 = "tutorial.isometric.quests."
  L5_2 = L2_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._ctx
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2._class_name = L2_2
  return L3_2
end

L9_1.load_tutorial_quest = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "isometric init quests lines"
  L2_2(L3_2)
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.isometric_quests
  L4_2 = L2_2
  L3_2 = L2_2.dump_active_quests
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.line_type
    L10_2 = "isometric_quest_"
    L11_2 = L9_2
    L10_2 = L10_2 .. L11_2
    L11_2 = A0_2[L10_2]
    if not L11_2 then
      L13_2 = A0_2
      L12_2 = A0_2.load_tutorial_quest
      L14_2 = L8_2
      L12_2 = L12_2(L13_2, L14_2)
      L11_2 = L12_2
      A0_2[L10_2] = L11_2
      L13_2 = L11_2
      L12_2 = L11_2.start
      L12_2(L13_2)
    else
      L13_2 = L11_2
      L12_2 = L11_2.load_quest_scene
      L14_2 = A1_2
      L12_2(L13_2, L14_2)
    end
  end
end

L9_1.check_quest_line = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.isometric_quests
  L3_2 = L1_2
  L2_2 = L1_2.dump_active_quests
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[1]
  if L3_2 then
    L3_2 = L2_2[1]
    L4_2 = "isometric_quest_"
    L5_2 = L3_2.def
    L5_2 = L5_2.line_type
    L4_2 = L4_2 .. L5_2
    L5_2 = A0_2[L4_2]
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.on_task_label_click
      L6_2(L7_2)
    end
  end
end

L9_1.on_task_label_click = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.tutor_quests
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.isometric_quests
  L5_2 = L3_2
  L4_2 = L3_2.dump_active_quests
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.line_type
    L11_2 = "quest_"
    L12_2 = L10_2
    L11_2 = L11_2 .. L12_2
    L12_2 = L0_1.ifind
    L13_2 = L2_2
    
    function L14_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.name
      L2_3 = L11_2
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    if not L13_2 then
      L14_2 = "isometric_quest_"
      L15_2 = L10_2
      L14_2 = L14_2 .. L15_2
      L15_2 = A0_2[L14_2]
      if not L15_2 then
        L17_2 = A0_2
        L16_2 = A0_2.load_tutorial_quest
        L18_2 = L9_2
        L16_2 = L16_2(L17_2, L18_2)
        L15_2 = L16_2
      end
      L17_2 = L15_2
      L16_2 = L15_2.add_quest_icon
      L16_2(L17_2)
    end
  end
end

L9_1.add_quests_to_scene = L11_1
return L9_1
