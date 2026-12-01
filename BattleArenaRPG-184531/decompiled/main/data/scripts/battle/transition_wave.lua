local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.stage_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = Sandbox
L3_1 = L3_1.Vector2f
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.buffs.defend"
L6_1 = L6_1(L7_1)
L7_1 = 3015

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A1_2
  L2_2 = A1_2.get_screen_step
  L2_2 = L2_2(L3_2)
  A1_2.active = true
  L3_2 = A1_2.start_offset
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = 0
  L5_2 = nil
  L6_2 = 0.15
  L7_2 = 25
  L8_2 = 4
  L9_2 = 0
  L10_2 = true
  L11_2 = 25
  L12_2 = pairs
  L13_2 = A1_2.units
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.model
    L17_2 = L17_2.self_camp
    L18_2 = L2_1.camp
    L18_2 = L18_2.right
    if L17_2 == L18_2 then
      L17_2 = L16_2.model
      L17_2 = L17_2.position
      L18_2 = A1_2.model
      L18_2 = L18_2.stage_rect
      L18_2 = L18_2.width
      L18_2 = L18_2 * L8_2
      L17_2[1] = L18_2
      L17_2 = L16_2.position
      L18_2 = A1_2.model
      L18_2 = L18_2.stage_rect
      L18_2 = L18_2.width
      L18_2 = L18_2 * L8_2
      L17_2.x = L18_2
    else
      L17_2 = L16_2.model
      L17_2 = L17_2.position
      L18_2 = L16_2.position
      L18_2 = L18_2.x
      L17_2[1] = L18_2
      L17_2 = L16_2.model
      L17_2.move_foward = true
      L17_2 = A1_2.model
      L17_2 = L17_2.stage_rect
      L17_2 = L17_2.width
      L18_2 = L16_2.position
      L18_2 = L18_2.x
      L17_2 = L17_2 - L18_2
      L18_2 = L16_2.model
      L19_2 = L18_2
      L18_2 = L18_2.is_pet
      L18_2 = L18_2(L19_2)
      if not L18_2 and (L4_2 <= 0 or L4_2 > L17_2) then
        L4_2 = L17_2
      end
      if not L5_2 then
        L18_2 = L16_2.model
        L19_2 = L18_2
        L18_2 = L18_2.is_pet
        L18_2 = L18_2(L19_2)
        if not L18_2 then
          L18_2 = L16_2.def
          L18_2 = L18_2.walk_speed
          L5_2 = L18_2 + L7_2
        end
      end
      L18_2 = L16_2.model
      L19_2 = {}
      L20_2 = A1_2.model
      L20_2 = L20_2.stage_rect
      L20_2 = L20_2.width
      L20_2 = L20_2 * L8_2
      L21_2 = L16_2.model
      L21_2 = L21_2.position
      L21_2 = L21_2[2]
      L19_2[1] = L20_2
      L19_2[2] = L21_2
      L18_2.destination = L19_2
    end
    L17_2 = L5_1.buffs
    L17_2 = L17_2.by_id
    L18_2 = L7_1
    L17_2 = L17_2[L18_2]
    L18_2 = L6_1.create
    L19_2 = L17_2
    L20_2 = L16_2.model
    L21_2 = L16_2.model
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = L16_2.model
    L20_2 = L19_2
    L19_2 = L19_2.add_buff
    L21_2 = L18_2
    L22_2 = L16_2
    L19_2(L20_2, L21_2, L22_2)
    L20_2 = L16_2
    L19_2 = L16_2.update_position
    L19_2(L20_2)
  end
  if L5_2 then
    L12_2 = L4_2 + L11_2
    L12_2 = L12_2 / L5_2
    L13_2 = A1_2.model
    L14_2 = L13_2
    L13_2 = L13_2.set_out_of_view
    L13_2(L14_2)
    while L9_2 < L12_2 do
      L13_2 = coroutine
      L13_2 = L13_2.yield
      L13_2 = L13_2()
      L9_2 = L9_2 + L13_2
      L14_2 = L12_2 - L6_2
      if L9_2 >= L14_2 and L10_2 then
        L15_2 = A0_2
        L14_2 = A0_2.show_black_screen
        L16_2 = A1_2
        L17_2 = L6_2
        L14_2(L15_2, L16_2, L17_2)
        L10_2 = false
      end
    end
  end
  L12_2 = pairs
  L13_2 = A1_2.units
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.model
    L17_2.move_foward = nil
    L17_2 = L16_2.position
    L18_2 = A1_2.model
    L18_2 = L18_2.stage_rect
    L18_2 = L18_2.width
    L18_2 = L18_2 * L8_2
    L18_2 = -L18_2
    L17_2.x = L18_2
    L17_2 = L16_2.model
    L18_2 = L17_2
    L17_2 = L17_2.remove_buff_by_id
    L19_2 = L7_1
    L17_2(L18_2, L19_2)
    L18_2 = L16_2
    L17_2 = L16_2.update_position
    L17_2(L18_2)
  end
  L13_2 = A0_2
  L12_2 = A0_2.reset_position_in_new_waves
  L14_2 = A1_2
  L12_2(L13_2, L14_2)
  L12_2 = A1_2.background_container
  L13_2 = L12_2
  L12_2 = L12_2.GetTransformModificator
  L12_2 = L12_2(L13_2)
  L13_2 = A1_2.model
  L13_2 = L13_2.wave_id
  L13_2 = L13_2 - 1
  L13_2 = L2_2 * L13_2
  L13_2 = L3_2 - L13_2
  L12_2.TranslateX = L13_2
  L12_2 = A1_2.model
  L13_2 = L12_2
  L12_2 = L12_2.reset_out_of_view
  L12_2(L13_2)
end

L4_1.move_heroes_forward = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L3_2 = -L3_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = -L4_2
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  L7_2 = A1_2
  L6_2 = A1_2.get_default_background
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.background
  L7_2 = L7_2.Height
  L8_2 = A1_2.background
  L8_2 = L8_2.Width
  L10_2 = L6_2
  L9_2 = L6_2.SetSize
  L11_2 = L8_2
  L12_2 = L7_2
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L5_2
  L9_2 = L5_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L11_2 = L4_2
  L12_2 = L3_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.Translate = L10_2
  L9_2 = L0_1.new
  L10_2 = {}
  L11_2 = Sandbox
  L11_2 = L11_2.ColorizedSprite
  L11_2 = L11_2()
  L10_2.Image = L6_2
  L12_2 = {}
  L13_2 = 0
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L10_2.Pos = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = Sandbox
  L10_2 = L10_2.Color
  L11_2 = 0
  L12_2 = 0
  L13_2 = 0
  L14_2 = 1
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L9_2.Color = L10_2
  L11_2 = L5_2
  L10_2 = L5_2.AddObject
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = require
  L11_2 = "utils.animation"
  L10_2 = L10_2(L11_2)
  L11_2 = L10_2.build_sequency
  L12_2 = {}
  L13_2 = {}
  L14_2 = {}
  L15_2 = Sandbox
  L15_2 = L15_2.ControllerSpriteAlpha
  L16_2 = L9_2
  L15_2 = L15_2(L16_2)
  L14_2.Begin = 0
  L14_2.End = 0.99
  L14_2[1] = L15_2
  L13_2.time = A2_2
  L13_2[1] = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = L10_2.build_sequency
  L13_2 = {}
  L14_2 = {}
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.ControllerSpriteAlpha
  L17_2 = L9_2
  L16_2 = L16_2(L17_2)
  L15_2.Begin = 0.99
  L15_2.End = 0
  L15_2[1] = L16_2
  L14_2.time = A2_2
  L14_2[1] = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L14_2 = L11_2
  L13_2 = L11_2.Start
  L13_2(L14_2)
  
  function L13_2()
    local L0_3, L1_3, L2_3
    L0_3 = L12_2
    L1_3 = L0_3
    L0_3 = L0_3.Start
    L0_3(L1_3)
    L0_3 = A1_2.thread
    L1_3 = L0_3
    L0_3 = L0_3.AddThread
    L2_3 = L12_2
    L0_3(L1_3, L2_3)
  end
  
  L11_2.OnEnd = L13_2
  L13_2 = A1_2.ui_layer
  L14_2 = L13_2
  L13_2 = L13_2.AddObject
  L15_2 = L5_2
  L13_2(L14_2, L15_2)
  L13_2 = A1_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L11_2
  L13_2(L14_2, L15_2)
  
  function L13_2()
    local L0_3, L1_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.RemoveFromScene
    L0_3(L1_3)
    L0_3 = nil
    L5_2 = L0_3
    L0_3 = L11_2
    L1_3 = L0_3
    L0_3 = L0_3.Stop
    L0_3(L1_3)
  end
  
  L12_2.OnEnd = L13_2
end

L4_1.show_black_screen = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L1_1.baseclass
  L2_2 = L2_2.reset_unit_positions
  L3_2 = A1_2.model
  L2_2(L3_2)
  L2_2 = 0
  L3_2 = A1_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_pets_list
  L5_2 = A1_2.model
  L5_2 = L5_2.player_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.position
    L9_2 = L9_2[1]
    if L2_2 < L9_2 then
      L9_2 = L8_2.position
      L2_2 = L9_2[1]
    end
    L9_2 = L8_2.position
    L10_2 = L8_2.position
    L10_2 = L10_2[1]
    L10_2 = L10_2 - L2_2
    L9_2[1] = L10_2
    L9_2 = L8_2.destination
    L9_2[1] = L2_2
  end
end

L4_1.reset_position_in_new_waves = L8_1
return L4_1
