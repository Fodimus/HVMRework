local L0_193209, L3_193212 = require, "utils.common"
L0_193209 = L0_193209(L3_193212)
L3_193212 = require
L3_193212 = L3_193212("utils.time")
local L2_193211 = L0_193209.class()

function L2_193211._init(A0_193213, A1_193214, A2_193215, A3_193216)
  local L4_193217
  A0_193213._data = A1_193214
  A0_193213._config = A2_193215
  L4_193217 = A3_193216 or 0
  A0_193213._tz = L4_193217
end

function L2_193211.get_timeout(A0_193218, A1_193219)
  local L2_193220, L3_193221
  L2_193220 = A0_193218._config
  L2_193220 = L2_193220[A1_193219]
  if not L2_193220 then
    L2_193220 = A0_193218._config
    L3_193221 = A0_193218._config
    L3_193221 = #L3_193221
    L2_193220 = L2_193220[L3_193221]
    L2_193220 = L2_193220 or 1
  end
  return L2_193220
end

function L2_193211.check(A0_193222, A1_193223)
  local L2_193224
  L2_193224 = A0_193222._data
  local L2_193224, L3_193225 = L2_193224.last, nil
  L2_193224 = L2_193224 or 0
  L3_193225 = L1_193210.day_of_time_at
  local L4_193226 = A1_193223, A0_193222._tz
  L3_193225 = L3_193225(L4_193226, A0_193222._tz)
  L4_193226 = L3_193225 - L2_193224
  log.debug("check at", L3_193225, L4_193226)
  if L4_193226 <= 0 then
    return false
  end
  local L5_193227 = A0_193222.get_timeout, A0_193222, A0_193222._data
  L5_193227 = L5_193227(A0_193222, A0_193222._data.count or 1)
  local L6_193228 = log.debug, "timeout:"
  local L7_193229 = "timeout:", L5_193227
  L6_193228(L7_193229, L5_193227)
  local L8_193230 = L5_193227
  L6_193228 = L4_193226 >= L5_193227
  return L6_193228
end

function L2_193211.use(A0_193231, A1_193232)
  local L2_193233 = L1_193210.day_of_time_at, A1_193232
  local L3_193234 = A1_193232, A0_193231._tz
  local L2_193233, L4_193235 = L2_193233(L3_193234, A0_193231._tz), A0_193231._tz
  L3_193234 = A0_193231._data
  L3_193234.last = L2_193233
  L3_193234 = A0_193231._data
  L4_193235 = A0_193231._data
  L4_193235 = L4_193235.count
  L4_193235 = L4_193235 or 0
  L4_193235 = L4_193235 + 1
  L3_193234.count = L4_193235
end

return L2_193211
