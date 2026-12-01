local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "isometric_battle.tutorial.chest"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L3_1.create_delayed_container
  L2_2 = {}
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.pos = L3_2
  L1_2 = L1_2(L2_2)
  A0_2.ring_root = L1_2
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L7_1 = 16
L8_1 = 80
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1._Armor = L6_1
L6_1 = {}
L7_1 = 16
L8_1 = 32
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1._Sword = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.animation_prefix = "/images/animations/isometric_tutorial_"
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.load_animation
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.def
  L1_2 = L1_2.animation_type
  if not L1_2 then
    L1_2 = ""
  end
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = "Idle"
  L5_2 = L1_2
  L4_2 = L4_2 .. L5_2
  L5_2 = 0
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.scale
  L2_2 = L2_2 * 0.75
  L3_2 = L5_1[L1_2]
  if not L3_2 then
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
  end
  L4_2 = {}
  L5_2 = A0_2.position
  L5_2 = L5_2.x
  L6_2 = L3_2[1]
  L5_2 = L5_2 + L6_2
  L6_2 = A0_2.position
  L6_2 = L6_2.y
  L7_2 = L3_2[2]
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = L2_1.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.white_ring
  L5_2.def = L6_2
  L5_2.origin = L4_2
  L6_2 = {}
  L7_2 = L2_2
  L8_2 = L2_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.scale = L6_2
  L6_2 = A0_2.ring_root
  L5_2.container = L6_2
  L6_2 = A0_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.add_effect
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.ring_effect = L6_2
end

L4_1.load_animation = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.put_to_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.map_effects_container
  if L2_2 then
    L2_2 = A1_2.map_effects_container
    L3_2 = L2_2
    L2_2 = L2_2.AddObject
    L4_2 = A0_2.ring_root
    L2_2(L3_2, L4_2)
  end
end

L4_1.put_to_battle = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A1_2 then
    A1_2 = 0.5
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.animation_type
  if not L2_2 then
    L2_2 = ""
  end
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = "Hide_"
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L6_2 = 1
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2.on_dead
  L4_2 = A0_2
  L5_2 = A1_2 + 0.5
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_hp_info
  L5_2 = A0_2.model
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.ring_effect
  if L3_2 then
    L3_2 = pairs
    L4_2 = A0_2.ring_effect
    L4_2 = L4_2.animations
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L6_2._controller
      L9_2 = L8_2
      L8_2 = L8_2.StartAnimation
      L10_2 = "End"
      L11_2 = 1
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L4_1.on_dead = L6_1
return L4_1
