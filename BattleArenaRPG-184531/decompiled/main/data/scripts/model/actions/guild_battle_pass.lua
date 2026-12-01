local L0_112299, L3_112302 = require, "utils.common"
L0_112299 = L0_112299(L3_112302)
L3_112302 = require
local L3_112302, L2_112301 = L3_112302("model.defs"), "model.defs"
L2_112301 = L0_112299.class
local L4_112303 = require("model.actions.base")
L2_112301 = L2_112301(L4_112303, require("model.actions.base"))
L2_112301.name = "guild_battle_pass"

function L4_112303(A0_112304, A1_112305)
  local L2_112306, L6_112310, L7_112311 = A0_112304:get_def(), A0_112304, nil
  L6_112310 = L2_112306.level
  if L6_112310 then
    L6_112310 = L2_112306.level
    if L6_112310 ~= 0 then
      L6_112310 = A0_112304.root
      L6_112310 = L6_112310.user
      L6_112310 = L6_112310.team
      L6_112310 = L6_112310.level
      L7_112311 = L2_112306.level
      if L6_112310 < L7_112311 then
        L6_112310 = {}
        L7_112311 = L2_112306.name
        L6_112310.name = L7_112311
        L6_112310.def = L2_112306
        L6_112310.active = false
        return L6_112310
      end
    end
  end
  L6_112310 = A0_112304.root
  L6_112310 = L6_112310.guild_battle_pass
  L7_112311 = L6_112310
  L6_112310 = L6_112310.get_active_season
  local L6_112310, L5_112309 = L6_112310(L7_112311, A1_112305), A1_112305
  if not L6_112310 then
    L7_112311 = L1_112300.guild_bp_seasons
    L7_112311 = L7_112311.by_id_sorted
    L7_112311 = L7_112311[1]
    L7_112311 = L7_112311.from
    L5_112309 = {}
    L5_112309.name = L2_112306.name
    L5_112309.def = L2_112306
    L5_112309.mul = 1
    L5_112309.active = false
    L5_112309.start_at = L7_112311
    return L5_112309
  end
  L7_112311 = L6_112310.from
  L5_112309 = L6_112310.to
  return {
    name = L2_112306.name,
    def = L2_112306,
    mul = L2_112306.mul or 1,
    active = true,
    start_at = L7_112311,
    end_at = L5_112309
  }
end

L2_112301.get_info = L4_112303

function L4_112303(A0_112312, A1_112313, A2_112314)
  if A2_112314.guild:is_valid() then
    local L3_112315 = A0_112312.get_info, A0_112312, A1_112313
    L3_112315 = L3_112315(A0_112312, A1_112313)
    if L3_112315.active then
      local L4_112316, L5_112317 = A2_112314.ds.guild_battle_pass.is_active, A2_112314.ds.guild_battle_pass, A1_112313
      local L4_112316, L6_112318 = L4_112316(L5_112317, A1_112313), A1_112313
    end
    return L4_112316
  end
  L3_112315 = false
  return L3_112315
end

L2_112301.is_active = L4_112303
return L2_112301
