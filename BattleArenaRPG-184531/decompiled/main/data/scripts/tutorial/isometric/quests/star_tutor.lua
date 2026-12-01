local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.isometric.quests.star"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.current_scene
  L3_2 = A0_2
  L2_2 = A0_2.load_quest_scene
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.ally_battle_units
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L4_2[7]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L5_2[1]
  L7_2 = L5_2[2]
  L8_2 = A0_2.person
  if L8_2 and L6_2 then
    L8_2 = {}
    L6_2.quests = L8_2
    L6_2.direction = -1
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L6_2.quests
    L10_2 = A0_2
    L8_2(L9_2, L10_2)
    A0_2._quest_person = L6_2
  end
  L8_2 = A0_2.target
  if L8_2 and L7_2 then
    L7_2._quest_parent = A0_2
    A0_2._ally_unit = L7_2
    L7_2._attach_quest = A0_2
    L8_2 = L7_2.delegate
    L8_2.force_snd = true
  end
  L8_2 = L2_2.objects_map_cnt
  if L8_2 then
    L8_2 = L2_2.objects_map_cnt
    L9_2 = L8_2
    L8_2 = L8_2.init_buildings_list
    L8_2(L9_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.load_runes
  L8_2(L9_2)
end

L4_1.load_quest_scene = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ally_unit
  if L1_2 then
    L1_2 = A0_2._ally_unit
    L1_2 = L1_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.make_visible
    L3_2 = {}
    L3_2.alpha = 1
    L3_2.time = 0.1
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._ally_unit
    L2_2 = L1_2
    L1_2 = L1_2.add_effect
    L3_2 = {}
    L4_2 = L3_1.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.TitanBones_funnel
    L3_2.def = L4_2
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2._quest_person
  if L1_2 then
    L1_2 = A0_2._quest_person
    L1_2 = L1_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.make_visible
    L3_2 = {}
    L3_2.alpha = 1
    L3_2.time = 0.1
    L1_2(L2_2, L3_2)
  end
end

L4_1.show_ally = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.load_task = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = A0_2.target
  if L4_2 then
    L4_2 = A0_2.target
    L4_2 = L4_2.runes
    L5_2 = 1
    L6_2 = 3
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L10_2 = L3_2
      L9_2 = L3_2.add_battle_rune
      L11_2 = {}
      L11_2.id = L8_2
      L12_2 = A0_2.target
      L12_2 = L12_2.island_id
      L11_2.island_id = L12_2
      L12_2 = L4_2[L8_2]
      L11_2.position = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L9_2._attach_quest = A0_2
      L11_2 = L2_2
      L10_2 = L2_2.add_battle_rune
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L10_2 = A0_2.runes
      L10_2[L8_2] = L9_2
      L11_2 = L9_2
      L10_2 = L9_2.set_state
      L12_2 = "active"
      L10_2(L11_2, L12_2)
    end
  end
end

L4_1.load_runes = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.battle
  L2_2 = L2_2.model
  L2_2 = L2_2.main_hero
  L3_2 = A0_2._quest_person
  L4_2 = A0_2._ally_unit
  L5_2 = L1_2.battle
  L5_2.tutorial_move = true
  L5_2 = ipairs
  L6_2 = A0_2.runes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.hide
    L12_2 = true
    L10_2(L11_2, L12_2)
  end
  L5_2 = L0_1.pause
  L6_2 = 0.5
  L5_2(L6_2)
  L5_2 = L3_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.play_skill_cast_snd
  L7_2 = "funnel"
  L5_2(L6_2, L7_2)
  L5_2 = L3_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.make_visible
  L7_2 = {}
  L7_2.alpha = 1
  L7_2.time = 0.5
  L5_2(L6_2, L7_2)
  L5_2 = L1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.move_camera_to
  L7_2 = L3_2.position
  L8_2 = 0.5
  L9_2 = L4_1.ease_in_out
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L3_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.start_animation
  L7_2 = "ult"
  L8_2 = false
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L3_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.add_animation
  L7_2 = "Idle"
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L1_2.npc_battle_dialog
  L5_2 = L5_2._top_panel
  L5_2.visible = false
  L5_2 = L1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.dark_fade
  L7_2 = 0.6
  L8_2 = 1
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L1_2.npc_battle_dialog
  L6_2 = L5_2
  L5_2 = L5_2.show
  L7_2 = {}
  L8_2 = {}
  L8_2.hero_unit_name = "unit_1_4"
  L8_2.enemy_unit_name = "unit_516_1"
  L8_2.is_hero = false
  L9_2 = "#ffc548"
  L10_2 = TRSTR
  L10_2 = L10_2["hero.516.name"]
  L9_2 = L9_2 .. L10_2
  L8_2.name = L9_2
  L9_2 = TRSTR
  L9_2 = L9_2["isometric_tutor.island_7.dialog_5"]
  L8_2.text = L9_2
  L8_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L8_2.speaker = L3_2
  L9_2 = {}
  L9_2.hero_unit_name = "unit_1_4"
  L9_2.enemy_unit_name = "unit_516_1"
  L9_2.is_hero = true
  L10_2 = "#ffc548"
  L11_2 = TRSTR
  L11_2 = L11_2["hero.1.name"]
  L10_2 = L10_2 .. L11_2
  L9_2.name = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2["isometric_tutor.island_7.dialog_6"]
  L9_2.text = L10_2
  L9_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L9_2.speaker = L2_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  L5_2 = L1_2.npc_battle_dialog
  L6_2 = L5_2
  L5_2 = L5_2.wait_close
  L5_2(L6_2)
  L5_2 = L1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.dark_unfade
  L7_2 = 1
  L5_2(L6_2, L7_2)
  L5_2 = L4_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.play_skill_cast_snd
  L7_2 = "rune_appear"
  L5_2(L6_2, L7_2)
  L5_2 = L4_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.make_visible
  L7_2 = {}
  L7_2.alpha = 1
  L7_2.time = 0.5
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.add_effect
  L7_2 = {}
  L8_2 = L3_1.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.TitanBones_funnel
  L7_2.def = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = A0_2.runes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.show
    L10_2(L11_2)
  end
  L5_2 = L1_2.battle
  L5_2 = L5_2.root_tr
  L5_2 = L5_2.Scale
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.move_camera_to
  L8_2 = L4_2.position
  L9_2 = 0.5
  L10_2 = L4_1.ease_in_out
  L11_2 = 0.6
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L0_1.pause
  L7_2 = 2
  L6_2(L7_2)
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.move_camera_to
  L8_2 = L3_2.position
  L9_2 = 0.5
  L10_2 = L4_1.ease_in_out
  L11_2 = L5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.dark_fade
  L8_2 = 0.6
  L9_2 = 1
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L1_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = {}
  L9_2 = {}
  L9_2.hero_unit_name = "unit_1_7"
  L9_2.enemy_unit_name = "unit_516_1"
  L9_2.is_hero = false
  L10_2 = "#ffc548"
  L11_2 = TRSTR
  L11_2 = L11_2["hero.516.name"]
  L10_2 = L10_2 .. L11_2
  L9_2.name = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2["isometric_tutor.island_7.dialog_7"]
  L9_2.text = L10_2
  L9_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L9_2.speaker = L3_2
  L10_2 = {}
  L10_2.hero_unit_name = "unit_1_7"
  L10_2.enemy_unit_name = "unit_516_1"
  L10_2.is_hero = true
  L11_2 = "#ffc548"
  L12_2 = TRSTR
  L12_2 = L12_2["hero.1.name"]
  L11_2 = L11_2 .. L12_2
  L10_2.name = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["isometric_tutor.island_7.dialog_8"]
  L10_2.text = L11_2
  L10_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L10_2.speaker = L2_2
  L11_2 = {}
  L11_2.hero_unit_name = "unit_1_7"
  L11_2.enemy_unit_name = "unit_516_1"
  L11_2.is_hero = false
  L12_2 = "#ffc548"
  L13_2 = TRSTR
  L13_2 = L13_2["hero.516.name"]
  L12_2 = L12_2 .. L13_2
  L11_2.name = L12_2
  L12_2 = TRSTR
  L12_2 = L12_2["isometric_tutor.island_7.dialog_9"]
  L11_2.text = L12_2
  L11_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L11_2.speaker = L3_2
  L12_2 = {}
  L12_2.hero_unit_name = "unit_1_7"
  L12_2.enemy_unit_name = "unit_516_1"
  L12_2.is_hero = false
  L13_2 = "#ffc548"
  L14_2 = TRSTR
  L14_2 = L14_2["hero.516.name"]
  L13_2 = L13_2 .. L14_2
  L12_2.name = L13_2
  L13_2 = TRSTR
  L13_2 = L13_2["isometric_tutor.island_7.dialog_10"]
  L12_2.text = L13_2
  L12_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L12_2.speaker = L3_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L6_2(L7_2, L8_2)
  L6_2 = L1_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.wait_close
  L6_2(L7_2)
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.dark_unfade
  L8_2 = 1
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.show_target_unit_modal
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.wait_close
  L7_2(L8_2)
  L7_2 = L1_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.move_camera_to
  L9_2 = L2_2.position
  L10_2 = 0.5
  L11_2 = L4_1.ease_in_out
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L1_2.battle
  L7_2.tutorial_move = nil
end

L4_1.play_quest_animation = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._on_animate_stage
  if L2_2 then
    return
  end
  L2_2 = A0_2._quest_model
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_target_unit_modal
    L2_2(L3_2)
  end
end

L4_1.on_quest_target_click = L5_1

function L5_1(A0_2, A1_2, A2_2)
end

L4_1.on_rune_interact = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.get_oponent_config = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.on_battle_win = L5_1
return L4_1
