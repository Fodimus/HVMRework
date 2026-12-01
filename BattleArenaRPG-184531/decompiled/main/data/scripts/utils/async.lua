local L0_1, L1_1
L0_1 = {}
L1_1 = wait_property
if not L1_1 then
  function L1_1(A0_2, A1_2, A2_2)
    local L3_2
    
    while true do
      L3_2 = A0_2[A1_2]
      if L3_2 == A2_2 then
        break
      end
      L3_2 = coroutine
      L3_2 = L3_2.yield
      L3_2()
    end
  end
  
  L0_1.wait_property = L1_1
  
  function L1_1()
    local L0_2, L1_2
    L0_2 = {}
    
    function L1_2(A0_3)
      local L1_3
      A0_3._emmited = true
    end
    
    L0_2.Emmit = L1_2
    
    function L1_2(A0_3)
      local L1_3
      A0_3._emmited = false
    end
    
    L0_2.Reset = L1_2
    
    function L1_2(A0_3)
      local L1_3
      while true do
        L1_3 = A0_3._emmited
        if L1_3 then
          break
        end
        L1_3 = coroutine
        L1_3 = L1_3.yield
        L1_3()
      end
    end
    
    L0_2.Wait = L1_2
    
    function L1_2(A0_3)
      local L1_3
      L1_3 = A0_3._emmited
      return L1_3
    end
    
    L0_2.IsEmmited = L1_2
    return L0_2
  end
  
  L0_1.create_signal = L1_1
  
  function L1_1(A0_2, A1_2, A2_2, ...)
    local L3_2, L4_2, L5_2, L6_2
    L3_2 = table
    L3_2 = L3_2.pack
    L4_2, L5_2, L6_2 = ...
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.AddThread
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L1_3 = A1_2
      L0_3(L1_3)
      L0_3 = A2_2
      L1_3 = table
      L1_3 = L1_3.unpack
      L2_3 = L3_2
      L1_3, L2_3 = L1_3(L2_3)
      L0_3(L1_3, L2_3)
    end
    
    L4_2(L5_2, L6_2)
  end
  
  L0_1.call_delayed = L1_1
  
  function L1_1(A0_2, A1_2)
    local L2_2, L3_2
    if A1_2 then
      L2_2 = Sandbox
      L2_2 = L2_2.LuaThread
      
      function L3_2()
        local L0_3, L1_3, L2_3
        while true do
          L0_3 = A1_2
          L1_3 = L0_3
          L0_3 = L0_3.update
          L2_3 = coroutine
          L2_3 = L2_3.yield
          L2_3 = L2_3()
          L0_3 = L0_3(L1_3, L2_3)
          if L0_3 then
            break
          end
        end
      end
      
      L2_2 = L2_2(L3_2)
      if L2_2 then
        goto lbl_13
      end
    end
    L2_2 = Sandbox
    L2_2 = L2_2.LuaThread
    
    function L3_2()
      local L0_3, L1_3
      while true do
        L0_3 = A0_2
        L1_3 = coroutine
        L1_3 = L1_3.yield
        L1_3 = L1_3()
        L0_3 = L0_3(L1_3)
        if L0_3 then
          break
        end
      end
    end
    
    L2_2 = L2_2(L3_2)
    ::lbl_13::
    return L2_2
  end
  
  L0_1.create_update_thread = L1_1
else
  L1_1 = wait_property
  L0_1.wait_property = L1_1
  
  function L1_1(A0_2, A1_2, A2_2, ...)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L4_2 = A0_2
    L3_2 = A0_2.AddThread
    L5_2 = Sandbox
    L5_2 = L5_2.LuaDelayedCall
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = ...
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  
  L0_1.call_delayed = L1_1
  
  function L1_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = Sandbox
    L2_2 = L2_2.LuaCallThread
    L3_2 = A0_2
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  
  L0_1.create_update_thread = L1_1
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A2_2
    L1_3 = L0_3
    L0_3 = L0_3.Emmit
    L0_3(L1_3)
  end
  
  A0_2[A1_2] = L3_2
end

L0_1.connect = L1_1
return L0_1
