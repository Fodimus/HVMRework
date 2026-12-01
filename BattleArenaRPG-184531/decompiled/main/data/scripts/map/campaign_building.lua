local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "map.campaign_episode"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = require
L7_1 = "map.islands_building"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L2_2 = L1_1.chapters
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    L2_2 = error
    L3_2 = "unexpected chapter id "
    L4_2 = tostring
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
    L2_2(L3_2)
  end
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2.model
    L6_2 = L6_2.stages
    L7_2 = L6_2
    L6_2 = L6_2.get_stars_progress
    L8_2 = A0_2
    L9_2 = L5_2
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 == L7_2 then
      L8_2 = L1_2.model
      L8_2 = L8_2.stages
      L9_2 = L8_2
      L8_2 = L8_2.get_chest_collected
      L10_2 = A0_2
      L11_2 = L5_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if not L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L5_1.check_chest = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._episodes_container = L3_2
  L3_2 = A0_2._labels_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._episodes_container
  L3_2(L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._def
  L2_2 = L2_2.id
  L3_2 = ". "
  L4_2 = TRSTR
  L5_2 = "chapter."
  L6_2 = A0_2._def
  L6_2 = L6_2.id
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L2_2 = L2_2 .. L3_2 .. L4_2
  return L2_2
end

L5_1.get_name = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._stars_cont = L1_2
  L1_2 = A0_2._stars_cont
  L2_2 = {}
  L3_2 = A0_2._def
  L3_2 = L3_2.origin
  L3_2 = L3_2.x
  L4_2 = A0_2._def
  L4_2 = L4_2.origin
  L4_2 = L4_2.y
  L4_2 = L4_2 + 30
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Translate = L2_2
  L1_2 = A0_2._stars_cont
  L1_2.Scale = 2.5
  L1_2 = {}
  A0_2._stars = L1_2
  L1_2 = -15
  L2_2 = 0
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.new
    L8_2 = {}
    L9_2 = Sandbox
    L9_2 = L9_2.Sprite
    L9_2 = L9_2()
    L10_2 = images
    L10_2 = L10_2.icons
    L10_2 = L10_2.star
    L8_2.Image = L10_2
    L10_2 = {}
    L11_2 = L1_2
    L12_2 = L2_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L8_2.Pos = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2._stars
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = A0_2._stars_cont
    L9_2 = L8_2
    L8_2 = L8_2.AddObject
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L1_2 = L1_2 + 15
  end
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.load_visual
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = A0_2._labels_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._stars_cont
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.load_episodes
  L3_2(L4_2)
end

L5_1.load_visual = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._episodes
  if L1_2 then
    return
  end
  L1_2 = A0_2._def
  L1_2 = L1_2.episodes
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.create_episodes
    L1_2(L2_2)
  end
end

L5_1.load_episodes = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.change_state = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._is_unlocked
  return L1_2
end

L5_1.is_unlocked = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.lock_container
  if not L1_2 then
    return
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.check_chapter_unlock
  L3_2 = A0_2._def
  L3_2 = L3_2.id
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  A0_2.cause = L2_2
  A0_2._is_unlocked = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_visual_state
  L1_2(L2_2)
  L1_2 = A0_2._is_unlocked
  if L1_2 then
    L1_2 = A0_2._stars_cont
    L1_2.Visible = true
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.get_stars
    L3_2 = A0_2._def
    L3_2 = L3_2.id
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = ipairs
    L3_2 = A0_2._stars
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      if L5_2 <= L1_2 then
        L7_2 = images
        L7_2 = L7_2.icons
        L7_2 = L7_2.star
        if L7_2 then
          goto lbl_38
        end
      end
      L7_2 = images
      L7_2 = L7_2.icons
      L7_2 = L7_2.disabled_star
      ::lbl_38::
      L6_2.Image = L7_2
    end
    L2_2 = A0_2.check_chest
    L3_2 = A0_2._def
    L3_2 = L3_2.id
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.change_state
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    L1_2 = A0_2._stars_cont
    L1_2.Visible = false
  end
end

L5_1.update_visual = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.settings
  L2_2 = L2_2.campaign_task_available
  if L2_2 then
    L2_2 = A1_2
    L3_2 = "_new"
    A1_2 = L2_2 .. L3_2
  end
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetImage
  L4_2 = A0_2.map
  L4_2 = L4_2.images_prefix
  L5_2 = A1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.Texture
    if L3_2 then
      L3_2 = L2_2.Texture
      L3_2.Filtered = true
    end
  end
  return L2_2
end

L5_1.load_image = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = L2_1.instance
  L3_2 = L1_1.settings
  L3_2 = L3_2.campaign_task_available
  if L3_2 then
    L3_2 = L2_2.tutorial
    L4_2 = L3_2
    L3_2 = L3_2.is_line_complete
    L5_2 = "intro"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_13
    end
  end
  do return end
  ::lbl_13::
  L3_2 = L2_2.model
  L3_2 = L3_2.stages
  L4_2 = L3_2
  L3_2 = L3_2.get_current_chapter
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._def
  L4_2 = L4_2.id
  if L3_2 ~= L4_2 then
    return
  end
  L4_2 = L2_2.available
  L5_2 = L4_2
  L4_2 = L4_2.get_campaign_task
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.campaign_tasks
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  if not L5_2 then
    return
  end
  L6_2 = json
  L6_2 = L6_2.load
  L7_2 = A0_2._def
  L7_2 = L7_2.episodes
  L8_2 = application
  L8_2 = L8_2.resources
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_2.stage_def
  L7_2 = L7_2.level
  L8_2 = "level_"
  L9_2 = L7_2
  L8_2 = L8_2 .. L9_2
  L8_2 = L6_2[L8_2]
  L9_2 = {}
  A0_2._episodes = L9_2
  L9_2 = L1_1.chapters
  L9_2 = L9_2.by_id
  L10_2 = A0_2._def
  L10_2 = L10_2.id
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.levels
  L9_2 = L9_2.by_level
  L9_2 = L9_2[L7_2]
  L10_2 = L9_2.stages
  L11_2 = ipairs
  L12_2 = L8_2 or L12_2
  if not L8_2 then
    L12_2 = {}
  end
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L10_2[L14_2]
    if not L16_2 then
      break
    end
    L16_2 = L3_1
    L17_2 = L14_2
    L18_2 = L10_2[L14_2]
    L19_2 = L15_2
    L20_2 = A0_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = A0_2.map
    L17_2 = L17_2.thread
    L18_2 = L17_2
    L17_2 = L17_2.AddThread
    L19_2 = L16_2._thread
    L17_2(L18_2, L19_2)
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = A0_2._episodes
    L19_2 = L16_2
    L17_2(L18_2, L19_2)
    L17_2 = A0_2._episodes_container
    L18_2 = L17_2
    L17_2 = L17_2.AddObject
    L19_2 = L16_2.container
    L17_2(L18_2, L19_2)
  end
end

L5_1.create_episodes = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._episodes
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.hide
    L6_2(L7_2)
  end
  L1_2 = ipairs
  L2_2 = A0_2._episodes
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.show_appear
    L6_2(L7_2)
    L6_2 = L0_1.pause
    L7_2 = 0.1
    L6_2(L7_2)
  end
end

L5_1.show_episod_appear = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._episodes
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.is_active
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.show_active_appear
      L6_2(L7_2)
      return
    end
  end
end

L5_1.show_episod_anim_appear = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = nil
  L2_2 = ipairs
  L3_2 = A0_2._episodes
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.boss_icon
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.show_boss_appear
      L7_2(L8_2)
      L1_2 = true
    end
  end
  return L1_2
end

L5_1.show_boss_appear = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2._episodes
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_episod_disappear
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2._episodes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2[L6_2]
    L9_2 = L7_2.is_active
    L10_2 = L8_2.is_active
    if L9_2 == L10_2 then
      L9_2 = L7_2.boss_icon
      if L9_2 then
        L9_2 = L8_2.boss_icon
        if not L9_2 then
          goto lbl_33
        end
      end
      L9_2 = L8_2.boss_icon
      if not L9_2 then
        goto lbl_40
      end
      L9_2 = L7_2.boss_icon
      if L9_2 then
        goto lbl_40
      end
    end
    ::lbl_33::
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = {}
    L11_2.old = L8_2
    L11_2.new = L7_2
    L9_2(L10_2, L11_2)
    ::lbl_40::
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_episod_anim_change
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L5_1.restore_state = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._episodes_container
    L8_2 = L7_2
    L7_2 = L7_2.AddObject
    L9_2 = L6_2.container
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2._episodes_container
  L3_2 = L2_2
  L2_2 = L2_2.GetColorModificator
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.build_sequency
  L4_2 = {}
  L4_2.processor = nil
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerAlpha
  L9_2 = L2_2
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2.Alpha
  L7_2.Begin = L9_2
  L7_2.End = 0.05
  L7_2[1] = L8_2
  L6_2[1] = L7_2
  L5_2.time = 0.5
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = ipairs
    L1_3 = A1_2
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L6_3 = L4_3
      L5_3 = L4_3.destroy
      L5_3(L6_3)
    end
    L0_3 = A0_2._episodes_container
    L1_3 = L0_3
    L0_3 = L0_3.Clear
    L0_3(L1_3)
    A0_2._episodes_container = nil
    A0_2._episodes = nil
  end
  
  L5_2.on_end = L7_2
  L5_2[1] = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.map
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
end

L5_1.show_episod_disappear = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.new
    L10_2 = L8_2
    L9_2 = L8_2.show_anim_change
    L11_2 = L7_2.old
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L2_2 = L9_2
  end
end

L5_1.show_episod_anim_change = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._episodes
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2._episodes
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.destroy
      L6_2(L7_2)
      L6_2 = A0_2.map
      L6_2 = L6_2.thread
      L7_2 = L6_2
      L6_2 = L6_2.RemoveThread
      L8_2 = L5_2._thread
      L6_2(L7_2, L8_2)
    end
  end
end

L5_1.discard = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._def
  if L1_2 then
    L1_2 = A0_2._def
    L1_2 = L1_2.order
    if not L1_2 then
      L1_2 = 0
    end
    return L1_2
  end
  L1_2 = 0
  return L1_2
end

L5_1.get_order = L6_1
return L5_1
