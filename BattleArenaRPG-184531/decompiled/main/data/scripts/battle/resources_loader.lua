local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = "[res]"
L6_1 = 10

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = assert
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = L2_1.load_skeleton_animation
  L3_2 = {}
  L3_2.skelet = A0_2
  L3_2.shared = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = assert
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = Sandbox
  L3_2 = L3_2.SpineData
  L3_2 = L3_2[3]
  L3_2 = L3_2.PreloadTextures
  if L3_2 then
    L3_2 = L2_2.data
    L4_2 = L3_2
    L3_2 = L3_2.PreloadTextures
    L5_2 = application
    L5_2 = L5_2.resources
    L3_2(L4_2, L5_2)
  end
end

L4_1.preload_animation = L7_1
L7_1 = nx
L7_1 = L7_1.ResourcesManager
L7_1 = L7_1[3]
L7_1 = L7_1.GetDelayedFile
L7_1 = not L7_1
L7_1 = not L7_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.preload_delayed
    if L2_2 then
      L2_2 = L7_1
    end
  end
  A0_2._preload_delayed = L2_2
  L2_2 = A1_2.delegate
  A0_2._delegate = L2_2
  L2_2 = {}
  A0_2._skeletons = L2_2
  L2_2 = {}
  A0_2._sounds = L2_2
  L2_2 = {}
  A0_2._images = L2_2
  L2_2 = os
  L2_2 = L2_2.timems
  L2_2 = L2_2()
  A0_2._start = L2_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  A0_2._load_at = L2_2
  L2_2 = {}
  A0_2._soft_cache = L2_2
  L2_2 = {}
  A0_2._delayed_files = L2_2
  A0_2.load_time = 0
  A0_2._continue_without_full_load = nil
end

L4_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._skeletons
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L3_2 = {}
    L2_2 = L3_2
    L3_2 = A0_2._preload_delayed
    if L3_2 then
      L3_2 = L1_1
      L4_2 = L3_2
      L3_2 = L3_2.get_animation_filename
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = A0_2._delayed_files
      L4_2 = L4_2[L3_2]
      if not L4_2 then
        L4_2 = A0_2._delayed_files
        L5_2 = application
        L5_2 = L5_2.resources
        L6_2 = L5_2
        L5_2 = L5_2.GetDelayedSpine
        L7_2 = L3_2
        L5_2 = L5_2(L6_2, L7_2)
        L4_2[L3_2] = L5_2
      end
    end
    L3_2 = A0_2._skeletons
    L3_2[A1_2] = L2_2
  end
  return L2_2
end

L4_1.add_skelet = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = L5_1
  L5_2 = "add_skelet_actions"
  L6_2 = A1_2
  L7_2 = L0_1.tostring
  L8_2 = assert
  L9_2 = A2_2
  L8_2, L9_2 = L8_2(L9_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = A0_2
  L3_2 = A0_2.add_skelet
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.append
  L5_2 = L3_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L4_1.add_skelet_actions = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = L5_1
  L5_2 = "add_skelet_action"
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.add_skelet
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L4_1.add_skelet_action = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.add_skelet_actions
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.load_skelet = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.add_delayed_file
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._images
  L2_2[A1_2] = true
end

L4_1.add_image = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._preload_delayed
  if L2_2 then
    L2_2 = A0_2._delayed_files
    L2_2 = L2_2[A1_2]
    if not L2_2 then
      L2_2 = A0_2._delayed_files
      L3_2 = application
      L3_2 = L3_2.resources
      L4_2 = L3_2
      L3_2 = L3_2.GetDelayedFile
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L2_2[A1_2] = L3_2
    end
  end
end

L4_1.add_delayed_file = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 and A1_2 ~= "" then
    L3_2 = A0_2
    L2_2 = A0_2.add_image
    L4_2 = "gamedata/art/skill_icon/"
    L5_2 = A1_2
    L6_2 = ".jpg"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.load_skill_icon = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 and A1_2 ~= "" then
    L3_2 = A0_2
    L2_2 = A0_2.add_image
    L4_2 = "gamedata/art/item_icon/"
    L5_2 = A1_2
    L6_2 = ".jpg"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.load_relic_icon = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 and A1_2 ~= "" then
    L3_2 = A0_2
    L2_2 = A0_2.add_image
    L4_2 = "gamedata/art/item_icon/"
    L5_2 = A1_2
    L6_2 = ".jpg"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.load_loot_icon = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = ipairs
  L3_2 = A1_2.animations
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.add_skelet_actions
    L9_2 = L6_2.name
    L10_2 = {}
    L11_2 = "Start"
    L12_2 = "Loop"
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L6_2.attachments
    if L7_2 then
      L7_2 = ipairs
      L8_2 = L6_2.attachments
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L13_2 = A0_2
        L12_2 = A0_2.add_skelet_actions
        L14_2 = L11_2.name
        L15_2 = {}
        L16_2 = "Start"
        L17_2 = "Loop"
        L15_2[1] = L16_2
        L15_2[2] = L17_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
  L2_2 = A1_2.sound
  if L2_2 then
    L2_2 = next
    L3_2 = A1_2.sound
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2._sounds
      L3_2 = A1_2.sound
      L3_2 = L3_2.name
      L2_2[L3_2] = true
    end
  end
end

L4_1.load_effect = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = string
  L2_2 = L2_2.match
  L3_2 = A1_2
  L4_2 = "^animation_"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.add_image
    L4_2 = "gamedata/art/effect/"
    L5_2 = A1_2
    L6_2 = ".nxi"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L2_2(L3_2, L4_2)
  elseif A1_2 ~= "" then
    L3_2 = A0_2
    L2_2 = A0_2.add_skelet_actions
    L4_2 = A1_2
    L5_2 = {}
    L6_2 = "Start"
    L7_2 = "Loop"
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

L4_1.load_art = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = pairs
  L2_2 = A0_2._images
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2._soft_cache
    L8_2 = application
    L8_2 = L8_2.resources
    L9_2 = L8_2
    L8_2 = L8_2.GetDelayedImage
    L10_2 = L4_2
    L11_2 = false
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2, L10_2, L11_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L4_1.precache = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2._soft_cache = L1_2
end

L4_1.release_soft_cache = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2
  L1_2 = A0_2.precache
  L1_2(L2_2)
  L1_2 = os
  L1_2 = L1_2.timems
  L1_2 = L1_2()
  L2_2 = 0
  L3_2 = pairs
  L4_2 = A0_2._skeletons
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = L5_1
    L10_2 = "skeleton: "
    L11_2 = L6_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = {}
    L9_2 = ipairs
    L10_2 = L7_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L8_2[L13_2] = true
    end
    L9_2 = assert
    L10_2 = L1_1
    L11_2 = L10_2
    L10_2 = L10_2.load_animation
    L12_2 = L6_2
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2, L12_2)
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L10_2 = Sandbox
    L10_2 = L10_2.SpineData
    L10_2 = L10_2[3]
    L10_2 = L10_2.PreloadTextures
    if L10_2 then
      L10_2 = L9_2.data
      L11_2 = L10_2
      L10_2 = L10_2.PreloadTextures
      L12_2 = application
      L12_2 = L12_2.resources
      L10_2(L11_2, L12_2)
    end
    L10_2 = pairs
    L11_2 = L8_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = assert
      L16_2 = L9_2.data
      L15_2(L16_2)
      L16_2 = L9_2
      L15_2 = L9_2.collect_sounds
      L17_2 = L13_2
      L18_2 = A0_2._sounds
      L15_2(L16_2, L17_2, L18_2)
    end
  end
  L3_2 = Sandbox
  L3_2 = L3_2.Resources
  L3_2 = L3_2[3]
  L3_2 = L3_2.PreloadTexture
  if L3_2 then
    L3_2 = pairs
    L4_2 = A0_2._images
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = application
      L8_2 = L8_2.resources
      L9_2 = L8_2
      L8_2 = L8_2.PreloadTexture
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
    end
  end
  L3_2 = os
  L3_2 = L3_2.timems
  L3_2 = L3_2()
  L4_2 = pairs
  L5_2 = A0_2._sounds
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_1.get_effect_sound
    L10_2 = L7_2
    L9_2(L10_2)
    L9_2 = log
    L9_2 = L9_2.info
    L10_2 = L5_1
    L11_2 = "preload snd"
    L12_2 = L7_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.release_soft_cache
  L4_2(L5_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L5_1
  L6_2 = "####### load all time:"
  L7_2 = os
  L7_2 = L7_2.timems
  L7_2 = L7_2()
  L7_2 = L7_2 - L1_2
  L8_2 = L2_2
  L9_2 = os
  L9_2 = L9_2.timems
  L9_2 = L9_2()
  L9_2 = L9_2 - L3_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L4_1.load = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = os
  L1_2 = L1_2.timems
  L1_2 = L1_2()
  L2_2 = os
  L2_2 = L2_2.timems
  L2_2 = L2_2()
  L3_2 = 0
  while true do
    L4_2 = next
    L5_2 = A0_2._delayed_files
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      break
    end
    L4_2 = true
    L5_2 = pairs
    L6_2 = A0_2._delayed_files
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L9_2
      L10_2 = L9_2.Touch
      L10_2 = L10_2(L11_2)
      if not L10_2 then
        L10_2 = A0_2._continue_without_full_load
        if not L10_2 then
          goto lbl_29
        end
      end
      L10_2 = A0_2._delayed_files
      L10_2[L8_2] = nil
      L4_2 = false
      do break end
      ::lbl_29::
    end
    if L4_2 then
      L5_2 = coroutine
      L5_2 = L5_2.yield
      L6_2 = false
      L5_2(L6_2)
    end
  end
  L4_2 = Sandbox
  L4_2 = L4_2.Resources
  L4_2 = L4_2[3]
  L4_2 = L4_2.PreloadTexture
  if L4_2 then
    L4_2 = pairs
    L5_2 = A0_2._images
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = L5_1
      L11_2 = "preload image"
      L12_2 = L7_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = application
      L9_2 = L9_2.resources
      L10_2 = L9_2
      L9_2 = L9_2.PreloadTexture
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = pairs
  L5_2 = A0_2._skeletons
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = log
    L9_2 = L9_2.info
    L10_2 = L5_1
    L11_2 = "skeleton: "
    L12_2 = L7_2
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = {}
    L10_2 = ipairs
    L11_2 = L8_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L9_2[L14_2] = true
    end
    L10_2 = assert
    L11_2 = L1_1
    L12_2 = L11_2
    L11_2 = L11_2.load_animation
    L13_2 = L7_2
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L11_2(L12_2, L13_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L11_2 = A0_2._preload_delayed
    if L11_2 then
      L11_2 = A0_2._continue_without_full_load
      if not L11_2 then
        L11_2 = log
        L11_2 = L11_2.debug
        L12_2 = L5_1
        L13_2 = "wait preload delayed"
        L14_2 = L7_2
        L11_2(L12_2, L13_2, L14_2)
        L12_2 = L10_2
        L11_2 = L10_2.wait_ready
        L11_2(L12_2)
        L11_2 = log
        L11_2 = L11_2.debug
        L12_2 = L5_1
        L13_2 = "delayed ready"
        L14_2 = L7_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
    L11_2 = Sandbox
    L11_2 = L11_2.SpineData
    L11_2 = L11_2[3]
    L11_2 = L11_2.PreloadTextures
    if L11_2 then
      L11_2 = L10_2.data
      L12_2 = L11_2
      L11_2 = L11_2.PreloadTextures
      L13_2 = application
      L13_2 = L13_2.resources
      L11_2(L12_2, L13_2)
    end
    L11_2 = pairs
    L12_2 = L9_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = assert
      L17_2 = L10_2.data
      L16_2(L17_2)
      L17_2 = L10_2
      L16_2 = L10_2.collect_sounds
      L18_2 = L14_2
      L19_2 = A0_2._sounds
      L16_2(L17_2, L18_2, L19_2)
    end
  end
  L4_2 = pairs
  L5_2 = A0_2._sounds
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_1.get_effect_sound
    L10_2 = L7_2
    L9_2(L10_2)
    L9_2 = os
    L9_2 = L9_2.timems
    L9_2 = L9_2()
    L9_2 = L9_2 - L2_2
    if 100 < L9_2 then
      L10_2 = coroutine
      L10_2 = L10_2.yield
      L11_2 = false
      L10_2(L11_2)
      L10_2 = os
      L10_2 = L10_2.timems
      L10_2 = L10_2()
      L2_2 = L10_2
      L3_2 = L3_2 + 1
    end
    L10_2 = log
    L10_2 = L10_2.info
    L11_2 = L5_1
    L12_2 = "preload snd"
    L13_2 = L7_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.release_soft_cache
  L4_2(L5_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L5_1
  L6_2 = "####### load all time:"
  L7_2 = os
  L7_2 = L7_2.timems
  L7_2 = L7_2()
  L7_2 = L7_2 - L1_2
  L8_2 = "frames:"
  L9_2 = L3_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = true
  return L4_2
end

L4_1._iterate_loader_func = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.precache
  L1_2(L2_2)
  L1_2 = coroutine
  L1_2 = L1_2.wrap
  L2_2 = L4_1._iterate_loader_func
  L1_2 = L1_2(L2_2)
  A0_2._iterate_loader = L1_2
  L1_2 = A0_2._iterate_loader
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    A0_2._iterate_loader = nil
  else
    L1_2 = A0_2._delegate
    if L1_2 then
      L1_2 = A0_2._delegate
      L2_2 = L1_2
      L1_2 = L1_2.show_preload_interface
      L1_2(L2_2)
    end
  end
end

L4_1.start_iterate_loader = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._iterate_loader
  if L2_2 then
    L2_2 = A0_2._iterate_loader
    L2_2 = L2_2()
    if L2_2 then
      A0_2._iterate_loader = nil
      L3_2 = A0_2._delegate
      if L3_2 then
        L3_2 = A0_2._delegate
        L4_2 = L3_2
        L3_2 = L3_2.hide_preload_interface
        L3_2(L4_2)
      end
    else
      L3_2 = A0_2.load_time
      if L3_2 then
        L3_2 = A0_2.load_time
        L3_2 = L3_2 + A1_2
        A0_2.load_time = L3_2
        L3_2 = A0_2.load_time
        L4_2 = L6_1
        if L3_2 >= L4_2 then
          A0_2.load_time = nil
          L4_2 = A0_2
          L3_2 = A0_2.interrupt
          L3_2(L4_2)
        end
      end
    end
  end
  L2_2 = A0_2._iterate_loader
  L2_2 = not L2_2
  L2_2 = not L2_2
  return L2_2
end

L4_1.process = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "resources_loader_interrupt"
  L4_2 = {}
  L1_2(L2_2, L3_2, L4_2)
  A0_2._continue_without_full_load = true
end

L4_1.interrupt = L8_1
return L4_1
