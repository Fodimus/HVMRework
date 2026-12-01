local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.newbie_packs_base_modal"
L5_1 = L5_1(L6_1)
L6_1 = L1_1.class
L7_1 = L5_1
L6_1 = L6_1(L7_1)
L6_1.name = "newbie_packs_modal_v2"

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/newbie_packs_window_v2.layout"
  A0_2.tabs_layout = "ui/actions/newbie_pack_tab_v2.layout"
  A0_2._action_name = "newbie_packs"
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2
end

L6_1.preload_art = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = "newbie_pack_big_v2.layout"
  L4_2 = "newbie_pack_left_v2.layout"
  L5_2 = "newbie_pack_right_v2.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L3_2 = L2_2[A1_2]
  return L3_2
end

L6_1.get_pack_layout = L7_1

function L7_1(A0_2, A1_2, A2_2)
  if A2_2 == 3 then
    A1_2.alpha = 1
  else
    A1_2.alpha = 0.8
  end
end

L6_1.update_multistate_bg = L7_1
L7_1 = {}
L7_1[1] = "blue_glow"
L7_1[2] = "pink_glow"
L7_1[3] = "yellow_glow"

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "scene"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2.pack_anim_container
    L6_2 = L5_2
    L5_2 = L5_2.Clear
    L5_2(L6_2)
    L5_2 = A0_2.pack_anim_container
    L4_2.object = L5_2
    L5_2 = A0_2.pack_anim_container
    L6_2 = L5_2
    L5_2 = L5_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = L4_2.width
    L7_2 = L7_2 * 0.5
    L8_2 = L4_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.Translate = L6_2
    L6_2 = A0_2.pack_anim_container
    if A3_2 then
      L7_2 = Sandbox
      L7_2 = L7_2.Color
      L8_2 = "#969696"
      L7_2 = L7_2(L8_2)
      if L7_2 then
        goto lbl_34
      end
    end
    L7_2 = Sandbox
    L7_2 = L7_2.Color
    L8_2 = "#ffffff"
    L7_2 = L7_2(L8_2)
    ::lbl_34::
    L6_2.Color = L7_2
    L6_2 = A0_2.active_pack
    if not L6_2 then
      L6_2 = 1
    end
    L7_2 = A0_2._skeleton
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L7_2 = A0_2._skeleton
      L8_2 = {}
      L7_2[L6_2] = L8_2
      if not A3_2 then
        L7_2 = application
        L7_2 = L7_2.resources
        L8_2 = L7_2
        L7_2 = L7_2.GetDelayedImage
        L9_2 = "gamedata/art/newbie_packs/"
        L10_2 = L7_1[L6_2]
        L11_2 = ".nxi"
        L9_2 = L9_2 .. L10_2 .. L11_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L1_1.new
        L9_2 = {}
        L10_2 = Sandbox
        L10_2 = L10_2.Sprite
        L10_2 = L10_2()
        L9_2.Image = L7_2
        L9_2[1] = L10_2
        L8_2 = L8_2(L9_2)
        L9_2 = L2_1.create_delayed_container
        L10_2 = {}
        L11_2 = {}
        L12_2 = 0
        L13_2 = 0
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        L10_2.pos = L11_2
        L9_2 = L9_2(L10_2)
        L11_2 = L9_2
        L10_2 = L9_2.AddObject
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
        L11_2 = L9_2
        L10_2 = L9_2.GetTransformModificator
        L10_2 = L10_2(L11_2)
        L10_2.Scale = 0.4
        L11_2 = Sandbox
        L11_2 = L11_2.Vector2f
        L12_2 = L4_2.width
        L12_2 = -L12_2
        L12_2 = L12_2 * 0.5
        L12_2 = L12_2 - 20
        L13_2 = L4_2.height
        L13_2 = -L13_2
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.Translate = L11_2
        L11_2 = A0_2.pack_anim_container
        L12_2 = L11_2
        L11_2 = L11_2.AddObject
        L13_2 = L9_2
        L11_2(L12_2, L13_2)
        L11_2 = A0_2._skeleton
        L11_2 = L11_2[L6_2]
        L11_2.glow = L9_2
      end
      L7_2 = nil
      L8_2 = nil
      L9_2 = nil
      L10_2 = A2_2.type
      L11_2 = L3_1.reward_type
      L11_2 = L11_2.item
      if L10_2 == L11_2 then
        L10_2 = L0_1
        L11_2 = L10_2
        L10_2 = L10_2.get_hero_with_stone
        L12_2 = A2_2.id
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L0_1
        L12_2 = L11_2
        L11_2 = L11_2.get_pet_with_stone
        L13_2 = A2_2.id
        L11_2 = L11_2(L12_2, L13_2)
        L8_2 = L10_2 or L8_2
        if not L10_2 then
          L8_2 = L11_2
        end
        if L8_2 then
          L12_2 = L8_2.skelet
          if L12_2 then
            goto lbl_118
            L7_2 = L12_2 or L7_2
          end
        end
        L7_2 = nil
        ::lbl_118::
      else
        L10_2 = A2_2.type
        L11_2 = L3_1.reward_type
        L11_2 = L11_2.skin
        if L10_2 == L11_2 then
          L10_2 = L0_1.skins
          L10_2 = L10_2.by_id
          L11_2 = A2_2.id
          L9_2 = L10_2[L11_2]
          L7_2 = L9_2.skelet
        end
      end
      if L7_2 then
        L10_2 = L0_1
        L11_2 = L10_2
        L10_2 = L10_2.get_animations_info
        L12_2 = L7_2
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L4_1.load_skeleton_animation
        L12_2 = {}
        L12_2.skelet = L7_2
        L12_2.shared = true
        L13_2 = L10_2.scale
        L13_2 = L13_2 * 0.7
        L12_2.scale = L13_2
        L11_2 = L11_2(L12_2)
        L12_2 = A0_2.thread
        L13_2 = L12_2
        L12_2 = L12_2.AddThread
        L14_2 = L11_2.controller
        L12_2(L13_2, L14_2)
        L12_2 = L11_2.controller
        L13_2 = L12_2
        L12_2 = L12_2.StartAnimation
        L14_2 = "Idle"
        L15_2 = 0
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = A0_2.pack_anim_container
        L13_2 = L12_2
        L12_2 = L12_2.AddObject
        L14_2 = L11_2.container
        L12_2(L13_2, L14_2)
        L12_2 = A0_2._skeleton
        L12_2 = L12_2[L6_2]
        L12_2.unit = L11_2
        L12_2 = A0_2._skeleton
        L12_2 = L12_2[L6_2]
        L12_2.unit_def = L8_2
        L12_2 = A0_2._skeleton
        L12_2 = L12_2[L6_2]
        L12_2.skin_def = L9_2
        L13_2 = A0_2
        L12_2 = A0_2.fill_anim_description
        L14_2 = A1_2
        L15_2 = A0_2._skeleton
        L15_2 = L15_2[L6_2]
        L12_2(L13_2, L14_2, L15_2)
      end
    else
      if not A3_2 then
        L7_2 = A0_2._skeleton
        L7_2 = L7_2[L6_2]
        L7_2 = L7_2.glow
        L8_2 = A0_2.pack_anim_container
        L9_2 = L8_2
        L8_2 = L8_2.AddObject
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
      L7_2 = A0_2._skeleton
      L7_2 = L7_2[L6_2]
      L7_2 = L7_2.unit
      L8_2 = A0_2.pack_anim_container
      L9_2 = L8_2
      L8_2 = L8_2.AddObject
      L10_2 = L7_2.container
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.fill_anim_description
      L10_2 = A1_2
      L11_2 = A0_2._skeleton
      L11_2 = L11_2[L6_2]
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L6_1.fill_scene_anim = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.draw_npc
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.draw_bg
  L1_2(L2_2)
end

L6_1.load_npc = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "npc"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  if L1_2 then
    L2_2 = A0_2.active_pack
    if not L2_2 then
      L2_2 = 1
    end
    L3_2 = "NPC_"
    L4_2 = L2_2
    L3_2 = L3_2 .. L4_2
    L1_2.image = nil
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/newbie_packs/"
    L7_2 = L3_2
    L8_2 = ".nxi"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L4_2 = L4_2(L5_2, L6_2)
    L1_2.image = L4_2
  end
end

L6_1.draw_npc = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = "blue"
  L3_2 = "pink"
  L4_2 = "yellow"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "glow_npc"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  if L2_2 then
    L3_2 = A0_2.active_pack
    if not L3_2 then
      L3_2 = 1
    end
    L4_2 = L1_2[L3_2]
    L5_2 = "_glow"
    L4_2 = L4_2 .. L5_2
    L2_2.image = nil
    L5_2 = application
    L5_2 = L5_2.resources
    L6_2 = L5_2
    L5_2 = L5_2.GetDelayedImage
    L7_2 = "gamedata/art/newbie_packs/"
    L8_2 = L4_2
    L9_2 = ".nxi"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.image = L5_2
  end
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "bg_glow_down"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "frame_bg"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.active_pack
    if not L9_2 then
      L9_2 = 1
    end
    L7_2.multistate = L9_2
    L9_2 = A0_2.active_pack
    if not L9_2 then
      L9_2 = 1
    end
    L8_2.multistate = L9_2
  end
end

L6_1.draw_bg = L8_1
return L6_1
