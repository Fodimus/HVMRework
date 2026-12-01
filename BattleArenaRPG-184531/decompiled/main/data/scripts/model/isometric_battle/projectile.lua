local L0_156836 = require, "utils.common"
local L0_156836, L1_156837 = L0_156836("utils.common"), "utils.common"
L1_156837 = require
local L1_156837, L2_156838 = L1_156837("model.battle.projectile"), "model.battle.projectile"
L2_156838 = require
local L2_156838, L3_156839 = L2_156838("model.isometric_battle.engine"), "model.isometric_battle.engine"
L3_156839 = require
L3_156839 = L3_156839("model.constants")
local L4_156840 = L0_156836.class, L1_156837
local L4_156840, L5_156841 = L4_156840(L1_156837), L1_156837

function L5_156841(A0_156842, A1_156843)
  L4_156840.baseclass.baseclass._init(A0_156842)
  A0_156842.skill = A1_156843
  A0_156842.self_camp = A1_156843.unit.self_camp
  local L2_156844, L3_156845 = A1_156843:affected_camp(), A1_156843
  A0_156842.affect_camp = L2_156844
  L2_156844 = {}
  A0_156842.affect_times = L2_156844
  A0_156842.jumps = 0
  A0_156842.distance = 0
  A0_156842.duration = 0
  L2_156844 = A1_156843.def
  L3_156845 = A1_156843.unit
  A0_156842.max_distance = L0_156836.iif(L2_156844.tile_distance == 0, math.huge, L2_156844.tile_distance)
  local L4_156846 = A1_156843:get_launch_point()
  A0_156842.height = A1_156843:get_launch_point()
  A0_156842.position = L4_156846
  L4_156846 = L2_156844.tile_gravity
  A0_156842.tile_gravity = L4_156846
  L4_156846 = {
    L2_156844.tile_speed_xy,
    L2_156844.tile_speed_z
  }
  local L5_156847, L6_156848 = A1_156843.unit:get_manual_skill_select_type(), A1_156843.unit
  L6_156848 = nil
  if A1_156843.target then
    L6_156848 = L2_156838.vec_sub(A1_156843.target.position, A0_156842.position)
  else
    L6_156848 = L2_156838.vec_sub({
      L3_156845.position[1] * L3_156845.direction + A1_156843.def.max_range,
      L3_156845.position[2]
    }, A0_156842.position)
  end
  A0_156842.velocity = L2_156838.vec_mult(L2_156838.vec_normalize(L6_156848), L4_156846[1])
  local L7_156849 = A0_156842.calc_z_speed, A0_156842, A1_156843
  L7_156849(A0_156842, A1_156843, A1_156843.target)
  L7_156849 = {
    A0_156842.position[1],
    A0_156842.position[2]
  }
  A0_156842.prev_position = L7_156849
  L7_156849 = L3_156839.skill_target_select_type
  L7_156849 = L7_156849.direction
  L7_156849 = L5_156847 == L7_156849
  if A1_156843.target and A1_156843.target:is_force_target(L3_156845.position) and not L7_156849 then
    local L8_156850, L9_156851 = A0_156842.enable_track, A0_156842, A1_156843.target
    L8_156850(L9_156851, A1_156843.target)
    local L10_156852 = A1_156843.target
  end
end

L4_156840._init = L5_156841

function L5_156841(A0_156853)
  local L1_156854, L2_156855, L3_156856, L4_156857, L5_156858
  L1_156854 = A0_156853.skill
  local L1_156854, L6_156859 = L1_156854.unit, nil
  L1_156854 = L1_156854.battle
  L2_156855 = A0_156853.position
  L3_156856 = L2_156855[1]
  L4_156857 = L2_156855[2]
  L5_156858 = L1_156854.map
  L6_156859 = L2_156838.transform_to_orth
  local L7_156860 = L3_156856, L4_156857
  L6_156859 = L6_156859(L7_156860, L4_156857)
  L7_156860 = L2_156838.orth_to_grid
  L7_156860 = L7_156860(L6_156859)
  local L8_156861 = math.floor, L7_156860[2]
  L8_156861 = L8_156861(L7_156860[2])
  L8_156861 = L8_156861 + 1
  L8_156861 = L5_156858[L8_156861]
  local L9_156862 = math.floor, L7_156860[1]
  local L9_156862, L10_156863 = L9_156862(L7_156860[1]), L7_156860[1]
  L9_156862 = L9_156862 + 1
  L8_156861 = L8_156861[L9_156862]
  L8_156861 = not L5_156858[math.floor(L7_156860[2]) + 1] or not L8_156861
  return L8_156861
end

L4_156840.is_out_of_stage_dir = L5_156841
return L4_156840
