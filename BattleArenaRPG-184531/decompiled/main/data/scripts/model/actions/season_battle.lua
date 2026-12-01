local L0_115696, L3_115699 = require, "utils.common"
L0_115696 = L0_115696(L3_115699)
L3_115699 = require
local L3_115699, L2_115698 = L3_115699("model.defs"), "model.defs"
L2_115698 = L0_115696.class
local L4_115700 = require("model.actions.base")
L2_115698 = L2_115698(L4_115700, require("model.actions.base"))
L2_115698.name = "season_battle"

function L4_115700(A0_115701)
  local L1_115702
  L1_115702 = L1_115697.actions
  L1_115702 = L1_115702.by_name
  L1_115702 = L1_115702.season_battle
  return L1_115702
end

L2_115698.get_def = L4_115700

function L4_115700(A0_115703, A1_115704)
  local L2_115705, L6_115709, L7_115710, L8_115711, L9_115712 = A0_115703:get_def(), A0_115703, nil, nil, nil
  L6_115709 = L2_115705.level
  if L6_115709 then
    L6_115709 = L2_115705.level
    if L6_115709 ~= 0 then
      L6_115709 = A0_115703.root
      L6_115709 = L6_115709.user
      L6_115709 = L6_115709.team
      L6_115709 = L6_115709.level
      L7_115710 = L2_115705.level
      if L6_115709 < L7_115710 then
        L6_115709 = {}
        L7_115710 = L2_115705.name
        L6_115709.name = L7_115710
        L6_115709.def = L2_115705
        L6_115709.active = false
        return L6_115709
      end
    end
  end
  L6_115709 = A0_115703.root
  L6_115709 = L6_115709.season_battle
  L7_115710 = L6_115709
  L6_115709 = L6_115709.get_need_week
  L8_115711 = A1_115704
  L6_115709 = L6_115709(L7_115710, L8_115711)
  if not L6_115709 then
    L7_115710 = L1_115697.season_battle_weeks
    L7_115710 = L7_115710.by_id_sorted
    L7_115710 = L7_115710[1]
    L7_115710 = L7_115710.start_at
    L8_115711 = {}
    L9_115712 = L2_115705.name
    L8_115711.name = L9_115712
    L8_115711.def = L2_115705
    L8_115711.mul = 1
    L8_115711.active = false
    L8_115711.start_at = L7_115710
    return L8_115711
  end
  L7_115710 = L6_115709.season
  L8_115711 = L7_115710.first_week
  L8_115711 = L8_115711.start_at
  L9_115712 = nil
  if L1_115697.season_battle_seasons.by_id[L7_115710.id + 1] and L1_115697.season_battle_seasons.by_id[L7_115710.id + 1].first_week then
    L9_115712 = L1_115697.season_battle_seasons.by_id[L7_115710.id + 1].first_week.start_at
  end
  return {
    name = L2_115705.name,
    def = L2_115705,
    mul = L2_115705.mul or 1,
    active = true,
    start_at = L8_115711,
    end_at = L9_115712
  }
end

L2_115698.get_info = L4_115700
return L2_115698
