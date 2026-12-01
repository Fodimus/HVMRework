local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_manager"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.mr_stat"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = require
  L3_2 = "model.defs"
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "model.hero"
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L4_2.id = A0_2
  L4_2.level = 2
  L4_2.stars = 1
  L4_2.rank = 1
  L4_2.exp = 1
  L4_2.equip1_id = 0
  L4_2.equip2_id = 0
  L4_2.equip3_id = 0
  L4_2.equip4_id = 0
  L4_2.equip5_id = 0
  L4_2.equip6_id = 0
  L5_2 = L2_2.skins
  L5_2 = L5_2.by_hero_id
  L5_2 = L5_2[A0_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.is_default
    if L11_2 then
      L11_2 = L10_2.id
      L4_2.active_skin = L11_2
      break
    end
  end
  if A1_2 then
    L6_2 = pairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A1_2[L9_2]
      if L11_2 then
        L4_2[L9_2] = L11_2
      end
    end
  end
  L6_2 = L1_1.unit_type
  L6_2 = L6_2.hero
  L4_2.type = L6_2
  L6_2 = ipairs
  L7_2 = L2_2.skill_slots
  L7_2 = L7_2.by_id
  L7_2 = L7_2[A0_2]
  L7_2 = L7_2.groups
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.skill
    if L11_2 then
      L12_2 = L11_2.manual
      if L12_2 then
        L12_2 = "skill"
        L13_2 = L9_2
        L14_2 = "_level"
        L12_2 = L12_2 .. L13_2 .. L14_2
        L4_2[L12_2] = 1
      end
    end
  end
  L6_2 = setmetatable
  L7_2 = L4_2
  L8_2 = {}
  L8_2.__index = L3_2
  return L6_2(L7_2, L8_2)
end

L5_1.create_fake_hero_model = L6_1

function L6_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = L2_1.initial_world_heroes
  L0_2 = L0_2.by_no
  L0_2 = L0_2[1]
  L0_2 = L0_2.id
  L1_2 = L2_1.initial_world_heroes
  L1_2 = L1_2.by_no
  L1_2 = L1_2[2]
  L1_2 = L1_2.id
  L2_2 = L2_1.initial_world_heroes
  L2_2 = L2_2.by_no
  L2_2 = L2_2[3]
  L2_2 = L2_2.id
  L3_2 = {}
  L4_2 = L5_1.create_fake_hero_model
  L5_2 = L0_2
  L4_2 = L4_2(L5_2)
  L3_2[L0_2] = L4_2
  L4_2 = L5_1.create_fake_hero_model
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L3_2[L1_2] = L4_2
  L4_2 = L5_1.create_fake_hero_model
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L3_2[L2_2] = L4_2
  return L3_2
end

L5_1.get_fake_heroes = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  A0_2._ctx = A1_2
  L2_2 = {}
  A0_2.check_marker = L2_2
  A0_2._locked = 0
  L2_2 = Sandbox
  L2_2 = L2_2.ThreadsMgr
  L2_2 = L2_2()
  A0_2.thread = L2_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L2_1.chapters
  L1_2 = L1_2.by_id_sorted
  L2_2 = {}
  L3_2 = #L1_2
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    if 1 < L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = {}
      L13_2 = L4_2
      L14_2 = L8_2
      L15_2 = "show_chapter_announcement"
      L16_2 = {}
      L17_2 = L9_2.id
      L16_2.chapter_id = L17_2
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L12_2[3] = L15_2
      L12_2[4] = L16_2
      L10_2(L11_2, L12_2)
      L4_2 = L8_2
    end
  end
  L5_2 = {}
  L5_2.priority = 100
  L5_2.complete = L3_2
  L5_2.stages = L2_2
  A0_2.chapter = L5_2
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = 101
  L2_2 = {}
  L3_2 = {}
  L3_2.market = L2_2
  L3_2.island_items = L2_2
  L3_2.enhance = L2_2
  L3_2.island_resources = L2_2
  L3_2.island_guardian = L2_2
  L3_2.spaceport = L2_2
  L3_2.guild = L2_2
  L3_2.tower = L2_2
  L3_2.relic = L2_2
  L3_2.islands = L2_2
  L3_2.tournament = L2_2
  L3_2.dungeon = L2_2
  L3_2.assignments = L2_2
  L3_2.bastion = L2_2
  L3_2.titans = L2_2
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L9_2.priority = L1_2
    L9_2.complete = 100
    L10_2 = {}
    L11_2 = {}
    L12_2 = 0
    L13_2 = 100
    L14_2 = "show_mechanic_announcement"
    L15_2 = L8_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L10_2[1] = L11_2
    L9_2.stages = L10_2
    A0_2[L7_2] = L9_2
    L1_2 = L1_2 + 1
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "tutorial:init_lines"
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = L2_1.settings
  L2_2 = L2_2.isometric_tutorial
  L2_2 = L2_2 ~= 0
  L3_2 = L2_1.settings
  L3_2 = L3_2.isometric_tutorial_platforms
  if not L3_2 then
    L3_2 = {}
  end
  if L2_2 and L3_2 then
    L4_2 = L3_2[1]
    if L4_2 ~= "all" then
      L4_2 = require
      L5_2 = "client.context"
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2.instance
      L6_2 = L5_2
      L5_2 = L5_2.get_platform
      L5_2 = L5_2(L6_2)
      L6_2 = L0_1.is_element_in_table
      L7_2 = L3_2
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 then
        L2_2 = false
      end
    end
  end
  if not L2_2 then
    L4_2 = require
    L5_2 = "client.context"
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.stats
    L5_2 = L5_2.isometric_tutorial
    if L5_2 ~= 0 then
      L2_2 = true
    end
  end
  if L2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.init_isometric_intro
    L4_2 = L4_2(L5_2)
    L1_2 = L4_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.init_classic_intro
    L4_2 = L4_2(L5_2)
    L1_2 = L4_2
  end
  L4_2 = L6_1
  L5_2 = L1_2
  L4_2(L5_2)
  L4_2 = L7_1
  L5_2 = L1_2
  L4_2(L5_2)
  L4_2 = {}
  A0_2._lines_by_name = L4_2
  L4_2 = {}
  A0_2._lines = L4_2
  L4_2 = pairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L10_2 = {}
    L11_2 = ipairs
    L12_2 = L8_2.stages
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = assert
      L17_2 = L15_2[3]
      L16_2 = L16_2(L17_2)
      L17_2 = require
      L18_2 = "tutorial."
      L19_2 = L15_2[3]
      L18_2 = L18_2 .. L19_2
      L17_2 = L17_2(L18_2)
      L18_2 = L15_2[4]
      L17_2 = L17_2(L18_2)
      L17_2._class_name = L16_2
      L19_2 = L17_2
      L18_2 = L17_2.init
      L20_2 = L7_2
      L21_2 = L15_2[1]
      L22_2 = L15_2[2]
      L23_2 = A0_2.thread
      L18_2(L19_2, L20_2, L21_2, L22_2, L23_2)
      L18_2 = L15_2.scene
      if L18_2 then
        L18_2 = L15_2.scene
        L17_2._scene = L18_2
      end
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L9_2
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
      L18_2 = L15_2[1]
      L10_2[L18_2] = L17_2
    end
    L8_2.by_start = L10_2
    L8_2.stages = L9_2
    L8_2.name = L7_2
    L11_2 = next
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = L9_2[1]
      L8_2.first = L11_2
      L11_2 = 2
      L12_2 = #L9_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        L15_2 = L14_2 - 1
        L15_2 = L9_2[L15_2]
        L16_2 = L9_2[L14_2]
        L15_2._next = L16_2
      end
    end
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2._lines
    L13_2 = L8_2
    L11_2(L12_2, L13_2)
    L11_2 = A0_2._lines_by_name
    L12_2 = L8_2.name
    L11_2[L12_2] = L8_2
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2._lines
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
end

L5_1.init_lines = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "tutorial:init isometric intro"
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = {}
  L2_2.priority = 1
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 1
  L7_2 = "isometric.intro"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L5_2 = {}
  L6_2 = 1
  L7_2 = 5
  L8_2 = "isometric.island_1"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L6_2 = {}
  L7_2 = 5
  L8_2 = 10
  L9_2 = "isometric.island_2"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L7_2 = {}
  L8_2 = 10
  L9_2 = 15
  L10_2 = "isometric.island_3"
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L8_2 = {}
  L9_2 = 15
  L10_2 = 20
  L11_2 = "isometric.island_4"
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L9_2 = {}
  L10_2 = 20
  L11_2 = 25
  L12_2 = "isometric.island_5"
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L10_2 = {}
  L11_2 = 25
  L12_2 = 30
  L13_2 = "isometric.island_6"
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L11_2 = {}
  L12_2 = 30
  L13_2 = 100
  L14_2 = "isometric.island_7"
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L3_2[8] = L11_2
  L2_2.stages = L3_2
  L2_2.lock_other = true
  L1_2.intro = L2_2
  L2_2 = {}
  L2_2.priority = 2
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 100
  L7_2 = "isometric.choose_side"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2[1] = L4_2
  L2_2.stages = L3_2
  L1_2.choose_side = L2_2
  L2_2 = {}
  L2_2.priority = 3
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 100
  L7_2 = "summon_hero"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2[1] = L4_2
  L2_2.stages = L3_2
  L1_2.summon_hero = L2_2
  L2_2 = {}
  L2_2.priority = 4
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 100
  L7_2 = "quest_accept"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2[1] = L4_2
  L2_2.stages = L3_2
  L1_2.quests = L2_2
  L2_2 = {}
  L2_2.priority = 7
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 100
  L7_2 = "pvp"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2[1] = L4_2
  L2_2.stages = L3_2
  L1_2.pvp = L2_2
  L2_2 = {}
  L2_2.priority = 8
  L3_2 = {}
  L2_2.stages = L3_2
  L1_2.minigame_tower = L2_2
  L2_2 = {}
  L2_2.priority = 8
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 100
  L7_2 = "enable_minigame_tower"
  L8_2 = {}
  L8_2.tower_field_id = 1000
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L3_2[1] = L4_2
  L2_2.stages = L3_2
  L1_2.enable_minigame_tower = L2_2
  L2_2 = {}
  L2_2.priority = 7
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 100
  L7_2 = "start_assignments"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2[1] = L4_2
  L2_2.stages = L3_2
  L1_2.unlock_assignments = L2_2
  L2_2 = {}
  L2_2.priority = 3
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 100
  L7_2 = "campaign_bp"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2[1] = L4_2
  L2_2.stages = L3_2
  L1_2.campaign_battle_pass = L2_2
  L2_2 = {}
  L2_2.priority = 3
  L2_2.complete = 100
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 100
  L7_2 = "story_event"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2[1] = L4_2
  L2_2.stages = L3_2
  L1_2.story_event = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.add_minigame_tower_lines
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  return L1_2
end

L5_1.init_isometric_intro = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "tutorial:init classic intro"
  L1_2(L2_2)
  L1_2 = "show_intro_battle"
  L2_2 = L2_1.settings
  L2_2 = L2_2.tutorial3_intro
  if L2_2 then
    L1_2 = "show_intro3_battle"
  end
  L2_2 = {}
  L3_2 = {}
  L3_2.priority = 1
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 10
  L8_2 = L1_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L6_2 = {}
  L7_2 = 10
  L8_2 = 20
  L9_2 = "open_window"
  L10_2 = {}
  L10_2.scene = "MainScene"
  L10_2.window = "window.new_hero_modal"
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = {}
    L1_3 = {}
    L2_3 = L2_1.initial_world_heroes
    L2_3 = L2_3.by_no
    L2_3 = L2_3[1]
    L2_3 = L2_3.id
    L1_3.id = L2_3
    L1_3.rank = 1
    L1_3.level = 1
    L1_3.stars = 1
    L2_3 = true
    L0_3[1] = L1_3
    L0_3[2] = L2_3
    return L0_3
  end
  
  L10_2.params = L11_2
  L10_2.highlight = "share"
  L10_2.show_fader = false
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "intro"
    L3_3.k1 = "10"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L4_1
    L1_3 = L0_3
    L0_3 = L0_3.stat_hard_tutorial_done
    L0_3(L1_3)
  end
  
  L10_2.on_end = L11_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L7_2 = {}
  L8_2 = 20
  L9_2 = 30
  L10_2 = "open_chests"
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L8_2 = {}
  L9_2 = 30
  L10_2 = 40
  L11_2 = "open_campaign"
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L9_2 = {}
  L10_2 = 40
  L11_2 = 50
  L12_2 = "heroes_usage"
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L10_2 = {}
  L11_2 = 50
  L12_2 = 100
  L13_2 = "choose_side"
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L3_2.stages = L4_2
  L3_2.lock_other = true
  L2_2.intro = L3_2
  L3_2 = {}
  L3_2.priority = 2
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 100
  L8_2 = "summon_hero"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2[1] = L5_2
  L3_2.stages = L4_2
  L2_2.summon_hero = L3_2
  L3_2 = {}
  L3_2.priority = 3
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 100
  L8_2 = "quest_accept"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2[1] = L5_2
  L3_2.stages = L4_2
  L2_2.quests = L3_2
  L3_2 = {}
  L3_2.priority = 4
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 100
  L8_2 = "upgrade_hero"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2[1] = L5_2
  L3_2.stages = L4_2
  L2_2.evolve_hero = L3_2
  L3_2 = {}
  L3_2.priority = 6
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 100
  L8_2 = "pvp"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2[1] = L5_2
  L3_2.stages = L4_2
  L2_2.pvp = L3_2
  L3_2 = {}
  L3_2.priority = 7
  L4_2 = {}
  L3_2.stages = L4_2
  L2_2.minigame_tower = L3_2
  L3_2 = {}
  L3_2.priority = 7
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 100
  L8_2 = "enable_minigame_tower"
  L9_2 = {}
  L9_2.tower_field_id = 1000
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L4_2[1] = L5_2
  L3_2.stages = L4_2
  L2_2.enable_minigame_tower = L3_2
  L3_2 = {}
  L3_2.priority = 6
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 100
  L8_2 = "start_assignments"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2[1] = L5_2
  L3_2.stages = L4_2
  L2_2.unlock_assignments = L3_2
  L3_2 = {}
  L3_2.priority = 2
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 100
  L8_2 = "campaign_bp"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2[1] = L5_2
  L3_2.stages = L4_2
  L2_2.campaign_battle_pass = L3_2
  L3_2 = {}
  L3_2.priority = 2
  L3_2.complete = 100
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 100
  L8_2 = "story_event"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2[1] = L5_2
  L3_2.stages = L4_2
  L2_2.story_event = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.add_minigame_tower_lines
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.settings
  L3_2 = L3_2.tutorial_3stages
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.remove
    L4_2 = L2_2.intro
    L4_2 = L4_2.stages
    L3_2 = L3_2(L4_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L2_2.intro
    L5_2 = L5_2.stages
    L6_2 = {}
    L7_2 = 40
    L8_2 = 50
    L9_2 = "play_stage"
    L10_2 = {}
    L10_2.stage_id = 2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L4_2(L5_2, L6_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L2_2.intro
    L5_2 = L5_2.stages
    L6_2 = {}
    L7_2 = 50
    L8_2 = 60
    L9_2 = "play_stage"
    L10_2 = {}
    L10_2.stage_id = 3
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L4_2(L5_2, L6_2)
    L3_2[1] = 60
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L2_2.intro
    L5_2 = L5_2.stages
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L3_2 = L2_1.settings
  L3_2 = L3_2.campaign_task_available
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.remove
    L4_2 = L2_2.intro
    L4_2 = L4_2.stages
    L5_2 = 3
    L3_2(L4_2, L5_2)
    L3_2 = table
    L3_2 = L3_2.remove
    L4_2 = L2_2.intro
    L4_2 = L4_2.stages
    L5_2 = 2
    L3_2(L4_2, L5_2)
    L3_2 = table
    L3_2 = L3_2.remove
    L4_2 = L2_2.intro
    L4_2 = L4_2.stages
    L5_2 = 1
    L3_2(L4_2, L5_2)
    L3_2 = L2_2.intro
    L3_2 = L3_2.stages
    L3_2 = L3_2[1]
    L3_2[1] = 0
    L3_2[3] = "start_campaign"
  end
  return L2_2
end

L5_1.init_classic_intro = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.minigame_tower
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L2_1.minigame_towers_stages
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2.stages
    L11_2 = {}
    L12_2 = L3_2
    L13_2 = L7_2
    L14_2 = "start_minigame_tower"
    L15_2 = {}
    L16_2 = L8_2.tower_id
    L15_2.tower_id = L16_2
    L16_2 = L8_2.stage
    L16_2 = L16_2 - 1
    L15_2.stage = L16_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L9_2(L10_2, L11_2)
    L2_2.complete = L7_2
    L3_2 = L7_2
  end
  L4_2 = A1_2.enable_minigame_tower
  L4_2 = L4_2.stages
  L4_2 = L4_2[1]
  L4_2 = L4_2[4]
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.minigame_towers
  L6_2 = L5_2
  L5_2 = L5_2.get_tower_data
  L7_2 = L4_2.tower_field_id
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._ctx
  L6_2 = L6_2.available
  L7_2 = L6_2
  L6_2 = L6_2.get_user_campaign_stars
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.need_stars
  if L6_2 >= L7_2 then
    L7_2 = A1_2.enable_minigame_tower
    L7_2.complete = 0
  end
end

L5_1.add_minigame_tower_lines = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L3_2 = A1_2.name
  L2_2 = L2_2[L3_2]
  L3_2 = A1_2._active_stage
  if L3_2 then
    L3_2 = A1_2._active_stage
    return L3_2
  end
  L3_2 = A1_2.complete
  if L2_2 == L3_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A1_2.by_start
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L3_2 = A1_2.first
  end
  return L3_2
end

L5_1.get_first_stage = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_first_stage
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  while L2_2 do
    L4_2 = L2_2
    L3_2 = L2_2.is_active
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = true
      return L3_2
    end
    L3_2 = A1_2._active_stage
    if L3_2 then
      L3_2 = log
      L3_2 = L3_2.debug
      L4_2 = "[tutorial] deactivate stage "
      L5_2 = A1_2._active_stage
      L5_2 = L5_2._line
      L6_2 = A1_2._active_stage
      L6_2 = L6_2._stage
      L3_2(L4_2, L5_2, L6_2)
      A1_2._active_stage = nil
      L3_2 = A0_2._ctx
      L3_2 = L3_2.advisor
      L4_2 = L3_2
      L3_2 = L3_2.reinit
      L3_2(L4_2)
    end
    L4_2 = L2_2
    L3_2 = L2_2.check_start
    L5_2 = A0_2._ctx
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.start
      L3_2(L4_2)
      A1_2._active_stage = L2_2
      L3_2 = log
      L3_2 = L3_2.debug
      L4_2 = "[tutorial] activate stage "
      L5_2 = L2_2._line
      L6_2 = L2_2._stage
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = A0_2._ctx
      L3_2 = L3_2.advisor
      L4_2 = L3_2
      L3_2 = L3_2.reinit
      L3_2(L4_2)
      L3_2 = true
      return L3_2
    end
    L3_2 = L2_2._stage
    L4_2 = A0_2._ctx
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.tutorial
    L5_2 = A1_2.name
    L4_2 = L4_2[L5_2]
    if L3_2 > L4_2 then
      break
    end
    L2_2 = L2_2._next
  end
end

L5_1.check_line = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._lines_by_name
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.init_lines
    L2_2(L3_2)
  end
  L2_2 = A0_2._lines_by_name
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L4_2 = L2_2.name
  L3_2 = L3_2[L4_2]
  L4_2 = L2_2.complete
  L3_2 = L3_2 >= L4_2
  return L3_2
end

L5_1.is_line_complete = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._lines_by_name
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.lock_other
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.check_line
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L5_1.recheck_line = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  if not L1_2 then
    return
  end
  L1_2 = A0_2._lines
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.init_lines
    L1_2(L2_2)
  end
  L1_2 = A0_2._locked
  if 0 < L1_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "[tutorial] skip locked"
    L1_2(L2_2)
    return
  end
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.getTopModalWidget
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.getLayerName
    L2_2 = L2_2(L3_2)
    if L2_2 == "Info" then
      return
    end
  end
  L2_2 = ipairs
  L3_2 = A0_2._lines
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_first_stage
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.is_active
      L8_2 = L8_2(L9_2)
      if L8_2 then
        return
      end
    end
  end
  L2_2 = ipairs
  L3_2 = A0_2._lines
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.check_line
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
end

L5_1.check = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2._lines
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2._active_stage
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L5_1.is_active = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.check_marker = L1_2
end

L5_1.on_ctx_changed = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._locked
  L1_2 = L1_2 + 1
  A0_2._locked = L1_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "tutorial:lock"
  L3_2 = A0_2._locked
  L1_2(L2_2, L3_2)
end

L5_1.lock = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._locked
  if 0 < L1_2 then
    L1_2 = A0_2._locked
    L1_2 = L1_2 - 1
    A0_2._locked = L1_2
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "tutorial:unlock"
    L3_2 = A0_2._locked
    L1_2(L2_2, L3_2)
  else
    A0_2._locked = 0
    L1_2 = log
    L1_2 = L1_2.error
    L2_2 = "tutorial:unlock unpaired"
    L1_2(L2_2)
  end
end

L5_1.unlock = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2._lines
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2._active_stage
    if L6_2 then
      L6_2 = L5_2._active_stage
      return L6_2
    end
  end
end

L5_1.get_active_stage = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_stage
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.back_allow
    if not L2_2 then
      goto lbl_10
    end
  end
  L2_2 = true
  do return L2_2 end
  ::lbl_10::
  L2_2 = false
  return L2_2
end

L5_1.is_back_allowed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.settings
  L2_2 = L2_2.isometric_tutorial
  if L2_2 ~= 0 then
    L2_2 = nil
    return L2_2
  end
  if A1_2 ~= "gold" then
    L2_2 = nil
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_active_stage
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_line
  L3_2 = L3_2(L4_2)
  L3_2 = not L3_2
  if L3_2 == "intro" then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  if L3_2 < 40 then
    L3_2 = L1_1.tutorial_gold_drop
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L5_1.get_resource = L8_1
return L5_1
