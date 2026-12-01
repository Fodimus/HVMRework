local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.campaign_boss_building"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "map.campaign_chest_building"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "map.map_base"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L5_1
L6_1 = L6_1(L7_1)
L6_1.name = "campaign_map"
L6_1.images_prefix = "images/scenes/campaign/map/"
L6_1.background_name = "background"
L7_1 = require
L8_1 = "window.campaign.chapter_locked_popup"
L7_1 = L7_1(L8_1)
L6_1.clouds_intensivity = 0.3

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._selected = nil
  L2_2 = A0_2
  L1_2 = A0_2.apply_new_back
  L1_2(L2_2)
end

L6_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.settings
  L1_2 = L1_2.campaign_task_available
  if L1_2 then
    L1_2 = A0_2.background_name
    L2_2 = "_new"
    L1_2 = L1_2 .. L2_2
    A0_2.background_name = L1_2
  end
end

L6_1.apply_new_back = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L1_1.campaign_map
  L3_2 = L3_2.by_id
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.minigame_towers
  L4_2 = L3_2
  L3_2 = L3_2.active_buildings
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L6_1.do_load_buildings = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = require
  L2_2 = "map.fog_of_war"
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2.clouds_intensivity
  L2_2.clouds_intensivity = L3_2
  L1_2 = L1_2(L2_2)
  A0_2._fow = L1_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_pos
  L3_2 = {}
  L3_2.x = 0
  L3_2.y = 0
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.do_load_buildings
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2._fade_cont
    if L6_2 then
      L7_2 = A0_2._fow
      L7_2 = L7_2._mask_scene
      L8_2 = L7_2
      L7_2 = L7_2.AddObject
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L1_2 = A0_2._fow
  L2_2 = L1_2
  L1_2 = L1_2.resize
  L3_2 = {}
  L4_2 = A0_2._background
  L4_2 = L4_2.Width
  L5_2 = A0_2._background
  L5_2 = L5_2.Height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._fow
  L3_2 = L3_2._screen
  L1_2(L2_2, L3_2)
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  A0_2._top_container = L1_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2._top_container
    L7_2 = L6_2
    L6_2 = L6_2.AddObject
    L8_2 = L5_2._top_container
    L6_2(L7_2, L8_2)
  end
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._top_container
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._top_container
  L1_2.Order = 100500
  L2_2 = A0_2
  L1_2 = A0_2.add_boss
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_chest
  L1_2(L2_2)
end

L6_1.present = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.set_pos
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._fow
  L3_2 = L2_2
  L2_2 = L2_2.update_pos
  L5_2 = A0_2
  L4_2 = A0_2.get_view_offset
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end

L6_1.set_pos = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._fow
  if L3_2 then
    L3_2 = L0_1.new
    L4_2 = {}
    L5_2 = A0_2._fow
    L6_2 = L5_2
    L5_2 = L5_2.create_mask_sprite
    L5_2 = L5_2(L6_2)
    L4_2.Image = A1_2
    L4_2.Pos = A2_2
    L4_2[1] = L5_2
    return L3_2(L4_2)
  end
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.create_mask_sprite
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L6_1.create_mask_sprite = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._buildings
  L2_2[-1] = L1_2
  L3_2 = L1_2
  L2_2 = L1_2.load_visual
  L2_2(L3_2)
  L2_2 = A0_2._buildings_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = L1_2._container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._top_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = L1_2._top_container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.sort_buildings
  L2_2(L3_2)
end

L6_1.add_boss = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._buildings
  L1_2[-1] = nil
  L2_2 = A0_2
  L1_2 = A0_2.sort_buildings
  L1_2(L2_2)
end

L6_1.destroy_boss = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._buildings
  L1_2 = L1_2[-1]
  if L1_2 then
    L1_2 = A0_2._buildings
    L1_2 = L1_2[-1]
    L2_2 = L1_2
    L1_2 = L1_2.update_visual
    L1_2(L2_2)
  end
end

L6_1.update_boss = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._buildings
  L1_2 = L1_2[-1]
  if L1_2 then
    L1_2 = A0_2._buildings
    L1_2 = L1_2[-1]
    L2_2 = L1_2
    L1_2 = L1_2.get_chest
    return L1_2(L2_2)
  end
end

L6_1.get_boss_chest = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._fow
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
end

L6_1.discard = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._fow
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.get_view_offset
  L5_2, L6_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2._buildings
  L2_2 = L2_2[-1]
  if L2_2 then
    L2_2 = A0_2._buildings
    L2_2 = L2_2[-1]
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if L7_2 == "boss_start" then
      L8_2 = A0_2
      L7_2 = A0_2.update_boss
      L7_2(L8_2)
    end
  end
end

L6_1.process_events = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2.type
  if L3_2 == "lvl" then
    L3_2 = L7_1
    L4_2 = {}
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["stageselect.chapter.num_format"]
    L6_2.num = A1_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.chapter = L5_2
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["map.select_chapter.cause_lvl_format"]
    L8_2 = A2_2.val
    L6_2.lvl = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.cause = L5_2
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.show
    L3_2(L4_2)
  else
    L3_2 = A2_2.type
    if L3_2 == "prev" then
      L3_2 = L7_1
      L4_2 = {}
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["stageselect.chapter.num_format"]
      L6_2.num = A1_2
      L6_2[1] = L7_2
      L5_2 = L5_2(L6_2)
      L4_2.chapter = L5_2
      L5_2 = TRSTR
      L5_2 = L5_2["map.select_chapter.cause_prev"]
      L4_2.cause = L5_2
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2
      L3_2 = L3_2.show
      L3_2(L4_2)
    end
  end
end

L6_1.show_locked_chapter = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = require
  L3_2 = "ui.message_box"
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "ui.string"
  L3_2 = L3_2(L4_2)
  L4_2 = TRSTR
  L4_2 = L4_2["minigame_tower.select_first_locked_tower"]
  L5_2 = A1_2.chapter_id
  if L5_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["minigame_tower.select_locked_by_chapter_tower"]
    L8_2 = A1_2.chapter_id
    L6_2.chapter = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  else
    L5_2 = A1_2.stars
    if L5_2 then
      L5_2 = A1_2.stars
      if 0 < L5_2 then
        L5_2 = L3_2.get_plural_with_number
        L6_2 = TRSTR
        L6_2 = L6_2["minigame_tower.select_locked_tower"]
        L7_2 = {}
        L8_2 = A1_2.stars
        L7_2.stars = L8_2
        L5_2 = L5_2(L6_2, L7_2)
        L4_2 = L5_2
      end
    end
  end
  L5_2 = L2_2.show
  L6_2 = {}
  L6_2.text = L4_2
  L5_2(L6_2)
end

L6_1.show_locked_minigame_tower = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.start_boss
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.start_boss = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.open_boss_chest
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.open_boss_chest = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.show_chapter_stages
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_selected
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.show_stage_select_popup = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_selected
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2._selected = L2_2
    L4_2 = L2_2
    L3_2 = L2_2.set_selected
    L5_2 = true
    L3_2(L4_2, L5_2)
  end
end

L6_1.set_selected = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._selected
  if L1_2 then
    L1_2 = A0_2._selected
    L2_2 = L1_2
    L1_2 = L1_2.set_selected
    L3_2 = false
    L1_2(L2_2, L3_2)
    A0_2._selected = nil
  end
end

L6_1.reset_selected = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  A0_2.disable_manual_scroll = true
  L5_2 = A0_2
  L4_2 = A0_2.find_building
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._container
  L5_2 = L5_2.ViewPos
  L7_2 = L4_2
  L6_2 = L4_2.get_center
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2._buildings_container
  L8_2 = L7_2
  L7_2 = L7_2.LocalToGlobal
  L9_2 = {}
  L10_2 = L6_2.x
  L11_2 = L6_2.y
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2 - A2_2
  L9_2 = L5_2 + L8_2
  L10_2 = A0_2._container
  L10_2.ViewPos = L9_2
  L10_2 = L0_1.pause
  L11_2 = 0.5
  L10_2(L11_2)
  L10_2 = true
  L12_2 = A0_2
  L11_2 = A0_2.set_selected
  L13_2 = A1_2
  L11_2(L12_2, L13_2)
  if not A3_2 then
    A0_2.disable_manual_scroll = false
  end
end

L6_1.set_selection_animated = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.check_chapter_unlock
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = true
    L6_2 = A0_2
    L5_2 = A0_2.show_stage_select_popup
    L7_2 = A1_2
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2)
    return L4_2, L5_2, L6_2, L7_2, L8_2
  else
    L4_2 = false
    L6_2 = A0_2
    L5_2 = A0_2.show_locked_chapter
    L7_2 = A1_2
    L8_2 = L3_2
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
    return L4_2, L5_2, L6_2, L7_2, L8_2
  end
end

L6_1.on_chapter_selected = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = false
  L3_2 = {}
  L3_2.type = ""
  L3_2.val = nil
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.check_chapter_unlock
  L6_2 = A1_2
  L7_2 = 1
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L3_2.type = "lvl"
    L3_2.val = L5_2
    L6_2 = false
    L7_2 = L3_2
    return L6_2, L7_2
  end
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.check_chapter_available
  L8_2 = A1_2
  L9_2 = 1
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L3_2.type = "prev"
    L6_2 = false
    L7_2 = L3_2
    return L6_2, L7_2
  end
  L6_2 = true
  L7_2 = L3_2
  return L6_2, L7_2
end

L6_1.check_chapter_unlock = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.stages
  L3_2 = L2_2
  L2_2 = L2_2.get_chapter_stars
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L6_1.get_stars = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.disable_manual_scroll = true
  L5_2 = A0_2
  L4_2 = A0_2.find_building
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2._is_unlocked = false
  L6_2 = L4_2
  L5_2 = L4_2.update_visual_state
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.scroll_to_building
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2
  L5_2 = L4_2.animate_open
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.Start
  L6_2(L7_2)
  L6_2 = application
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  if A3_2 then
    L7_2 = A0_2
    L6_2 = A0_2.set_selected
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = A0_2._fow
  L7_2 = L6_2
  L6_2 = L6_2.highligt_zone
  L8_2 = L4_2._fade_mask
  L9_2 = 0.85
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_2
  L6_2 = L4_2.update_visual
  L6_2(L7_2)
  if not A3_2 then
    A0_2.disable_manual_scroll = false
  end
end

L6_1.show_chapter_animation = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.store_state
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._selected
  if L2_2 then
    L2_2 = {}
    L3_2 = A0_2._selected
    L3_2 = L3_2._def
    L3_2 = L3_2.id
    L2_2.id = L3_2
    L3_2 = A0_2._selected
    L3_2 = L3_2._episodes
    L2_2.episodes = L3_2
    A1_2.building = L2_2
  end
end

L6_1.store_state = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.restore_state
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.building
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.find_building
    L4_2 = A1_2.building
    L4_2 = L4_2.id
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.restore_state
    L5_2 = A1_2.building
    L5_2 = L5_2.episodes
    L3_2(L4_2, L5_2)
  end
end

L6_1.restore_state = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = nil
  L2_2 = ipairs
  L3_2 = A0_2._buildings_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._episodes
    if L7_2 then
      L7_2 = L6_2._episodes
      L8_2 = L6_2._episodes
      L8_2 = #L8_2
      L7_2 = L7_2[L8_2]
      if L7_2 then
        L8_2 = L7_2.is_complete
        if not L8_2 then
          L8_2 = L7_2.boss_icon
          if not L8_2 then
            L1_2 = L7_2
            break
          end
        end
      end
    end
  end
  if not L1_2 then
    return
  end
  L2_2 = L4_1
  L3_2 = A0_2
  L4_2 = L1_2._stage_def
  L5_2 = L1_2.pos
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2._buildings
  L3_2[-2] = L2_2
  L4_2 = L2_2
  L3_2 = L2_2.load_visual
  L3_2(L4_2)
  L3_2 = A0_2._buildings_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L2_2._container
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._top_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L2_2._top_container
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.sort_buildings
  L3_2(L4_2)
end

L6_1.add_chest = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._buildings
  L1_2[-2] = nil
  L2_2 = A0_2
  L1_2 = A0_2.sort_buildings
  L1_2(L2_2)
end

L6_1.destroy_chest = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._buildings
  L1_2 = L1_2[-2]
  if not L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.add_chest
    L2_2(L3_2)
    L2_2 = A0_2._buildings
    L1_2 = L2_2[-2]
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.show_appear
      L2_2(L3_2)
    end
  end
end

L6_1.chest_create_and_appear = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.minigame_towers
  L2_2 = L1_2
  L1_2 = L1_2.active_buildings
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.find_building
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.appear_animation
    L7_2(L8_2)
  end
end

L6_1.change_active_tower = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.disable_manual_scroll = true
  A0_2.disable_touch = true
  L4_2 = A0_2
  L3_2 = A0_2.scroll_to_building
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L0_1.pause
  L4_2 = 0.5
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.find_building
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.start_enable_animation
  L4_2(L5_2)
  A0_2.disable_touch = false
end

L6_1.start_enable_animation = L8_1
return L6_1
