local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L5_1 = "battle.tutorial_battle"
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
L13_1, L14_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1)

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.cd_speedup = 1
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
      goto lbl_20
    end
  end
  L3_2 = 1
  ::lbl_20::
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
  L3_2 = {}
  L2_2.monsters = L3_2
  L2_2.pd_mod = 0
  L2_2.id = 1
  L2_2.hp_mod = 0
  A0_2.wave_def = L2_2
  L2_2 = ipairs
  L3_2 = L7_1.tutorial_battle_enemies
  L3_2 = L3_2.data
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L10_2 = {}
    L11_2 = 1
    L12_2 = 1
    L13_2 = 1
    L14_2 = 1
    L15_2 = 1
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L10_2[3] = L13_2
    L10_2[4] = L14_2
    L10_2[5] = L15_2
    L9_2.skills = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.wave_def
    L9_2 = L9_2.monsters
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
      L7_2 = L7_1.tutorial_play_config
      L8_2 = "init_pos_unit_"
      L9_2 = L4_2
      L8_2 = L8_2 .. L9_2
      L7_2 = L7_2[L8_2]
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

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L4_2 = {}
  A0_2.heroes_data = L4_2
  L4_2 = ipairs
  L5_2 = L7_1.tutorial_battle_heroes
  L5_2 = L5_2.data
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.wraptable
    L10_2 = L8_2
    L11_2 = {}
    L12_2 = {}
    L13_2 = 1
    L14_2 = 1
    L15_2 = 1
    L16_2 = 1
    L17_2 = 1
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L12_2[3] = L15_2
    L12_2[4] = L16_2
    L12_2[5] = L17_2
    L11_2.skills = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.heroes_data
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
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
      L1_3 = application
      L1_3 = L1_3.thread
      L2_3 = L1_3
      L1_3 = L1_3.AddThread
      
      function L3_3()
        local L0_4, L1_4
        L0_4 = A0_3.stage
        L1_4 = L0_4
        L0_4 = L0_4.process_finish_battle
        L0_4(L1_4)
      end
      
      L1_3(L2_3, L3_3)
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
    local L2_3
    L2_3 = A0_3.stage
    L2_3.next_wave_btn_pos = A1_3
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
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3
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
    L5_3 = L7_2
    L6_3 = A0_2.play_config
    L6_3 = L6_3.ticks_before_dialog
    L5_3(L6_3)
    L5_3 = true
    L6_3 = A0_2.scene
    L7_3 = L6_3
    L6_3 = L6_3.show_npc_caption
    L8_3 = L5_2[19]
    L9_3 = TRSTR
    L9_3 = L9_3["tutorial.we_grabbed_your_castle"]
    L10_3 = "right"
    L11_3 = L5_3
    L12_3 = L1_3
    L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    L6_3 = application
    L6_3 = L6_3.stat
    L7_3 = L6_3
    L6_3 = L6_3.send_event
    L8_3 = "tutorial"
    L9_3 = {}
    L10_3 = "intro"
    L9_3.k1 = "1"
    L9_3[1] = L10_3
    L6_3(L7_3, L8_3, L9_3)
    if L3_3 then
      L7_3 = L3_3
      L6_3 = L3_3.hide
      L6_3(L7_3)
    end
    L6_3 = A0_2.scene
    L7_3 = L6_3
    L6_3 = L6_3.show_npc_caption
    L8_3 = L2_2
    L8_3 = L4_2[L8_3]
    L9_3 = TRSTR
    L9_3 = L9_3["tutorial.we_got_to_the_goal"]
    L10_3 = "left"
    L11_3 = not L5_3
    L12_3 = L1_3
    L13_3 = true
    L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    L6_3 = application
    L6_3 = L6_3.stat
    L7_3 = L6_3
    L6_3 = L6_3.send_event
    L8_3 = "tutorial"
    L9_3 = {}
    L10_3 = "intro"
    L9_3.k1 = "2"
    L9_3[1] = L10_3
    L6_3(L7_3, L8_3, L9_3)
    L6_3 = A0_2.scene
    L7_3 = L6_3
    L6_3 = L6_3.heroes_visible
    L8_3 = true
    L6_3(L7_3, L8_3)
    L6_3 = A0_2.scene
    L7_3 = L6_3
    L6_3 = L6_3.drop_up_heroes
    L6_3(L7_3)
    L6_3 = A0_2.battle
    L7_3 = L6_3
    L6_3 = L6_3.unblock_attack
    L6_3(L7_3)
    L6_3 = L2_2
    L6_3 = L4_2[L6_3]
    L8_3 = L6_3
    L7_3 = L6_3.update_skills
    L9_3 = 0
    L10_3 = 0
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.prepare_manual_cast
    L9_3 = L6_3
    L10_3 = L6_3.mp
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.wait_manual_cast_apply
    L9_3 = L6_3
    L10_3 = 3
    L11_3 = "tutorial.touch_to_use_skill"
    L7_3(L8_3, L9_3, L10_3, L11_3)
    L7_3 = A0_2.play_config
    L7_3 = L7_3.enable_manual_cast_popups
    if L7_3 then
      L7_3 = L7_2
      L8_3 = 33
      L7_3(L8_3)
    end
    L7_3 = L3_2
    L6_3 = L4_2[L7_3]
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.prepare_manual_cast
    L9_3 = L6_3
    L7_3(L8_3, L9_3)
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.wait_manual_cast_apply
    L9_3 = L6_3
    L10_3 = 4
    L11_3 = "tutorial.druid_skill_info"
    L7_3(L8_3, L9_3, L10_3, L11_3)
    L7_3 = A0_2.play_config
    L7_3 = L7_3.enable_manual_cast_popups
    if L7_3 then
      L7_3 = L7_2
      L8_3 = 60
      L7_3(L8_3)
    end
    L6_3 = L4_2[52]
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.prepare_manual_cast
    L9_3 = L6_3
    L7_3(L8_3, L9_3)
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.wait_manual_cast_apply
    L9_3 = L6_3
    L10_3 = 5
    L11_3 = "tutorial.aoe_info"
    L7_3(L8_3, L9_3, L10_3, L11_3)
    L7_3 = nil
    L6_2 = L7_3
    while true do
      L7_3 = A0_2.battle_model
      L7_3 = L7_3.tutorial_complete
      if L7_3 then
        break
      end
      L7_3 = coroutine
      L7_3 = L7_3.yield
      L7_3()
    end
    L7_3 = A0_2.scene
    L8_3 = L7_3
    L7_3 = L7_3.pause_battle
    L7_3(L8_3)
    L7_3 = A0_2.scene
    L7_3 = L7_3.battle
    L7_3.active = false
    L7_3 = A0_2.scene
    L7_3 = L7_3.battle
    L8_3 = L7_3
    L7_3 = L7_3.remove_effects
    L7_3(L8_3)
    L7_3 = A0_2.scene
    L8_3 = L7_3
    L7_3 = L7_3.drop_down_heroes
    L7_3(L8_3)
    L7_3 = A0_2.scene
    L8_3 = L7_3
    L7_3 = L7_3.show_npc_caption
    L9_3 = L2_2
    L9_3 = L4_2[L9_3]
    L10_3 = TRSTR
    L10_3 = L10_3["tutorial.we_win"]
    L11_3 = "right"
    L12_3 = not L5_3
    L13_3 = L1_3
    L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    L7_3 = application
    L7_3 = L7_3.stat
    L8_3 = L7_3
    L7_3 = L7_3.send_event
    L9_3 = "tutorial"
    L10_3 = {}
    L11_3 = "intro"
    L10_3.k1 = "6"
    L10_3[1] = L11_3
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = A0_2.scene
    L8_3 = L7_3
    L7_3 = L7_3.show_npc_caption
    L9_3 = L3_2
    L9_3 = L4_2[L9_3]
    L10_3 = TRSTR
    L10_3 = L10_3["tutorial.go_to_castle"]
    L11_3 = "left"
    L12_3 = not L5_3
    L13_3 = L1_3
    L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    L7_3 = application
    L7_3 = L7_3.stat
    L8_3 = L7_3
    L7_3 = L7_3.send_event
    L9_3 = "tutorial"
    L10_3 = {}
    L11_3 = "intro"
    L10_3.k1 = "7"
    L10_3[1] = L11_3
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = A0_2.scene
    L8_3 = L7_3
    L7_3 = L7_3.show_npc_caption
    L9_3 = L2_2
    L9_3 = L4_2[L9_3]
    L10_3 = TRSTR
    L10_3 = L10_3["tutorial.thank_you"]
    L11_3 = "right"
    L12_3 = not L5_3
    L13_3 = L1_3
    L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    L7_3 = application
    L7_3 = L7_3.stat
    L8_3 = L7_3
    L7_3 = L7_3.send_event
    L9_3 = "tutorial"
    L10_3 = {}
    L11_3 = "intro"
    L10_3.k1 = "8"
    L10_3[1] = L11_3
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = A0_2.play_config
    L7_3 = L7_3.enable_arrow_step
    if L7_3 then
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.show_next_wave_step
      L9_3 = L8_2
      L7_3(L8_3, L9_3)
    end
    L7_3 = A0_2.scene
    L8_3 = L7_3
    L7_3 = L7_3.resume_battle
    L7_3(L8_3)
    L7_3 = _G
    L7_3 = L7_3.scroll_bg_speed
    L7_3 = L7_3 / 3
    L8_3 = A0_2.screen_step
    L8_3 = L8_3 / L7_3
    L9_3 = false
    L10_3 = false
    L11_3 = L2_2
    L11_3 = L4_2[L11_3]
    L13_3 = L11_3
    L12_3 = L11_3.do_walk
    L14_3 = {}
    L15_3 = L11_3.position
    L15_3 = L15_3[1]
    L15_3 = L15_3 + 1000
    L16_3 = L11_3.position
    L16_3 = L16_3[2]
    L14_3[1] = L15_3
    L14_3[2] = L16_3
    L12_3(L13_3, L14_3)
    L12_3 = nil
    L13_3 = 450
    L14_3 = L11_3.battle
    L14_3 = L14_3.stage_rect
    L14_3 = L14_3.maxX
    L14_3 = L13_3 + L14_3
    L15_3 = L11_3.position
    L15_3 = L15_3[1]
    L14_3 = L14_3 - L15_3
    L15_3 = L11_3.walk_velocity
    L15_3 = L15_3[1]
    L16_3 = L14_3 / L15_3
    
    function L17_3(A0_4)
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
    
    calculate_speed_coeff = L17_3
    L17_3 = calculate_speed_coeff
    L18_3 = application
    L18_3 = L18_3.size
    L18_3 = L18_3.width
    L19_3 = application
    L19_3 = L19_3.size
    L19_3 = L19_3.height
    L18_3 = L18_3 / L19_3
    L17_3 = L17_3(L18_3)
    L18_3 = log
    L18_3 = L18_3.debug
    L19_3 = "tutor_walk init unit position "
    L20_3 = L11_3.position
    L20_3 = L20_3[1]
    L21_3 = L11_3.position
    L21_3 = L21_3[2]
    L18_3(L19_3, L20_3, L21_3)
    L18_3 = log
    L18_3 = L18_3.debug
    L19_3 = "tutor_walk init unit"
    L20_3 = "speed"
    L21_3 = L15_3
    L22_3 = "distance"
    L23_3 = L14_3
    L24_3 = "time"
    L25_3 = L16_3
    L26_3 = "corr"
    L27_3 = L17_3
    L18_3(L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3)
    L18_3 = log
    L18_3 = L18_3.debug
    L19_3 = "tutor_walk init back"
    L20_3 = "speed"
    L21_3 = L7_3
    L22_3 = "distance"
    L23_3 = A0_2.screen_step
    L24_3 = "time"
    L25_3 = L8_3
    L18_3(L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3)
    
    function L18_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4
      L1_4 = true
      L2_4 = A0_4.walk_velocity
      L3_4 = A0_4.velocity
      L4_4 = L2_4[1]
      L5_4 = L17_3
      L4_4 = L4_4 * L5_4
      L3_4[1] = L4_4
      L3_4 = A0_4.velocity
      L4_4 = L2_4[2]
      L5_4 = L17_3
      L4_4 = L4_4 * L5_4
      L3_4[2] = L4_4
      L3_4 = A0_4.position
      L4_4 = L10_3
      if L4_4 then
        L4_4 = A0_4.velocity
        L4_4 = L4_4[1]
        if 0 < L4_4 then
          L4_4 = L12_3
          if not L4_4 then
            L4_4 = L3_4[1]
            L12_3 = L4_4
          end
          L4_4 = L3_4[1]
          L5_4 = L12_3
          L4_4 = L4_4 - L5_4
          L5_4 = L13_3
          if L4_4 > L5_4 then
            L4_4 = true
            L9_3 = L4_4
          end
        end
      end
      L4_4 = L2_4
      L5_4 = L1_4
      return L4_4, L5_4
    end
    
    L11_3.update_velocity = L18_3
    L11_3 = A0_2.battle
    L11_3 = L11_3.background_container
    L12_3 = L11_3
    L11_3 = L11_3.GetTransformModificator
    L11_3 = L11_3(L12_3)
    L11_3 = L11_3.TranslateX
    L12_3 = 0
    L13_3 = A0_2.battle
    L13_3 = L13_3.ui_scale
    L14_3 = A0_2.battle
    L14_3 = L14_3.scene
    L15_3 = L14_3
    L14_3 = L14_3.GetTransformModificator
    L14_3 = L14_3(L15_3)
    L14_3 = L14_3.Scale
    L14_3 = 1 / L14_3
    L15_3 = L11_3
    while true do
      L16_3 = A0_2
      L17_3 = L16_3
      L16_3 = L16_3.check_camera_can_move
      L18_3 = L15_3
      L16_3 = L16_3(L17_3, L18_3)
      if not L16_3 then
        break
      end
      L16_3 = coroutine
      L16_3 = L16_3.yield
      L16_3 = L16_3()
      L17_3 = -L7_3
      L17_3 = L17_3 * L12_3
      L18_3 = A0_2.battle
      L18_3 = L18_3.size
      L18_3 = L18_3.width
      L18_3 = -L18_3
      L18_3 = L18_3 * L12_3
      L18_3 = L18_3 / L8_3
      L19_3 = L8_2
      L20_3 = L16_3
      L21_3 = L17_3 * L13_3
      L22_3 = L18_3 * L14_3
      L21_3 = L21_3 - L22_3
      L19_3(L20_3, L21_3)
      L19_3 = A0_2.battle
      L20_3 = L19_3
      L19_3 = L19_3.set_camera_offset
      L21_3 = L18_3
      L22_3 = 0
      L19_3(L20_3, L21_3, L22_3)
      L19_3 = A0_2.battle
      L19_3 = L19_3.background_container
      L20_3 = L19_3
      L19_3 = L19_3.GetTransformModificator
      L19_3 = L19_3(L20_3)
      L20_3 = L11_3 + L17_3
      L19_3.TranslateX = L20_3
      L12_3 = L12_3 + L16_3
      L20_3 = -L7_3
      L20_3 = L20_3 * L12_3
      L15_3 = L11_3 + L20_3
    end
    L10_3 = true
    while not L9_3 do
      L16_3 = coroutine
      L16_3 = L16_3.yield
      L16_3 = L16_3()
      L17_3 = L8_2
      L18_3 = L16_3
      L17_3(L18_3)
    end
    L16_3 = A0_2
    L17_3 = L16_3
    L16_3 = L16_3.process_finish_battle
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

L11_1.start = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.scene
  L2_2 = L1_2
  L1_2 = L1_2.pop
  L1_2(L2_2)
  L1_2 = L2_1.current_scene
  L1_2 = L1_2.map
  L2_2 = L1_2
  L1_2 = L1_2.scroll_and_lock
  L3_2 = "arsenal"
  L1_2(L2_2, L3_2)
  L1_2 = L2_1.current_scene
  L1_2 = L1_2.map
  L2_2 = L1_2
  L1_2 = L1_2.scroll_and_lock
  L3_2 = nil
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.complete
  L1_2(L2_2)
end

L11_1.process_finish_battle = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = -A1_2
  L3_2 = A0_2.background_width
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2 < L3_2
  return L2_2
end

L11_1.check_camera_can_move = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = assert
  L2_2 = A0_2.play_config
  L2_2 = L2_2.background_part
  L2_2 = 1 <= L2_2
  L1_2(L2_2)
  L1_2 = 120
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = 2394
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.battle
  L3_2 = L3_2.background_container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.battle
  L4_2 = L4_2.background
  L4_2 = L4_2.Width
  L5_2 = L3_2.ScaleX
  L4_2 = L4_2 * L5_2
  A0_2.background_width = L4_2
  L4_2 = A0_2.background_width
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L4_2 = L4_2 - L5_2
  L5_2 = A0_2.play_config
  L5_2 = L5_2.background_part
  L4_2 = L4_2 / L5_2
  A0_2.screen_step = L4_2
  L4_2 = L0_1.iif
  L5_2 = A0_2.play_config
  L5_2 = L5_2.background_part
  L5_2 = L5_2 == 1
  L6_2 = L1_2
  L7_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.screen_step
  L4_2 = L4_2 - L5_2
  L3_2.TranslateX = L4_2
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.load_additional_background
  L7_2 = "tutorial_tower"
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L5_2.Order = 100000
end

L11_1.setup_background_offset = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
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

L11_1.wait_manual_cast_apply = L13_1

function L13_1(A0_2, A1_2, A2_2)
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

L11_1.prepare_manual_cast = L13_1

function L13_1(A0_2, A1_2)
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
    L4_2 = A0_2.next_wave_btn_pos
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
  L7_2 = A0_2.next_wave_btn_pos
  L7_2 = L7_2.x
  L7_2 = L7_2 - 60
  L6_2.left = L7_2
  L7_2 = A0_2.next_wave_btn_pos
  L7_2 = L7_2.y
  L7_2 = L7_2 - 60
  L6_2.top = L7_2
  L7_2 = A0_2.next_wave_btn_pos
  L7_2 = L7_2.x
  L7_2 = L7_2 + 60
  L6_2.right = L7_2
  L7_2 = A0_2.next_wave_btn_pos
  L7_2 = L7_2.y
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

L11_1.show_next_wave_step = L13_1
return L11_1
