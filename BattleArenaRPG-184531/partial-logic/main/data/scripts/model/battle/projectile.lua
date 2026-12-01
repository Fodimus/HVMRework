-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../../decompiled/disassembly/main/data/scripts/model/battle/projectile.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.entity"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f0, listing line 84, source lines 8-62.
  error("Unrecovered function: _init", 2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = "projectile "
  L2_2 = A0_2.skill
  L2_2 = L2_2.def
  L2_2 = L2_2.name
  L1_2 = L1_2 .. L2_2
  return L1_2
end

L4_1.name = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  A0_2.jumps = A1_2
  L2_2 = A0_2.skill
  L2_2 = L2_2.target
  A0_2.source = L2_2
end

L4_1.enable_jumps = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.track = true
  A0_2.track_target = A1_2
  L2_2 = L2_1.vec_normalize
  L3_2 = L2_1.vec_sub
  L4_2 = A1_2.position
  L5_2 = A0_2.position
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_1.vec_mult
  L4_2 = L2_2
  L5_2 = A0_2.skill
  L5_2 = L5_2.def
  L5_2 = L5_2.tile_speed_xy
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.velocity = L3_2
end

L4_1.enable_track = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.on_skill_interrupted = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.def
  L4_2 = {}
  L5_2 = L3_2.tile_speed_xy
  L6_2 = L3_2.tile_speed_z
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  if A2_2 then
    L5_2 = L3_2.aim_target
    if L5_2 then
      L5_2 = L3_2.tile_speed_z
      if L5_2 == 0 then
        L5_2 = L3_2.tile_gravity
        if L5_2 == 0 then
          L5_2 = L3_1.reference_unit_hight
          L6_2 = A2_2.def
          L6_2 = L6_2.height
          if not L6_2 then
            L6_2 = 1
          end
          L5_2 = L5_2 * L6_2
          L5_2 = L5_2 * 0.6
          L6_2 = A0_2.height
          L6_2 = L5_2 - L6_2
          L7_2 = L2_1.calc_distance_sq
          L8_2 = A0_2.position
          L9_2 = A2_2.position
          L7_2 = L7_2(L8_2, L9_2)
          L7_2 = L7_2 ^ 0.5
          L8_2 = L4_2[1]
          L8_2 = L8_2 * L6_2
          L8_2 = L8_2 / L7_2
          A0_2.z_speed = L8_2
      end
    end
  end
  else
    L5_2 = L4_2[2]
    A0_2.z_speed = L5_2
  end
end

L4_1.calc_z_speed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.track_target
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_alive
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      A0_2.track_target = nil
    end
    L3_2 = L2_2.buff_effects
    L3_2 = L3_2.untargetable
    if L3_2 then
      A0_2.track_target = nil
    end
  end
  L3_2 = {}
  L4_2 = A0_2.position
  L4_2 = L4_2[1]
  L5_2 = A0_2.position
  L5_2 = L5_2[2]
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  A0_2.prev_position = L3_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.skill
  L3_2 = L3_2.def
  L4_2 = A0_2.height
  L5_2 = A0_2.z_speed
  L5_2 = L5_2 * A1_2
  L4_2 = L4_2 + L5_2
  L5_2 = A0_2.tile_gravity
  L5_2 = L5_2 * A1_2
  L5_2 = L5_2 * A1_2
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  A0_2.height = L4_2
  L4_2 = A0_2.z_speed
  L5_2 = A0_2.tile_gravity
  L5_2 = L5_2 * A1_2
  L4_2 = L4_2 + L5_2
  A0_2.z_speed = L4_2
  L4_2 = A0_2.distance
  L5_2 = L3_2.tile_speed_xy
  L5_2 = L5_2 * A1_2
  L4_2 = L4_2 + L5_2
  A0_2.distance = L4_2
  L4_2 = A0_2.height
  L5_2 = L3_2.tile_height
  L6_2 = A0_2.skill
  L6_2 = L6_2.unit
  L6_2 = L6_2.battle
  if L5_2 == 0 or L4_2 < L5_2 then
    L7_2 = 1.1
    L8_2 = nil
    L9_2 = L3_2.tile_piercing
    L10_2 = A0_2.skill
    L10_2 = L10_2.unit
    L11_2 = L10_2.buff_effects
    L11_2 = L11_2.enchanted
    L13_2 = L6_2
    L12_2 = L6_2.foreach_alive_unit
    L14_2 = A0_2.affect_camp
    L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
    for L15_2 in L12_2, L13_2, L14_2 do
      if L9_2 then
        L16_2 = A0_2.affect_times
        L16_2 = L16_2[L15_2]
        if L16_2 then
      end
      elseif L11_2 and L10_2 == L15_2 then
      else
        L17_2 = A0_2
        L16_2 = A0_2.collide_check
        L18_2 = L15_2
        L16_2 = L16_2(L17_2, L18_2)
        if not L16_2 then
        else
          if L9_2 then
            L17_2 = A0_2.skill
            L17_2 = L17_2.unit
            L17_2 = L17_2.direction
            L18_2 = A0_2.direction
            if L17_2 == L18_2 then
              L18_2 = A0_2
              L17_2 = A0_2.hit
              L19_2 = L15_2
              L17_2(L18_2, L19_2)
          end
          elseif L7_2 > L16_2 then
            L7_2 = L16_2
            L8_2 = L15_2
          end
        end
      end
    end
    if L8_2 then
      L13_2 = A0_2
      L12_2 = A0_2.hit
      L14_2 = L8_2
      L12_2(L13_2, L14_2)
      L13_2 = A0_2
      L12_2 = A0_2.terminate
      L12_2(L13_2)
    end
  end
  L7_2 = A0_2.skill
  L7_2 = L7_2.def
  L7_2 = L7_2.aoe_origin
  L8_2 = A0_2.terminated
  if not L8_2 and L4_2 <= 0 and L7_2 and L7_2 ~= "" then
    L9_2 = A0_2
    L8_2 = A0_2.take_effect_at_position
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.terminate
    L8_2(L9_2)
  end
  L8_2 = A0_2.terminated
  if not L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.is_out_of_stage_dir
    L10_2 = L6_2.stage_rect
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 and not (L4_2 < 0) then
      L8_2 = A0_2.distance
      L9_2 = A0_2.max_distance
      if not (L8_2 > L9_2) then
        goto lbl_143
      end
    end
    L9_2 = A0_2
    L8_2 = A0_2.terminate
    L8_2(L9_2)
  end
  ::lbl_143::
end

L4_1.update = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skill
  L2_2 = L1_2
  L1_2 = L1_2.take_effect_at
  L3_2 = A0_2.position
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
end

L4_1.take_effect_at_position = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.track_target
  if L2_2 then
    L2_2 = A0_2.track_target
    if A1_2 ~= L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = A1_2.buff_effects
  L2_2 = L2_2.untargetable
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A1_2.radius
  L3_2 = A1_2.position
  L3_2 = L3_2[1]
  L4_2 = A1_2.prev_position
  L4_2 = L4_2[1]
  L5_2 = A0_2.position
  L5_2 = L5_2[1]
  L5_2 = L5_2 - L3_2
  L6_2 = A0_2.prev_position
  L6_2 = L6_2[1]
  L6_2 = L6_2 - L4_2
  if 0 < L5_2 and 0 < L6_2 then
    L5_2 = L5_2 - L2_2
    L6_2 = L6_2 - L2_2
  elseif L5_2 < 0 and L6_2 < 0 then
    L5_2 = L5_2 + L2_2
    L6_2 = L6_2 + L2_2
  end
  L7_2 = -L6_2
  L8_2 = L5_2 - L6_2
  L7_2 = L7_2 / L8_2
  if L7_2 < 0 or 1 < L7_2 then
    L8_2 = false
    return L8_2
  end
  return L7_2
end

L4_1.collide_check = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.skill
  L2_2 = L2_2.def
  L2_2 = L2_2.aoe_origin
  if L2_2 ~= "" then
    L3_2 = A0_2.skill
    L4_2 = L3_2
    L3_2 = L3_2.take_effect_at
    L5_2 = A1_2.position
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = A0_2.skill
    L4_2 = L3_2
    L3_2 = L3_2.take_effect_on
    L5_2 = A1_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A0_2.affect_times
  L4_2 = A0_2.affect_times
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  L3_2[A1_2] = L4_2
end

L4_1.hit = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.terminate
  L2_2 = A0_2.jumps
  L2_2 = L2_2 - 1
  A0_2.jumps = L2_2
  L2_2 = A0_2.jumps
  if not (L2_2 <= 0) then
    L3_2 = A0_2
    L2_2 = A0_2.is_out_of_stage_dir
    L4_2 = A0_2.skill
    L4_2 = L4_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.stage_rect
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      goto lbl_21
    end
  end
  L2_2 = L1_2
  L3_2 = A0_2
  L2_2(L3_2)
  goto lbl_52
  ::lbl_21::
  L2_2 = A0_2.skill
  L4_2 = A0_2
  L3_2 = A0_2.find_next_target
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.calc_z_speed
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_1.vec_sub
    L5_2 = L3_2.position
    L6_2 = A0_2.position
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L2_2.def
    L5_2 = L5_2.tile_speed_xy
    L6_2 = L2_1.vec_mult
    L7_2 = L2_1.vec_normalize
    L8_2 = L4_2
    L7_2 = L7_2(L8_2)
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    A0_2.velocity = L6_2
    L6_2 = A0_2.track
    if L6_2 then
      A0_2.track_target = L3_2
    end
    A0_2.source = L3_2
  else
    L4_2 = L1_2
    L5_2 = A0_2
    L4_2(L5_2)
  end
  ::lbl_52::
end

L4_1.terminate = L5_1
L5_1 = 70

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = math
  L2_2 = L2_2.huge
  L3_2 = math
  L3_2 = L3_2.huge
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = nil
  L3_2 = A0_2.skill
  L3_2 = L3_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.get_heroes_list
  L5_2 = A0_2.skill
  L6_2 = L5_2
  L5_2 = L5_2.target_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.source
    if L8_2 == L9_2 then
    else
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if L9_2 then
      else
        L9_2 = A0_2.affect_times
        L9_2 = L9_2[L8_2]
        if not L9_2 then
          L9_2 = 0
        end
        L10_2 = L1_2[1]
        if L9_2 > L10_2 then
        else
          L10_2 = L2_1.calc_distance_linear
          L11_2 = L8_2.position
          L12_2 = A0_2.source
          L12_2 = L12_2.position
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = L5_1
          L10_2 = L10_2 - L11_2
          L11_2 = L1_2[2]
          if L10_2 > L11_2 then
          else
            L11_2 = A0_2.skill
            L11_2 = L11_2.min_range
            if L10_2 > L11_2 then
              L11_2 = A0_2.skill
              L11_2 = L11_2.max_range
              if L10_2 < L11_2 then
                L2_2 = L8_2
                L11_2 = {}
                L12_2 = L9_2
                L13_2 = L10_2
                L11_2[1] = L12_2
                L11_2[2] = L13_2
                L1_2 = L11_2
              end
            end
          end
        end
      end
    end
  end
  return L2_2
end

L4_1.find_next_target = L6_1
return L4_1
