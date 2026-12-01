local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2)
  local L2_2
  A0_2._name = A1_2
  L2_2 = os
  L2_2 = L2_2.timems
  L2_2 = L2_2()
  A0_2._start = L2_2
end

L1_1._init = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  if 1000 < A0_2 then
    L1_2 = math
    L1_2 = L1_2.floor
    L2_2 = A0_2 / 1000
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2 * 1000
    A0_2 = A0_2 - L2_2
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%ds %dms"
    L4_2 = L1_2
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = A0_2
    L5_2, L6_2 = L5_2(L6_2)
    return L2_2(L3_2, L4_2, L5_2, L6_2)
  else
    L1_2 = string
    L1_2 = L1_2.format
    L2_2 = "%dms"
    L3_2 = math
    L3_2 = L3_2.ceil
    L4_2 = A0_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    return L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  end
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[profiler]"
  L3_2 = A0_2._name
  L4_2 = L2_1
  L5_2 = os
  L5_2 = L5_2.timems
  L5_2 = L5_2()
  L6_2 = A0_2._start
  L5_2 = L5_2 - L6_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
end

L1_1.stop = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = os
  L2_2 = L2_2.timems
  L2_2 = L2_2()
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[profiler]"
  L5_2 = A0_2._name
  L6_2 = A1_2
  L7_2 = L2_1
  L8_2 = A0_2._start
  L8_2 = L2_2 - L8_2
  L7_2, L8_2 = L7_2(L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2._start = L2_2
end

L1_1.dump = L3_1
L3_1 = Application
L3_1 = L3_1[3]
L3_1 = L3_1.InstrumentationMark
if L3_1 then
  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.InstrumentationMarkBegin
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
  
  L1_1.instrumentation_region_begin = L3_1
  
  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.InstrumentationMarkEnd
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
  
  L1_1.instrumentation_region_end = L3_1
  
  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.InstrumentationMark
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
  
  L1_1.instrumentation_point = L3_1
else
  function L3_1(A0_2)
    local L1_2
  end
  
  L1_1.instrumentation_region_begin = L3_1
  
  function L3_1(A0_2)
    local L1_2
  end
  
  L1_1.instrumentation_region_end = L3_1
  
  function L3_1(A0_2)
    local L1_2
  end
  
  L1_1.instrumentation_point = L3_1
end
return L1_1
