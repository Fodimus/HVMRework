local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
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
L4_1 = "ui.tutorial_fader"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.tutorial2_battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.stage_battle"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "battle.hp_bar"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.alpha_fade"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.mr_stat"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = require
L14_1 = "model.battle.battle"
L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.init_positions
  L1_2(L2_2)
  L1_2 = L7_1.tutorial_play_config
  L2_2 = {}
  L2_2.bg = "bg_tutorial"
  L3_2 = L1_2.boss_hp_mod
  if not (0 < L3_2) then
    L3_2 = L1_2.boss_size_mod
    if not (0 < L3_2) then
      goto lbl_19
    end
  end
  L3_2 = 1
  ::lbl_19::
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.boss_position = L3_2
  L3_2 = L1_2.boss_size_mod
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.boss_size_mod = L3_2
  L3_2 = L1_2.boss_hp_mod
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.boss_hp_mod = L3_2
  L3_2 = L0_1.copy
  L4_2 = L7_1.tutorial_battle_enemies
  L4_2 = L4_2.data
  L3_2 = L3_2(L4_2)
  L2_2.monsters = L3_2
  L2_2.pd_mod = 0
  L2_2.id = 1
  L2_2.hp_mod = 0
  A0_2.wave_def = L2_2
  L2_2 = pairs
  L3_2 = A0_2.wave_def
  L3_2 = L3_2.monsters
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = 1
    L9_2 = 1
    L10_2 = 1
    L11_2 = 1
    L12_2 = 1
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L7_2[4] = L11_2
    L7_2[5] = L12_2
    L6_2.skills = L7_2
  end
  L2_2 = {}
  A0_2.right_info_list = L2_2
  L2_2 = L5_1.create_monsters
  L3_2 = A0_2
  L4_2 = A0_2.wave_def
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L3_3 = A0_3
    L2_3 = A0_3.set_camp
    L4_3 = L6_1.camp
    L4_3 = L4_3.right
    L2_3(L3_3, L4_3)
    L2_3 = A0_2.wave_def
    L2_3 = L2_3.monsters
    L2_3 = L2_3[A1_3]
    L2_3 = L2_3.ptarget
    if L2_3 then
      L2_3 = {}
      L3_3 = A0_2.wave_def
      L3_3 = L3_3.monsters
      L3_3 = L3_3[A1_3]
      L3_3 = L3_3.ptarget
      L2_3[1] = L3_3
      A0_3.predefined_targets = L2_3
    end
    L2_3 = A0_2.wave_def
    L2_3 = L2_3.monsters
    L2_3 = L2_3[A1_3]
    L2_3 = L2_3.hastev
    if L2_3 then
      L2_3 = L0_1.wraptable
      L3_3 = A0_3.def
      L4_3 = {}
      L5_3 = A0_2.wave_def
      L5_3 = L5_3.monsters
      L5_3 = L5_3[A1_3]
      L5_3 = L5_3.hastev
      L4_3.HASTEV = L5_3
      L2_3 = L2_3(L3_3, L4_3)
      A0_3.def = L2_3
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.add_unit
    L4_3 = A0_3
    L2_3(L3_3, L4_3)
    L2_3 = {}
    L3_3 = A0_2.stage_rect
    L3_3 = L3_3.maxX
    L4_3 = A0_2.initial_positions
    L4_3 = L4_3[A1_3]
    L4_3 = L4_3[1]
    L3_3 = L3_3 - L4_3
    L4_3 = A0_2.initial_positions
    L4_3 = L4_3[A1_3]
    L4_3 = L4_3[2]
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    A0_3.position = L2_3
    L2_3 = {}
    A0_3.loot = L2_3
    L2_3 = table
    L2_3 = L2_3.insert
    L3_3 = A0_2.right_info_list
    L4_3 = {}
    L5_3 = A0_3.def
    L5_3 = L5_3.id
    L4_3.id = L5_3
    L5_3 = A0_3.stars
    L4_3.stars = L5_3
    L5_3 = A0_3.rank
    L4_3.rank = L5_3
    L5_3 = A0_3.level
    L4_3.level = L5_3
    L5_3 = A0_3.unit_id
    L4_3.unit_id = L5_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_3.proto
    L3_3 = A0_2.wave_def
    L3_3 = L3_3.monsters
    L3_3 = L3_3[A1_3]
    L3_3 = L3_3.range
    L2_3.range = L3_3
  end
  
  L6_2 = hp_info
  L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.hide_unit_info = true
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.range
    if L1_3 then
      L1_3 = A0_3.range
      if 0 < L1_3 then
        L1_3 = A0_3.range
        return L1_3
      end
    end
    L1_3 = L7_1.units
    L1_3 = L1_3.by_id
    L2_3 = A0_3.id
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.basic_skill
    L1_3 = L1_3.max_range
    return L1_3
  end
  
  if A1_2 then
    L3_2 = table
    L3_2 = L3_2.sort
    L4_2 = A0_2
    
    function L5_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = L2_2
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = A1_3
      L3_3 = L3_3(L4_3)
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L3_2(L4_2, L5_2)
  else
    L3_2 = table
    L3_2 = L3_2.sort
    L4_2 = A0_2
    
    function L5_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = L2_2
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = A1_3
      L3_3 = L3_3(L4_3)
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L3_2(L4_2, L5_2)
  end
end

L12_1.sort_hero_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = ipairs
  L2_2 = A0_2.initial_positions
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L7_1.tutorial_play_config
    L7_2 = "init_pos_unit_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2[1]
    if L6_2 then
      L6_2 = A0_2.initial_positions
      L7_2 = {}
      L8_2 = L7_1.tutorial_play_config
      L9_2 = "init_pos_unit_"
      L10_2 = L4_2
      L9_2 = L9_2 .. L10_2
      L8_2 = L8_2[L9_2]
      L8_2 = L8_2[1]
      L9_2 = L7_1.tutorial_play_config
      L10_2 = "init_pos_unit_"
      L11_2 = L4_2
      L10_2 = L10_2 .. L11_2
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2[2]
      L9_2 = L9_2 + 35
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L6_2[L4_2] = L7_2
    end
  end
end

L12_1.init_positions = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L11_1.check_start = L13_1
L13_1 = nil
L14_1 = nil

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = -L6_2
    L1_2[L5_2] = L7_2
  end
  return L1_2
end

L16_1 = L7_1.tutorial_play_config
L16_1 = L16_1.zoom_dscales
L17_1 = L7_1.tutorial_play_config
L17_1 = L17_1.rotate_dscales
L18_1 = L15_1
L19_1 = L16_1
L18_1 = L18_1(L19_1)
L19_1 = L15_1
L20_1 = L17_1
L19_1 = L19_1(L20_1)
L20_1 = L7_1.tutorial_play_config
L20_1 = L20_1.units_zoom_dscale
L21_1 = L7_1.tutorial_play_config
L21_1 = L21_1.units_rotate_dscale
L22_1 = L7_1.tutorial_play_config
L22_1 = L22_1.units_scale_at_end
L23_1 = nil

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L10_1
  L2_2 = L1_2
  L1_2 = L1_2.stat_tutorial_start
  L1_2(L2_2)
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  L1_2.stage = A0_2
  L2_2 = L12_1
  L2_2 = L2_2()
  A0_2.battle_model = L2_2
  L2_2 = L4_1
  L3_2 = A0_2.battle_model
  L2_2 = L2_2(L3_2)
  A0_2.battle = L2_2
  L2_2 = L7_1.tutorial_play_config
  A0_2.play_config = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_background_offset
  L2_2(L3_2)
  L2_2 = A0_2.battle
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = pairs
    L3_3 = A0_3.units
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L8_3 = L6_3
      L7_3 = L6_3.update
      L9_3 = A1_3
      L7_3(L8_3, L9_3)
      L7_3 = L6_3.model
      L7_3 = L7_3.forwarded
      if L7_3 then
        L7_3 = L6_3.root
        L7_3.Order = 1000
      end
    end
  end
  
  L2_2.process_units = L3_2
  L2_2 = L7_1.tutorial_battle_heroes
  L2_2 = L2_2.by_no
  L2_2 = L2_2[1]
  L2_2 = L2_2.id
  L3_2 = L7_1.tutorial_battle_heroes
  L3_2 = L3_2.by_no
  L3_2 = L3_2[4]
  L3_2 = L3_2.id
  L4_2 = L0_1.copy
  L5_2 = L7_1.tutorial_battle_heroes
  L5_2 = L5_2.data
  L4_2 = L4_2(L5_2)
  A0_2.heroes_data = L4_2
  L4_2 = pairs
  L5_2 = A0_2.heroes_data
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L10_2 = 1
    L11_2 = 1
    L12_2 = 1
    L13_2 = 1
    L14_2 = 1
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L9_2[5] = L14_2
    L8_2.skills = L9_2
  end
  L4_2 = A0_2.battle_model
  L5_2 = L4_2
  L4_2 = L4_2.init_left_camp
  L6_2 = A0_2.heroes_data
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = A0_2.battle_model
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = L6_1.camp
  L7_2 = L7_2.left
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L8_2.intro_movie = true
    L9_2 = L8_2.def
    L9_2 = L9_2.id
    L4_2[L9_2] = L8_2
  end
  L5_2 = {}
  L6_2 = A0_2.battle_model
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = L6_1.camp
  L8_2 = L8_2.right
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.id
    L5_2[L10_2] = L9_2
  end
  L6_2 = nil
  
  function L7_2(A0_3)
    local L1_3
    L1_3 = A0_3.stage
    L1_3 = L1_3.battle
    return L1_3
  end
  
  L1_2.create_battle = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.stage
    L1_3 = L1_3.battle_model
    L1_3.tutorial_complete = true
    L1_3 = L6_2
    if L1_3 then
      L1_3 = application
      L1_3 = L1_3.thread
      L2_3 = L1_3
      L1_3 = L1_3.RemoveThread
      L3_3 = L6_2
      L1_3(L2_3, L3_3)
      L1_3 = L6_2
      L2_3 = L1_3
      L1_3 = L1_3.Clear
      L1_3(L2_3)
      L1_3 = nil
      L6_2 = L1_3
      L1_3 = log
      L1_3 = L1_3.error
      L2_3 = "[tutorial]"
      L3_3 = "unexpected battle end, reset stage"
      L1_3(L2_3, L3_3)
      L1_3 = A0_3.stage
      L1_3 = L1_3.scene
      L2_3 = L1_3
      L1_3 = L1_3.pop
      L1_3(L2_3)
      L1_3 = L2_1.current_scene
      L1_3 = L1_3.map
      L2_3 = L1_3
      L1_3 = L1_3.scroll_and_lock
      L3_3 = "arsenal"
      L1_3(L2_3, L3_3)
      L1_3 = L2_1.current_scene
      L1_3 = L1_3.map
      L2_3 = L1_3
      L1_3 = L1_3.scroll_and_lock
      L3_3 = nil
      L1_3(L2_3, L3_3)
      L1_3 = A0_3.stage
      L2_3 = L1_3
      L1_3 = L1_3.complete
      L1_3(L2_3)
    end
  end
  
  L1_2.on_complete = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A1_3.tutotial_allow_manual_cast
    if L2_3 then
      A1_3.tutotial_allow_manual_cast = false
      L3_3 = A1_3
      L2_3 = A1_3.emmit_cast_manual_skill
      L2_3(L3_3)
    end
  end
  
  L1_2.on_hero_click = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3
    L2_3 = A1_3.tutotial_allow_manual_cast
    if not L2_3 then
      L2_3 = false
      return L2_3
    end
    L2_3 = A1_3.can_cast_manual
    if L2_3 then
      L2_3 = A0_3.stage
      L2_3 = L2_3.battle
      L2_3 = L2_3.model
      L2_3 = L2_3.running
    end
    return L2_3
  end
  
  L1_2.check_can_cast_manual = L7_2
  
  function L7_2(A0_3, A1_3)
    L14_1 = A1_3
  end
  
  L1_2.on_show_next_wave_btn = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.battle_model
    L1_3 = L1_3.tick
    while true do
      L2_3 = A0_2.battle_model
      L2_3 = L2_3.tick
      L3_3 = L1_3 + A0_3
      if not (L2_3 < L3_3) then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
    end
  end
  
  L1_2.hide_params_on_btns = true
  L8_2 = L2_1
  L9_2 = L8_2
  L8_2 = L8_2.present
  L10_2 = "TutorialBattleScene"
  L11_2 = L1_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  A0_2.scene = L8_2
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.send_event
  L10_2 = "tutorial"
  L11_2 = {}
  L12_2 = "intro"
  L11_2.k1 = "start"
  L11_2[1] = L12_2
  L8_2(L9_2, L10_2, L11_2)
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L2_3 = pairs
    L3_3 = L4_2
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = L2_2
      if L5_3 == L7_3 then
        L8_3 = L6_3
        L7_3 = L6_3.process_move
        L9_3 = A0_3
        L10_3 = A0_3
        L7_3(L8_3, L9_3, L10_3)
        L7_3 = L6_3.delegate
        L8_3 = Sandbox
        L8_3 = L8_3.Vector2f
        L9_3 = L6_3.position
        L9_3 = L9_3[1]
        L10_3 = L6_3.position
        L10_3 = L10_3[2]
        L8_3 = L8_3(L9_3, L10_3)
        L7_3.position = L8_3
        L7_3 = L6_3.delegate
        L8_3 = L7_3
        L7_3 = L7_3.update_position
        L7_3(L8_3)
      elseif A1_3 then
        L7_3 = Sandbox
        L7_3 = L7_3.Vector2f
        L8_3 = L6_3.position
        L8_3 = L8_3[1]
        L8_3 = L8_3 + A1_3
        L9_3 = L6_3.position
        L9_3 = L9_3[2]
        L7_3 = L7_3(L8_3, L9_3)
        L8_3 = L6_3.delegate
        L8_3.position = L7_3
        L8_3 = L6_3.delegate
        L9_3 = L8_3
        L8_3 = L8_3.update_position
        L8_3(L9_3)
      end
    end
  end
  
  L9_2 = Sandbox
  L9_2 = L9_2.LuaThread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3, L30_3, L31_3
    L0_3 = A0_2.play_config
    L0_3 = L0_3.cheers_count
    L1_3 = pairs
    L2_3 = L4_2
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.delegate
      
      function L7_3(A0_4, A1_4)
        local L2_4, L3_4, L4_4, L5_4
        L3_4 = A0_4
        L2_4 = A0_4.start_with_delay
        L4_4 = A1_4
        
        function L5_4()
          local L0_5, L1_5, L2_5, L3_5, L4_5, L5_5, L6_5, L7_5
          L0_5 = A0_4
          L1_5 = L0_5
          L0_5 = L0_5.start_animation
          L2_5 = "Cheer"
          L3_5 = false
          L0_5(L1_5, L2_5, L3_5)
          L0_5 = 1
          L1_5 = L0_3
          L1_5 = L1_5 - 1
          L2_5 = 1
          for L3_5 = L0_5, L1_5, L2_5 do
            L4_5 = A0_4
            L5_5 = L4_5
            L4_5 = L4_5.add_animation
            L6_5 = "Cheer"
            L7_5 = false
            L4_5(L5_5, L6_5, L7_5)
          end
          L0_5 = A0_4
          L1_5 = L0_5
          L0_5 = L0_5.add_animation
          L2_5 = "Idle"
          L3_5 = true
          L0_5(L1_5, L2_5, L3_5)
        end
        
        L2_4(L3_4, L4_4, L5_4)
      end
      
      L6_3.cheer = L7_3
    end
    L1_3 = A0_2.battle_model
    L2_3 = L1_3
    L1_3 = L1_3.foreach_alive_unit
    L3_3 = L6_1.camp
    L3_3 = L3_3.both
    L1_3, L2_3, L3_3 = L1_3(L2_3, L3_3)
    for L4_3 in L1_3, L2_3, L3_3 do
      L5_3 = L4_3.delegate
      L5_3 = L5_3.bars
      L5_3 = L5_3._container
      L6_3 = L5_3
      L5_3 = L5_3.RemoveFromScene
      L5_3(L6_3)
      L5_3 = L4_3.delegate
      L6_3 = L8_1
      L8_3 = L4_3
      L7_3 = L4_3.is_player
      L7_3 = L7_3(L8_3)
      L8_3 = L4_3.delegate
      L6_3 = L6_3(L7_3, L8_3)
      L5_3.bars = L6_3
      L5_3 = L4_3.delegate
      L5_3 = L5_3.bars
      L6_3 = L5_3
      L5_3 = L5_3.create_hp_dividers
      L7_3 = L4_3.attribs
      L7_3 = L7_3.HP
      L8_3 = L4_3.config
      L8_3 = L8_3.hp_mod
      if not L8_3 then
        L8_3 = 1
      end
      L5_3(L6_3, L7_3, L8_3)
      L5_3 = L4_3.delegate
      L5_3 = L5_3.battle
      L5_3 = L5_3.ui_scene
      L6_3 = L5_3
      L5_3 = L5_3.AddObject
      L7_3 = L4_3.delegate
      L7_3 = L7_3.bars
      L7_3 = L7_3._container
      L5_3(L6_3, L7_3)
    end
    L1_3 = L3_1
    L1_3 = L1_3()
    L3_3 = L1_3
    L2_3 = L1_3.hide
    L2_3(L3_3)
    L2_3 = require
    L3_3 = "client.context"
    L2_3 = L2_3(L3_3)
    L2_3 = L2_3.instance
    L3_3 = nil
    L4_3 = MyGUI
    L4_3 = L4_3.LayoutManager
    L4_3 = L4_3.getInstancePtr
    L4_3 = L4_3()
    L5_3 = L4_3
    L4_3 = L4_3.loadLayout
    L6_3 = "ui/tutorial/skip.layout"
    L7_3 = ""
    L8_3 = L1_3.ui
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
    L4_3 = L4_3[1]
    L5_3 = {}
    L6_3 = L1_3.ui
    L6_3 = L6_3.width
    L7_3 = L4_3.width
    L6_3 = L6_3 - L7_3
    L7_3 = 0
    L5_3[1] = L6_3
    L5_3[2] = L7_3
    L4_3.position = L5_3
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "skip_button"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4
      L0_4 = L2_3
      L1_4 = L0_4
      L0_4 = L0_4.execute
      L2_4 = require
      L3_4 = "model.commands"
      L2_4 = L2_4(L3_4)
      L2_4 = L2_4.tutorial_complete
      L3_4 = {}
      L3_4.line = "intro"
      L3_4.stage = 100
      L2_4, L3_4, L4_4 = L2_4(L3_4)
      L0_4 = L0_4(L1_4, L2_4, L3_4, L4_4)
      if L0_4 then
        L0_4 = application
        L0_4 = L0_4.stat
        L1_4 = L0_4
        L0_4 = L0_4.send_event
        L2_4 = "tutorial"
        L3_4 = {}
        L4_4 = "intro"
        L3_4.k1 = "skip"
        L3_4[1] = L4_4
        L0_4(L1_4, L2_4, L3_4)
        L0_4 = application
        L0_4 = L0_4.app
        L1_4 = L0_4
        L0_4 = L0_4.Restart
        L0_4(L1_4)
      end
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = L9_1
    L6_3 = L4_3
    L5_3 = L5_3(L6_3)
    L3_3 = L5_3
    L5_3 = A0_2.scene
    L6_3 = L5_3
    L5_3 = L5_3.heroes_visible
    L7_3 = false
    L5_3(L6_3, L7_3)
    L5_3 = A0_2.battle
    L6_3 = L5_3
    L5_3 = L5_3.look_only_forward
    L5_3(L6_3)
    L5_3 = A0_2.battle
    L6_3 = L5_3
    L5_3 = L5_3.block_attack
    L5_3(L6_3)
    L5_3 = L7_2
    L6_3 = 5
    L5_3(L6_3)
    if L3_3 then
      L6_3 = L3_3
      L5_3 = L3_3.show
      L5_3(L6_3)
    end
    L5_3 = 0
    L6_3 = nil
    L7_3 = L2_2
    L7_3 = L4_2[L7_3]
    L7_3 = L7_3.position
    L7_3 = L7_3[1]
    L8_3 = application
    L8_3 = L8_3.size
    L8_3 = L8_3.width
    L7_3 = L7_3 - L8_3
    L7_3 = L7_3 + 400
    L8_3 = L7_3
    L9_3 = L7_3 + 10
    while L7_3 <= L8_3 do
      L10_3 = A0_2
      L11_3 = L10_3
      L10_3 = L10_3.get_camera_progress
      L10_3 = L10_3(L11_3)
      L8_3 = L10_3
      L10_3 = coroutine
      L10_3 = L10_3.yield
      L10_3 = L10_3()
      L5_3 = L5_3 + L10_3
      L11_3 = A0_2.battle
      L12_3 = L11_3
      L11_3 = L11_3.move_backgrounds
      L13_3 = L5_3
      L11_3(L12_3, L13_3)
      if L9_3 > L8_3 and not L6_3 then
        L11_3 = A0_2.battle
        L11_3 = L11_3.zoomed
        if not L11_3 then
          L11_3 = A0_2.battle
          L12_3 = L11_3
          L11_3 = L11_3.zoom
          L13_3 = L16_1
          L14_3 = L20_1
          L11_3 = L11_3(L12_3, L13_3, L14_3)
          L6_3 = L11_3
          L12_3 = L6_3
          L11_3 = L6_3.Start
          L11_3(L12_3)
        end
      end
    end
    L10_3 = L7_2
    L11_3 = A0_2.play_config
    L11_3 = L11_3.ticks_before_dialog
    L10_3(L11_3)
    L10_3 = true
    if not L6_3 then
      L11_3 = A0_2.battle
      L12_3 = L11_3
      L11_3 = L11_3.zoom
      L13_3 = L16_1
      L14_3 = L20_1
      L11_3 = L11_3(L12_3, L13_3, L14_3)
      L12_3 = L11_3
      L11_3 = L11_3.Start
      L11_3(L12_3)
    end
    while true do
      L11_3 = A0_2.battle
      L11_3 = L11_3.zoomed
      if L11_3 then
        break
      end
      L11_3 = coroutine
      L11_3 = L11_3.yield
      L11_3()
    end
    L11_3 = A0_2.battle
    L12_3 = L11_3
    L11_3 = L11_3.rotate
    L13_3 = L17_1
    L14_3 = L21_1
    L15_3 = L6_1.camp
    L15_3 = L15_3.right
    L11_3 = L11_3(L12_3, L13_3, L14_3, L15_3)
    L12_3 = L11_3
    L11_3 = L11_3.Start
    L11_3(L12_3)
    while true do
      L11_3 = A0_2.battle
      L11_3 = L11_3.rotated
      if L11_3 then
        break
      end
      L11_3 = coroutine
      L11_3 = L11_3.yield
      L11_3()
    end
    L11_3 = A0_2.scene
    L12_3 = L11_3
    L11_3 = L11_3.show_npc_caption
    L13_3 = L5_2[19]
    L14_3 = TRSTR
    L14_3 = L14_3["tutorial.we_grabbed_your_castle"]
    L15_3 = "right"
    L16_3 = L10_3
    L17_3 = L1_3
    L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3)
    L11_3 = application
    L11_3 = L11_3.stat
    L12_3 = L11_3
    L11_3 = L11_3.send_event
    L13_3 = "tutorial"
    L14_3 = {}
    L15_3 = "intro"
    L14_3.k1 = "1"
    L14_3[1] = L15_3
    L11_3(L12_3, L13_3, L14_3)
    L11_3 = A0_2.battle
    L12_3 = L11_3
    L11_3 = L11_3.rotate
    L13_3 = L19_1
    L14_3 = L20_1
    L15_3 = L6_1.camp
    L15_3 = L15_3.right
    L11_3 = L11_3(L12_3, L13_3, L14_3, L15_3)
    L12_3 = L11_3
    L11_3 = L11_3.Start
    L11_3(L12_3)
    while true do
      L11_3 = A0_2.battle
      L11_3 = L11_3.rotated
      if not L11_3 then
        break
      end
      L11_3 = coroutine
      L11_3 = L11_3.yield
      L11_3()
    end
    if L3_3 then
      L12_3 = L3_3
      L11_3 = L3_3.hide
      L11_3(L12_3)
    end
    L11_3 = A0_2.battle
    L12_3 = L11_3
    L11_3 = L11_3.rotate
    L13_3 = L17_1
    L14_3 = L21_1
    L15_3 = L6_1.camp
    L15_3 = L15_3.left
    L11_3 = L11_3(L12_3, L13_3, L14_3, L15_3)
    L12_3 = L11_3
    L11_3 = L11_3.Start
    L11_3(L12_3)
    while true do
      L11_3 = A0_2.battle
      L11_3 = L11_3.rotated
      if L11_3 then
        break
      end
      L11_3 = coroutine
      L11_3 = L11_3.yield
      L11_3()
    end
    L11_3 = A0_2.scene
    L12_3 = L11_3
    L11_3 = L11_3.show_npc_caption
    L13_3 = L2_2
    L13_3 = L4_2[L13_3]
    L14_3 = TRSTR
    L14_3 = L14_3["tutorial.we_got_to_the_goal"]
    L15_3 = "left"
    L16_3 = not L10_3
    L17_3 = L1_3
    L18_3 = true
    L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3)
    L11_3 = application
    L11_3 = L11_3.stat
    L12_3 = L11_3
    L11_3 = L11_3.send_event
    L13_3 = "tutorial"
    L14_3 = {}
    L15_3 = "intro"
    L14_3.k1 = "2"
    L14_3[1] = L15_3
    L11_3(L12_3, L13_3, L14_3)
    L11_3 = A0_2.battle
    L12_3 = L11_3
    L11_3 = L11_3.rotate
    L13_3 = L19_1
    L14_3 = L20_1
    L15_3 = L6_1.camp
    L15_3 = L15_3.left
    L11_3 = L11_3(L12_3, L13_3, L14_3, L15_3)
    L12_3 = L11_3
    L11_3 = L11_3.Start
    L11_3(L12_3)
    while true do
      L11_3 = A0_2.battle
      L11_3 = L11_3.rotated
      if not L11_3 then
        break
      end
      L11_3 = coroutine
      L11_3 = L11_3.yield
      L11_3()
    end
    L11_3 = A0_2.battle
    L12_3 = L11_3
    L11_3 = L11_3.zoom
    L13_3 = L18_1
    L14_3 = L22_1
    L11_3 = L11_3(L12_3, L13_3, L14_3)
    L12_3 = L11_3
    L11_3 = L11_3.Start
    L11_3(L12_3)
    while true do
      L11_3 = A0_2.battle
      L11_3 = L11_3.zoomed
      if not L11_3 then
        break
      end
      L11_3 = coroutine
      L11_3 = L11_3.yield
      L11_3()
    end
    L11_3 = A0_2.scene
    L12_3 = L11_3
    L11_3 = L11_3.heroes_visible
    L13_3 = true
    L11_3(L12_3, L13_3)
    L11_3 = A0_2.scene
    L12_3 = L11_3
    L11_3 = L11_3.drop_up_heroes
    L11_3(L12_3)
    L11_3 = A0_2.battle
    L12_3 = L11_3
    L11_3 = L11_3.unblock_attack
    L11_3(L12_3)
    L11_3 = L2_2
    L11_3 = L4_2[L11_3]
    L13_3 = L11_3
    L12_3 = L11_3.update_skills
    L14_3 = 0
    L15_3 = 0
    L12_3(L13_3, L14_3, L15_3)
    L12_3 = A0_2
    L13_3 = L12_3
    L12_3 = L12_3.prepare_manual_cast
    L14_3 = L11_3
    L15_3 = L11_3.mp
    L12_3(L13_3, L14_3, L15_3)
    L12_3 = A0_2
    L13_3 = L12_3
    L12_3 = L12_3.wait_manual_cast_apply
    L14_3 = L11_3
    L15_3 = 3
    L16_3 = "tutorial.touch_to_use_skill"
    L12_3(L13_3, L14_3, L15_3, L16_3)
    L12_3 = A0_2.play_config
    L12_3 = L12_3.enable_manual_cast_popups
    if L12_3 then
      L12_3 = L7_2
      L13_3 = 33
      L12_3(L13_3)
    end
    L12_3 = L3_2
    L11_3 = L4_2[L12_3]
    L12_3 = A0_2
    L13_3 = L12_3
    L12_3 = L12_3.prepare_manual_cast
    L14_3 = L11_3
    L12_3(L13_3, L14_3)
    L12_3 = A0_2
    L13_3 = L12_3
    L12_3 = L12_3.wait_manual_cast_apply
    L14_3 = L11_3
    L15_3 = 4
    L16_3 = "tutorial.druid_skill_info"
    L12_3(L13_3, L14_3, L15_3, L16_3)
    L12_3 = A0_2.play_config
    L12_3 = L12_3.enable_manual_cast_popups
    if L12_3 then
      L12_3 = L7_2
      L13_3 = 60
      L12_3(L13_3)
    end
    L11_3 = L4_2[52]
    L12_3 = A0_2
    L13_3 = L12_3
    L12_3 = L12_3.prepare_manual_cast
    L14_3 = L11_3
    L12_3(L13_3, L14_3)
    L12_3 = A0_2
    L13_3 = L12_3
    L12_3 = L12_3.wait_manual_cast_apply
    L14_3 = L11_3
    L15_3 = 5
    L16_3 = "tutorial.aoe_info"
    L12_3(L13_3, L14_3, L15_3, L16_3)
    L12_3 = nil
    L6_2 = L12_3
    while true do
      L12_3 = A0_2.battle_model
      L12_3 = L12_3.tutorial_complete
      if L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.scene
    L13_3 = L12_3
    L12_3 = L12_3.pause_battle
    L12_3(L13_3)
    L12_3 = A0_2.scene
    L12_3 = L12_3.battle
    L12_3.active = false
    L12_3 = A0_2.scene
    L12_3 = L12_3.battle
    L13_3 = L12_3
    L12_3 = L12_3.remove_effects
    L12_3(L13_3)
    L12_3 = A0_2.scene
    L13_3 = L12_3
    L12_3 = L12_3.drop_down_heroes
    L12_3(L13_3)
    L12_3 = A0_2.battle
    L13_3 = L12_3
    L12_3 = L12_3.zoom
    L14_3 = L16_1
    L15_3 = L20_1
    L12_3 = L12_3(L13_3, L14_3, L15_3)
    L6_3 = L12_3
    L13_3 = L6_3
    L12_3 = L6_3.Start
    L12_3(L13_3)
    while true do
      L12_3 = A0_2.battle
      L12_3 = L12_3.zoomed
      if L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.battle
    L13_3 = L12_3
    L12_3 = L12_3.rotate
    L14_3 = L17_1
    L15_3 = L21_1
    L16_3 = L6_1.camp
    L16_3 = L16_3.right
    L12_3 = L12_3(L13_3, L14_3, L15_3, L16_3)
    L13_3 = L12_3
    L12_3 = L12_3.Start
    L12_3(L13_3)
    while true do
      L12_3 = A0_2.battle
      L12_3 = L12_3.rotated
      if L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.scene
    L13_3 = L12_3
    L12_3 = L12_3.show_npc_caption
    L14_3 = L2_2
    L14_3 = L4_2[L14_3]
    L15_3 = TRSTR
    L15_3 = L15_3["tutorial.we_win"]
    L16_3 = "right"
    L17_3 = not L10_3
    L18_3 = L1_3
    L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3)
    L12_3 = application
    L12_3 = L12_3.stat
    L13_3 = L12_3
    L12_3 = L12_3.send_event
    L14_3 = "tutorial"
    L15_3 = {}
    L16_3 = "intro"
    L15_3.k1 = "6"
    L15_3[1] = L16_3
    L12_3(L13_3, L14_3, L15_3)
    L12_3 = A0_2.battle
    L13_3 = L12_3
    L12_3 = L12_3.rotate
    L14_3 = L19_1
    L15_3 = L20_1
    L16_3 = L6_1.camp
    L16_3 = L16_3.right
    L12_3 = L12_3(L13_3, L14_3, L15_3, L16_3)
    L13_3 = L12_3
    L12_3 = L12_3.Start
    L12_3(L13_3)
    while true do
      L12_3 = A0_2.battle
      L12_3 = L12_3.rotated
      if not L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.battle
    L13_3 = L12_3
    L12_3 = L12_3.rotate
    L14_3 = L17_1
    L15_3 = L21_1
    L16_3 = L6_1.camp
    L16_3 = L16_3.left
    L12_3 = L12_3(L13_3, L14_3, L15_3, L16_3)
    L13_3 = L12_3
    L12_3 = L12_3.Start
    L12_3(L13_3)
    while true do
      L12_3 = A0_2.battle
      L12_3 = L12_3.rotated
      if L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.scene
    L13_3 = L12_3
    L12_3 = L12_3.show_npc_caption
    L14_3 = L3_2
    L14_3 = L4_2[L14_3]
    L15_3 = TRSTR
    L15_3 = L15_3["tutorial.go_to_castle"]
    L16_3 = "left"
    L17_3 = not L10_3
    L18_3 = L1_3
    L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3)
    L12_3 = application
    L12_3 = L12_3.stat
    L13_3 = L12_3
    L12_3 = L12_3.send_event
    L14_3 = "tutorial"
    L15_3 = {}
    L16_3 = "intro"
    L15_3.k1 = "7"
    L15_3[1] = L16_3
    L12_3(L13_3, L14_3, L15_3)
    L12_3 = A0_2.battle
    L13_3 = L12_3
    L12_3 = L12_3.rotate
    L14_3 = L19_1
    L15_3 = L20_1
    L16_3 = L6_1.camp
    L16_3 = L16_3.left
    L12_3 = L12_3(L13_3, L14_3, L15_3, L16_3)
    L13_3 = L12_3
    L12_3 = L12_3.Start
    L12_3(L13_3)
    while true do
      L12_3 = A0_2.battle
      L12_3 = L12_3.rotated
      if not L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.battle
    L13_3 = L12_3
    L12_3 = L12_3.rotate
    L14_3 = L17_1
    L15_3 = L21_1
    L16_3 = L6_1.camp
    L16_3 = L16_3.right
    L12_3 = L12_3(L13_3, L14_3, L15_3, L16_3)
    L13_3 = L12_3
    L12_3 = L12_3.Start
    L12_3(L13_3)
    while true do
      L12_3 = A0_2.battle
      L12_3 = L12_3.rotated
      if L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.scene
    L13_3 = L12_3
    L12_3 = L12_3.show_npc_caption
    L14_3 = L2_2
    L14_3 = L4_2[L14_3]
    L15_3 = TRSTR
    L15_3 = L15_3["tutorial.thank_you"]
    L16_3 = "right"
    L17_3 = not L10_3
    L18_3 = L1_3
    L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3)
    L12_3 = application
    L12_3 = L12_3.stat
    L13_3 = L12_3
    L12_3 = L12_3.send_event
    L14_3 = "tutorial"
    L15_3 = {}
    L16_3 = "intro"
    L15_3.k1 = "8"
    L15_3[1] = L16_3
    L12_3(L13_3, L14_3, L15_3)
    L12_3 = A0_2.battle
    L13_3 = L12_3
    L12_3 = L12_3.rotate
    L14_3 = L19_1
    L15_3 = L20_1
    L16_3 = L6_1.camp
    L16_3 = L16_3.right
    L12_3 = L12_3(L13_3, L14_3, L15_3, L16_3)
    L13_3 = L12_3
    L12_3 = L12_3.Start
    L12_3(L13_3)
    while true do
      L12_3 = A0_2.battle
      L12_3 = L12_3.rotated
      if not L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.battle
    L13_3 = L12_3
    L12_3 = L12_3.zoom
    L14_3 = L18_1
    L15_3 = L22_1
    L12_3 = L12_3(L13_3, L14_3, L15_3)
    L13_3 = L12_3
    L12_3 = L12_3.Start
    L12_3(L13_3)
    while true do
      L12_3 = A0_2.battle
      L12_3 = L12_3.zoomed
      if not L12_3 then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    L12_3 = A0_2.play_config
    L12_3 = L12_3.enable_arrow_step
    if L12_3 then
      L12_3 = A0_2
      L13_3 = L12_3
      L12_3 = L12_3.show_next_wave_step
      L14_3 = L8_2
      L12_3(L13_3, L14_3)
    end
    L12_3 = A0_2.scene
    L13_3 = L12_3
    L12_3 = L12_3.resume_battle
    L12_3(L13_3)
    L12_3 = _G
    L12_3 = L12_3.scroll_bg_speed
    L12_3 = L12_3 / 3
    L13_3 = false
    L14_3 = false
    L15_3 = L2_2
    L15_3 = L4_2[L15_3]
    L17_3 = L15_3
    L16_3 = L15_3.do_walk
    L18_3 = {}
    L19_3 = L15_3.position
    L19_3 = L19_3[1]
    L19_3 = L19_3 + 1000
    L20_3 = L15_3.position
    L20_3 = L20_3[2]
    L18_3[1] = L19_3
    L18_3[2] = L20_3
    L16_3(L17_3, L18_3)
    L16_3 = nil
    L17_3 = 450
    L18_3 = L15_3.battle
    L18_3 = L18_3.stage_rect
    L18_3 = L18_3.maxX
    L18_3 = L17_3 + L18_3
    L19_3 = L15_3.position
    L19_3 = L19_3[1]
    L18_3 = L18_3 - L19_3
    L19_3 = L15_3.walk_velocity
    L19_3 = L19_3[1]
    L20_3 = L18_3 / L19_3
    
    function L21_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4, L6_4
      L1_4 = 1.3333333333333333
      L2_4 = 1.7777777777777777
      L3_4 = 1
      L4_4 = 1.6666666666666667
      L5_4 = L4_4 - L3_4
      L6_4 = L2_4 - L1_4
      L5_4 = L5_4 / L6_4
      L6_4 = A0_4 - L1_4
      L5_4 = L5_4 * L6_4
      L5_4 = L3_4 + L5_4
      return L5_4
    end
    
    calculate_speed_coeff = L21_3
    L21_3 = calculate_speed_coeff
    L22_3 = application
    L22_3 = L22_3.size
    L22_3 = L22_3.width
    L23_3 = application
    L23_3 = L23_3.size
    L23_3 = L23_3.height
    L22_3 = L22_3 / L23_3
    L21_3 = L21_3(L22_3)
    L22_3 = log
    L22_3 = L22_3.debug
    L23_3 = "tutor_walk init unit position "
    L24_3 = L15_3.position
    L24_3 = L24_3[1]
    L25_3 = L15_3.position
    L25_3 = L25_3[2]
    L22_3(L23_3, L24_3, L25_3)
    L22_3 = log
    L22_3 = L22_3.debug
    L23_3 = "tutor_walk init unit"
    L24_3 = "speed"
    L25_3 = L19_3
    L26_3 = "distance"
    L27_3 = L18_3
    L28_3 = "time"
    L29_3 = L20_3
    L30_3 = "corr"
    L31_3 = L21_3
    L22_3(L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3, L30_3, L31_3)
    L22_3 = log
    L22_3 = L22_3.debug
    L23_3 = "tutor_walk init back"
    L24_3 = "speed"
    L25_3 = L12_3
    L26_3 = "distance"
    L27_3 = L13_1
    L28_3 = "time"
    L29_3 = scroll_time
    L22_3(L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3)
    
    function L22_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4
      L1_4 = true
      L2_4 = A0_4.walk_velocity
      L3_4 = A0_4.velocity
      L4_4 = L2_4[1]
      L5_4 = L21_3
      L4_4 = L4_4 * L5_4
      L3_4[1] = L4_4
      L3_4 = A0_4.velocity
      L4_4 = L2_4[2]
      L5_4 = L21_3
      L4_4 = L4_4 * L5_4
      L3_4[2] = L4_4
      L3_4 = A0_4.position
      L4_4 = L14_3
      if L4_4 then
        L4_4 = A0_4.velocity
        L4_4 = L4_4[1]
        if 0 < L4_4 then
          L4_4 = L16_3
          if not L4_4 then
            L4_4 = L3_4[1]
            L16_3 = L4_4
          end
          L4_4 = L3_4[1]
          L5_4 = L16_3
          L4_4 = L4_4 - L5_4
          L5_4 = L17_3
          if L4_4 > L5_4 then
            L4_4 = true
            L13_3 = L4_4
          end
        end
      end
      L4_4 = L2_4
      L5_4 = L1_4
      return L4_4, L5_4
    end
    
    L15_3.update_velocity = L22_3
    L15_3 = L7_3 - 100
    while true do
      L16_3 = A0_2
      L17_3 = L16_3
      L16_3 = L16_3.get_camera_progress
      L16_3 = L16_3(L17_3)
      if not (L15_3 < L16_3) then
        break
      end
      L16_3 = coroutine
      L16_3 = L16_3.yield
      L16_3 = L16_3()
      L5_3 = L5_3 + L16_3
      L17_3 = L8_2
      L18_3 = L16_3
      L17_3(L18_3)
      L17_3 = A0_2.battle
      L18_3 = L17_3
      L17_3 = L17_3.move_backgrounds
      L19_3 = L5_3
      L17_3(L18_3, L19_3)
    end
    L14_3 = true
    while not L13_3 do
      L16_3 = coroutine
      L16_3 = L16_3.yield
      L16_3 = L16_3()
      L17_3 = L8_2
      L18_3 = L16_3
      L17_3(L18_3)
    end
    L16_3 = A0_2.scene
    L17_3 = L16_3
    L16_3 = L16_3.pop
    L16_3(L17_3)
    L16_3 = L2_1.current_scene
    L16_3 = L16_3.map
    L17_3 = L16_3
    L16_3 = L16_3.scroll_and_lock
    L18_3 = "arsenal"
    L16_3(L17_3, L18_3)
    L16_3 = L2_1.current_scene
    L16_3 = L16_3.map
    L17_3 = L16_3
    L16_3 = L16_3.scroll_and_lock
    L18_3 = nil
    L16_3(L17_3, L18_3)
    L16_3 = A0_2
    L17_3 = L16_3
    L16_3 = L16_3.complete
    L16_3(L17_3)
  end
  
  L9_2 = L9_2(L10_2)
  L6_2 = L9_2
  L9_2 = application
  L9_2 = L9_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L6_2
  L9_2(L10_2, L11_2)
end

L11_1.start = L24_1
L24_1 = application
L24_1 = L24_1.size
L24_1 = L24_1.width
L24_1 = L24_1 - 655
L25_1 = -330

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.TranslateX
  L2_2 = L24_1
  L1_2 = L1_2 - L2_2
  return L1_2
end

L11_1.get_camera_progress = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.background_container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.Scale
  L23_1 = L2_2
  L2_2 = L25_1
  L1_2.TranslateX = L2_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.load_additional_background
  L4_2 = "bg_1"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L1_2 = L2_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.width
  L1_2.TranslateX = L2_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.bg_layers
  L2_2 = L2_2.container
  L3_2 = A0_2.battle
  L3_2 = L3_2.bg_layers
  L3_2 = L3_2.layer_road_idx
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L1_2 = L2_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.bg_layers
  L2_2 = L2_2.offset_x
  L3_2 = A0_2.battle
  L3_2 = L3_2.bg_layers
  L3_2 = L3_2.layer_road_idx
  L2_2 = L2_2[L3_2]
  L3_2 = L23_1
  L2_2 = L2_2 * L3_2
  L1_2.TranslateX = L2_2
end

L11_1.setup_background_offset = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L3_1
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.hide
  L5_2(L6_2)
  L5_2 = A0_2.play_config
  L5_2 = L5_2.enable_manual_cast_popups
  if L5_2 then
    L5_2 = A0_2.scene
    L6_2 = L5_2
    L5_2 = L5_2.show_popup_bottom
    L7_2 = TRSTR
    L7_2 = L7_2[A3_2]
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2.scene
    L6_2 = L5_2
    L5_2 = L5_2.pause_battle
    L5_2(L6_2)
  end
  L5_2 = assert
  L6_2 = A0_2.scene
  L7_2 = L6_2
  L6_2 = L6_2.find_hero_button
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "not found button "
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2._layout
  L7_2 = L4_2
  L6_2 = L4_2.show_pointer_on_widget
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  while true do
    L6_2 = A1_2.tutotial_allow_manual_cast
    if not L6_2 then
      break
    end
    L7_2 = A1_2
    L6_2 = A1_2.is_alive
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      break
    end
    L6_2 = A0_2.scene
    L6_2 = L6_2.battle
    L6_2 = L6_2.active
    if not L6_2 then
      break
    end
    L6_2 = coroutine
    L6_2 = L6_2.yield
    L6_2()
  end
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = "tutorial"
  L9_2 = {}
  L10_2 = "intro"
  L11_2 = tostring
  L12_2 = A2_2
  L11_2 = L11_2(L12_2)
  L9_2.k1 = L11_2
  L9_2[1] = L10_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.play_config
  L6_2 = L6_2.enable_manual_cast_popups
  if L6_2 then
    L6_2 = A0_2.scene
    L7_2 = L6_2
    L6_2 = L6_2.resume_battle
    L6_2(L7_2)
    L6_2 = A0_2.scene
    L7_2 = L6_2
    L6_2 = L6_2.hide_popup
    L6_2(L7_2)
  end
  L7_2 = L4_2
  L6_2 = L4_2.hide
  L6_2(L7_2)
end

L11_1.wait_manual_cast_apply = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.set_mp
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 100500
  end
  L3_2(L4_2, L5_2)
  A1_2.tutotial_allow_manual_cast = true
  while true do
    L3_2 = A1_2.can_cast_manual
    if L3_2 then
      break
    end
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2()
  end
end

L11_1.prepare_manual_cast = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.hide
  L3_2(L4_2)
  L3_2 = false
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.show_next_button
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = true
    L3_2 = L0_3
  end
  
  L4_2(L5_2, L6_2)
  while true do
    L4_2 = L14_1
    if L4_2 then
      break
    end
    L4_2 = coroutine
    L4_2 = L4_2.yield
    L4_2 = L4_2()
    L5_2 = A1_2
    L6_2 = L4_2
    L5_2(L6_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.align_hole
  L6_2 = {}
  L7_2 = L14_1.x
  L7_2 = L7_2 - 60
  L6_2.left = L7_2
  L7_2 = L14_1.y
  L7_2 = L7_2 - 60
  L6_2.top = L7_2
  L7_2 = L14_1.x
  L7_2 = L7_2 + 60
  L6_2.right = L7_2
  L7_2 = L14_1.y
  L7_2 = L7_2 + 60
  L6_2.bottom = L7_2
  L6_2.width = 120
  L6_2.height = 120
  L4_2(L5_2, L6_2)
  while not L3_2 do
    L4_2 = coroutine
    L4_2 = L4_2.yield
    L4_2 = L4_2()
    L5_2 = A1_2
    L6_2 = L4_2
    L5_2(L6_2)
  end
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "tutorial"
  L7_2 = {}
  L8_2 = "intro"
  L7_2.k1 = "9"
  L7_2[1] = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = L2_2
  L4_2 = L2_2.hide
  L4_2(L5_2)
end

L11_1.show_next_wave_step = L26_1
return L11_1
