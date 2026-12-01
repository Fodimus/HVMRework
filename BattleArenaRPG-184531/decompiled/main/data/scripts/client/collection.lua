local L0_88035, L3_88038 = require, "utils.common"
L0_88035 = L0_88035(L3_88038)
L3_88038 = require
L3_88038 = L3_88038("loader.protocol")
local L2_88037 = L0_88035.class()

function L2_88037._init(A0_88039, A1_88040)
  A0_88039._ctx = A1_88040
end

function L2_88037.get_top(A0_88041, A1_88042, A2_88043)
  local L3_88044, L4_88045 = L1_88036.get, L1_88036, "get_collection_top"
  local L5_88046 = "get_collection_top", {
    uid = A0_88041._ctx.user_id,
    season_id = A1_88042,
    league = A2_88043
  }
  L3_88044, L4_88045 = L3_88044(L4_88045, L5_88046, {
    uid = A0_88041._ctx.user_id,
    season_id = A1_88042,
    league = A2_88043
  })
  if L3_88044 then
    L5_88046 = true
    local L6_88047 = json.decode, L3_88044
    local L6_88047, L7_88048 = L6_88047(L3_88044)
    repeat
      do return L5_88046, L6_88047, L7_88048 end
      do break end -- pseudo-goto
      L5_88046 = nil
      L6_88047 = L4_88045
      return L5_88046, L6_88047
    until true
  end
end

return L2_88037
