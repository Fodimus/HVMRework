local L0_155741, L3_155744 = require, "utils.common"
L0_155741 = L0_155741(L3_155744)
L3_155744 = require
L3_155744 = L3_155744("model.isometric_battle.engine")
local L2_155743 = L0_155741.class()

function L2_155743._init(A0_155745, A1_155746, A2_155747)
  A0_155745.activation_timer = 0
  A0_155745.time_to_activation = 1.5
  A0_155745.activation_radius = A2_155747
  A0_155745._entity = A1_155746
  A0_155745.activating = false
end

function L2_155743.start_activation(A0_155748)
  local L1_155749
  L1_155749 = A0_155748._entity
  L1_155749 = L1_155749.available
  if L1_155749 then
    A0_155748.activating = true
    L1_155749 = A0_155748._entity
    L1_155749 = L1_155749.battle
    L1_155749 = L1_155749.time
    A0_155748.activation_timer = L1_155749
    L1_155749 = {}
    L1_155749.name = "timer_start"
    L1_155749.animations = {
      {
        scale = 0.7,
        name = "/images/animations/isometric_timer.nxa",
        z = 10000,
        slot = "effects_bottom"
      }
    }
    if A0_155748._entity.battle.delegate then
      local L2_155750, L3_155751 = A0_155748._entity.battle.delegate.add_effect, A0_155748._entity.battle.delegate, {
        def = L1_155749,
        origin = {
          A0_155748._entity.center_position[1],
          A0_155748._entity.center_position[2] + 60
        }
      }
      local L5_155753 = {
        def = L1_155749,
        origin = {
          A0_155748._entity.center_position[1],
          A0_155748._entity.center_position[2] + 60
        }
      }, {1, 1}, 1
      local L6_155754 = {1, 1}, 1, 1
      local L7_155755 = 1
      L5_155753.scale = L6_155754
      L2_155750 = L2_155750(L3_155751, L5_155753)
      A0_155748.activation_effect = L2_155750
    end
  end
end

function L2_155743.end_activation(A0_155756)
  A0_155756.activation_timer = 0
  A0_155756.activating = false
  if A0_155756.activation_effect then
    A0_155756.activation_effect:destroy()
    local L1_155757, L2_155758 = A0_155756.activation_effect.destroy, A0_155756.activation_effect
  end
end

function L2_155743.can_end_activation(A0_155759, A1_155760)
  local L2_155761
  L2_155761 = A0_155759.activating
  if L2_155761 then
    L2_155761 = A0_155759.activation_radius
    L2_155761 = A1_155760 >= L2_155761
  end
  return L2_155761
end

function L2_155743.can_start_activation(A0_155762, A1_155763)
  local L2_155764
  L2_155764 = A0_155762.activation_radius
  L2_155764 = A0_155762.activating
  L2_155764 = A1_155763 < L2_155764 and not L2_155764
  return L2_155764
end

function L2_155743.update(A0_155765, A1_155766)
  if A0_155765._entity.battle.main_hero then
    if A0_155765._entity.available then
      if A0_155765:can_end_activation((L1_155742.calc_distance_sq(A0_155765._entity.center_position, A0_155765._entity.battle.main_hero.position))) then
      else
        local L5_155770 = L1_155742.calc_distance_sq(A0_155765._entity.center_position, A0_155765._entity.battle.main_hero.position), A0_155765:can_start_activation((L1_155742.calc_distance_sq(A0_155765._entity.center_position, A0_155765._entity.battle.main_hero.position)))
        if A0_155765:can_start_activation((L1_155742.calc_distance_sq(A0_155765._entity.center_position, A0_155765._entity.battle.main_hero.position))) then
          A0_155765:start_activation()
        end
      end
    end
    L5_155770 = A0_155765.activating
    if L5_155770 then
      L5_155770 = A0_155765.activation_timer
      L5_155770 = L5_155770 - A0_155765._entity.battle.time
      if L5_155770 > A0_155765.time_to_activation then
        L5_155770 = A0_155765.interact
        L5_155770(A0_155765, A0_155765._entity.battle.main_hero)
        L5_155770 = A0_155765.end_activation
        L5_155770(A0_155765)
        local L3_155768 = A0_155765
      end
    end
  end
end

function L2_155743.interact(A0_155771, A1_155772)
  if A0_155771._entity then
    local L3_155773 = A0_155771._entity.interact, A0_155771._entity, A1_155772
    L3_155773(A0_155771._entity, A1_155772)
    local L4_155774 = A0_155771._entity
  end
end

return L2_155743
