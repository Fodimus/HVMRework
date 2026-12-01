local L0_157739 = require, "utils.common"
local L0_157739, L1_157740 = L0_157739("utils.common"), "utils.common"
L1_157740 = require
local L1_157740, L2_157741 = L1_157740("model.battle.projectile"), "model.battle.projectile"
L2_157741 = require
L2_157741 = L2_157741("model.isometric_battle.engine")
local L3_157742 = L0_157739.class, L1_157740
local L3_157742, L4_157743 = L3_157742(L1_157740), L1_157740

function L4_157743(A0_157744, A1_157745)
  L3_157742.baseclass.baseclass._init(A0_157744)
  A0_157744.skill = A1_157745
  A0_157744.self_camp = A1_157745.unit.self_camp
  local L2_157746, L3_157747 = A1_157745:affected_camp(), A1_157745
  A0_157744.affect_camp = L2_157746
  L2_157746 = {}
  A0_157744.affect_times = L2_157746
  A0_157744.jumps = 0
  A0_157744.distance = 0
  A0_157744.duration = 0
  L2_157746 = A1_157745.def
  L3_157747 = A1_157745.unit
  A0_157744.max_distance = L0_157739.iif(L2_157746.tile_distance == 0, math.huge, L2_157746.tile_distance)
  local L4_157748, L5_157749 = A1_157745:get_launch_point()
  A0_157744.height = L5_157749
  A0_157744.position = L4_157748
  L4_157748 = L2_157746.tile_gravity
  A0_157744.tile_gravity = L4_157748
  L4_157748 = {
    L5_157749,
    L2_157746.tile_speed_z
  }
  L5_157749 = L2_157746.tile_speed_xy
  L5_157749 = nil
  if A1_157745.target then
    L5_157749 = L2_157741.vec_sub(A1_157745.target.position, A0_157744.position)
  else
    L5_157749 = L2_157741.vec_sub({
      L3_157747.position[1] * L3_157747.direction + A1_157745.def.max_range,
      L3_157747.position[2]
    }, A0_157744.position)
  end
  A0_157744.velocity = L2_157741.vec_mult(L2_157741.vec_normalize(L5_157749), L4_157748[1])
  A0_157744:calc_z_speed(A1_157745, A1_157745.target)
  local L9_157753 = A0_157744.calc_z_speed
  L9_157753 = {
    A0_157744.position[1],
    A0_157744.position[2]
  }
  A0_157744.prev_position = L9_157753
  L9_157753 = A1_157745.target
  if L9_157753 then
    L9_157753 = A0_157744.enable_track
    local L7_157751 = A0_157744, A1_157745.target
    L9_157753(L7_157751, A1_157745.target)
    local L8_157752 = A1_157745.target
  end
end

L3_157742._init = L4_157743

function L4_157743(A0_157754, A1_157755)
  local L2_157756
  L2_157756 = A0_157754.track_target
  local L6_157760, L7_157761
  repeat
    if L2_157756 then
      L7_157761 = L2_157756
      L6_157760 = L2_157756.is_alive
      L6_157760 = L6_157760(L7_157761)
      if L6_157760 then
        goto lbl_13
      end
      A0_157754.track_target = nil
      break -- pseudo-goto
    end
    L7_157761 = A0_157754
    L6_157760 = A0_157754.terminate
    L6_157760(L7_157761)
    return
  until true
  ::lbl_13::
  L6_157760 = {
    L7_157761,
    A0_157754.position[2]
  }
  L7_157761 = A0_157754.position
  L7_157761 = L7_157761[1]
  A0_157754.prev_position = L6_157760
  L6_157760 = L3_157742.baseclass
  L6_157760 = L6_157760.baseclass
  L6_157760 = L6_157760.update
  L7_157761 = A0_157754
  L6_157760(L7_157761, A1_157755)
  local L5_157759 = A1_157755
  L6_157760 = A0_157754.skill
  L6_157760 = L6_157760.def
  L7_157761 = A0_157754.height
  L5_157759 = A0_157754.z_speed
  L5_157759 = L5_157759 * A1_157755
  L7_157761 = L7_157761 + L5_157759
  L5_157759 = A0_157754.tile_gravity
  L5_157759 = L5_157759 * A1_157755
  L5_157759 = L5_157759 * A1_157755
  L5_157759 = L5_157759 / 2
  L7_157761 = L7_157761 + L5_157759
  A0_157754.height = L7_157761
  L7_157761 = A0_157754.z_speed
  L5_157759 = A0_157754.tile_gravity
  L5_157759 = L5_157759 * A1_157755
  L7_157761 = L7_157761 + L5_157759
  A0_157754.z_speed = L7_157761
  L7_157761 = A0_157754.distance
  L5_157759 = L6_157760.tile_speed_xy
  L5_157759 = L5_157759 * A1_157755
  L7_157761 = L7_157761 + L5_157759
  A0_157754.distance = L7_157761
  L7_157761 = A0_157754.height
  L5_157759 = L6_157760.tile_height
  if L5_157759 == 0 or L7_157761 < L5_157759 then
    if not A0_157754:collide_check(L2_157756) then
    elseif L6_157760.tile_piercing and A0_157754.skill.unit.direction == A0_157754.direction then
    elseif 1.1 > A0_157754:collide_check(L2_157756) then
    end
    if L2_157756 then
      local L13_157767 = A0_157754.skill.unit.battle, 1.1, L2_157756, L6_157760.tile_piercing, A0_157754:collide_check(L2_157756), A0_157754:hit(L2_157756)
      local L12_157766 = 1.1, L2_157756, L6_157760.tile_piercing, A0_157754:collide_check(L2_157756), A0_157754:terminate()
    end
  end
  L12_157766 = A0_157754.skill
  L12_157766 = L12_157766.def
  L12_157766 = L12_157766.aoe_origin
  if not A0_157754.terminated and L7_157761 <= 0 and L12_157766 and L12_157766 ~= "" then
    A0_157754:take_effect_at_position()
    A0_157754:terminate()
  end
  if not A0_157754.terminated and (A0_157754:is_out_of_stage_dir(L13_157767.stage_rect) or L7_157761 < 0 or A0_157754.distance > A0_157754.max_distance) then
    A0_157754:terminate()
  end
end

L3_157742.update = L4_157743

function L4_157743(A0_157768, A1_157769)
  local L2_157770, L3_157771, L4_157772, L5_157773, L6_157774, L7_157775, L8_157776
  L2_157770 = A1_157769.radius
  L3_157771 = A1_157769.position
  L3_157771 = L3_157771[1]
  L4_157772 = A1_157769.prev_position
  L4_157772 = L4_157772[1]
  L5_157773 = A0_157768.position
  L5_157773 = L5_157773[1]
  L5_157773 = L5_157773 - L3_157771
  L6_157774 = A0_157768.prev_position
  L6_157774 = L6_157774[1]
  L6_157774 = L6_157774 - L4_157772
  if 0 < L5_157773 and 0 < L6_157774 then
    L5_157773 = L5_157773 - L2_157770
    L6_157774 = L6_157774 - L2_157770
  elseif L5_157773 < 0 and L6_157774 < 0 then
    L5_157773 = L5_157773 + L2_157770
    L6_157774 = L6_157774 + L2_157770
  end
  L7_157775 = -L6_157774
  L8_157776 = L5_157773 - L6_157774
  L7_157775 = L7_157775 / L8_157776
  if L7_157775 < 0 or 1 < L7_157775 then
    L8_157776 = false
    return L8_157776
  end
  return L7_157775
end

L3_157742.collide_check = L4_157743
return L3_157742
