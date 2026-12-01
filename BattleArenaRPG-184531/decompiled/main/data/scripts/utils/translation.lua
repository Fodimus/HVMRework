local L0_194281, L1_194282
L0_194281 = {}

function L1_194282(A0_194283)
  local L1_194284
  L1_194284 = {}
  local L2_194285 = loadfile
  local L7_194290 = "texts/" .. language .. "/" .. A0_194283 .. ".lua"
  L2_194285, L7_194290 = L2_194285(L7_194290, "bt", L1_194284)
  if not L2_194285 then
    local L5_194288 = error, L7_194290, 2
    L5_194288(L7_194290, 2)
    local L6_194289 = L7_194290
  end
  L5_194288 = L2_194285
  L5_194288()
  
  function L5_194288(A0_194291)
    local L1_194292
    L1_194292 = L1_194284[A0_194291]
    local L2_194293
    if L1_194292 == nil then
      L2_194293 = print
      L2_194293(" error, unknown string_id : " .. A0_194291)
      L2_194293 = error
      local L3_194294 = L3_194286, 2
      L2_194293(L3_194294, 2)
      local L4_194295 = 2
    end
    return L1_194292
  end
  
  return L5_194288
end

L0_194281.LoadTranslation = L1_194282
return L0_194281
