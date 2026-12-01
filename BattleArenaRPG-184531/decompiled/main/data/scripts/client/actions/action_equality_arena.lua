local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_manager"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = require
L6_1 = "client.actions.action_base"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "equality_arena"
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_1
    L5_2 = L4_2
    L4_2 = L4_2.present
    L6_2 = "EqualityArenaScene"
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.last_finished_season
    if L4_2 then
      L4_2 = L3_2.last_finished_season
      L4_2 = L4_2.id
      L5_2 = require
      L6_2 = "window.equality_arena.finished_season_top"
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2
      L7_2 = L4_2
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2.season_def
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.show
        L7_2(L8_2)
      end
    end
  end
end

L4_1.on_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.has_pass
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = "gold"
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = "common"
  ::lbl_19::
  L6_2 = "eq_arena/icon_"
  L7_2 = L5_2
  L8_2 = ".nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L1_2.icon = L6_2
  return L1_2
end

L4_1.get = L5_1
return L4_1
