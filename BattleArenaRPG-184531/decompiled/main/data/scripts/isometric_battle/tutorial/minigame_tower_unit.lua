local L0_100741, L9_100750 = require, "utils.common"
L0_100741 = L0_100741(L9_100750)
L9_100750 = require
local L9_100750, L2_100743 = L9_100750("model.defs"), "model.defs"
L2_100743 = require
local L2_100743, L3_100744 = L2_100743("battle.entity"), "battle.entity"
L3_100744 = require
local L3_100744, L4_100745 = L3_100744("battle.minigame_tower.minigame_tower_unit"), "battle.minigame_tower.minigame_tower_unit"
L4_100745 = require
local L4_100745, L5_100746 = L4_100745("isometric_battle.tutorial.hp_bar"), "isometric_battle.tutorial.hp_bar"
L5_100746 = require
local L5_100746, L6_100747 = L5_100746("utils.animation"), "utils.animation"
L6_100747 = require
L6_100747 = L6_100747("battle.unit")
local L7_100748 = L0_100741.class, L3_100744
local L7_100748, L8_100749 = L7_100748(L3_100744), L3_100744
L8_100749 = Sandbox
L8_100749 = L8_100749.Vector2f

function L7_100748.initialize(A0_100751, A1_100752)
  A0_100751.skeleton = {}
  A0_100751.skelet_name = A1_100752.skelet or A0_100751.def.skelet
  log.debug("=====BSUnit:initialize======", A1_100752.skelet, A0_100751.skelet_name)
  A0_100751.skeleton = A0_100751:load_skeleton(A0_100751.skelet_name)
  A0_100751.skeleton.controller:StartAnimation("Idle", true)
  local L2_100753 = A0_100751.skeleton.controller.Update, A0_100751.skeleton.controller, 0
  L2_100753(A0_100751.skeleton.controller, 0)
  L2_100753 = A0_100751.skeleton
  L2_100753.colors_stack = {}
  A0_100751.dir = 0
  L2_100753 = A0_100751.skeleton
  L2_100753.scale = A0_100751:get_skelet_scale()
  L2_100753 = A0_100751.skeleton
  L2_100753 = L2_100753.transform
  L2_100753.Scale = A0_100751.skeleton.scale
  L2_100753 = A1_100752.scale
  A0_100751.scale = L2_100753
  L2_100753 = A0_100751.pos_transform
  L2_100753.Scale = A0_100751.scale
  L2_100753 = A1_100752.pos
  A0_100751:set_pos(L2_100753, A0_100751.height)
  local L6_100757 = A0_100751.set_pos
  L6_100757 = A0_100751.root
  L6_100757.Order = L2_100753[2]
  L6_100757 = {0, 0}
  A0_100751.velocity = L6_100757
  L6_100757 = L4_100745
  local L4_100755 = A1_100752, A0_100751
  local L6_100757, L5_100756 = L6_100757(L4_100755, A0_100751), A0_100751
  A0_100751.hp_bar = L6_100757
  L6_100757 = A1_100752.is_player
  A0_100751._is_player = L6_100757
end

function L7_100748.update(A0_100758, A1_100759)
  L2_100743.update(A0_100758, A1_100759, A1_100759)
  local L5_100763 = L2_100743.update
  L5_100763 = A0_100758.velocity
  if L5_100763 then
    L5_100763 = A0_100758.velocity
    L5_100763 = L5_100763[1]
    if L5_100763 == 0 then
      L5_100763 = A0_100758.velocity
      L5_100763 = L5_100763[2]
      if L5_100763 == 0 then
        goto lbl_20
      end
    end
    L5_100763 = A0_100758.update_position
    L5_100763(A0_100758, A1_100759)
  end
  ::lbl_20::
  L5_100763 = A0_100758.hp_bar
  if L5_100763 then
    L5_100763 = A0_100758.hp_bar
    L5_100763 = L5_100763.do_update
    L5_100763(L5_100763, A1_100759)
  end
  L5_100763 = battle
  L5_100763 = L5_100763.HeroContainer
  if L5_100763 then
    L5_100763 = A0_100758.object_container
    L5_100763 = L5_100763.Update
    L5_100763(L5_100763, A1_100759)
    L5_100763 = A0_100758.busy_indicator
    if L5_100763 then
      L5_100763 = A0_100758.object_container
      L5_100763 = L5_100763.IsReady
      if L5_100763 then
        L5_100763 = A0_100758.busy_indicator
        L5_100763 = L5_100763.container
        L5_100763 = L5_100763.RemoveFromScene
        L5_100763(L5_100763)
        L5_100763 = A0_100758.busy_indicator
        L5_100763 = L5_100763.controller
        L5_100763 = L5_100763.Clear
        L5_100763(L5_100763)
        L5_100763 = A0_100758.busy_indicator
        L5_100763 = L5_100763.release
        L5_100763(L5_100763)
        local L3_100761 = L5_100763
        A0_100758.busy_indicator = nil
      end
    end
  end
end

function L7_100748.get_hp_pos(A0_100764)
  local L1_100765 = A0_100764.get_slot_pos, A0_100764, "effects_top"
  L1_100765 = L1_100765(A0_100764, "effects_top")
  local L2_100766 = A0_100764:get_unit_scale()
  local L3_100767 = math.max, L1_100765.y
  local L4_100768 = (L1_100765.y + 20) * L2_100766, -106 * L2_100766
  local L3_100767, L5_100769 = L3_100767(L4_100768, -106 * L2_100766), -106 * L2_100766
  L1_100765.y = L3_100767
  L3_100767 = L1_100765.x
  L4_100768 = A0_100764.scale
  L3_100767 = L3_100767 * L4_100768
  L1_100765.x = L3_100767
  L3_100767 = L1_100765.y
  L4_100768 = A0_100764.scale
  L3_100767 = L3_100767 * L4_100768
  L1_100765.y = L3_100767
  return L1_100765
end

return L7_100748
