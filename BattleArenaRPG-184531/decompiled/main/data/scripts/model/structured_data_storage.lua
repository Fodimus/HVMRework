local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_table"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2 or nil
  if A1_2 then
    L4_2 = A1_2.data_storage
  end
  A0_2._ds = L4_2
  A0_2._ctx = A1_2
  A0_2._readonly = A2_2
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "DataStorage:_init"
  L6_2 = A0_2
  L7_2 = A0_2._readonly
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L1_1.loadTable
  L5_2 = A3_2
  L6_2 = {}
  L7_2 = {}
  L8_2 = L0_1.extend_list
  L7_2.extend_list = L8_2
  L8_2 = ipairs
  L7_2.ipairs = L8_2
  L8_2 = table
  L7_2.table = L8_2
  L8_2 = require
  L9_2 = "model.constants"
  L8_2 = L8_2(L9_2)
  L7_2.Constants = L8_2
  L8_2 = require
  L7_2.require = L8_2
  L6_2.__index = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._defs = L4_2
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.create_accessor1
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    A0_2[L8_2] = L10_2
  end
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  A0_2._ds = A1_2
end

L3_1.set_ds = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._readonly
  return L1_2
end

L3_1.is_readonly = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  return L1_2(L2_2)
end

L3_1.server_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.emmit_event
  if not L2_2 then
    return
  end
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.emmit_event
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.emmit_event = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.exec_time
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L3_1.get_command_exec_time = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  return L1_2
end

L3_1.get_context = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2._ds
  L5_2 = L4_2
  L4_2 = L4_2.remove_key
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L3_1.remove_key = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._slave
  if L3_2 then
    L3_2 = A0_2._slave
    L3_2 = L3_2[A1_2]
    L4_2 = L3_2 or L4_2
    if L3_2 then
      L4_2 = rawget
      L5_2 = L3_2
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
    end
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.update_class
      L5_2(L6_2)
    end
  end
end

L3_1.slave_update_class = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 then
    return A0_2
  end
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  if A0_2 == "number" then
    function L1_2(A0_3)
      local L1_3, L2_3
      
      L1_3 = A0_2
      L2_3 = A0_3
      L1_3 = L1_3(L2_3)
      L1_3 = A0_3 or L1_3
      if L1_3 ~= "number" or not A0_3 then
        L1_3 = error
        L2_3 = "number expected"
        L1_3 = L1_3(L2_3)
      end
      return L1_3
    end
    
    return L1_2
  elseif A0_2 == "integer" then
    function L1_2(A0_3)
      local L1_3, L2_3
      
      L1_3 = A0_2
      L2_3 = A0_3
      L1_3 = L1_3(L2_3)
      L1_3 = A0_3 or L1_3
      if L1_3 ~= "number" or not A0_3 then
        L1_3 = error
        L2_3 = "integer expected"
        L1_3 = L1_3(L2_3)
      end
      return L1_3
    end
    
    return L1_2
  elseif A0_2 == "string" then
    function L1_2(A0_3)
      local L1_3, L2_3
      
      L1_3 = A0_2
      L2_3 = A0_3
      L1_3 = L1_3(L2_3)
      L1_3 = A0_3 or L1_3
      if L1_3 ~= "string" or not A0_3 then
        L1_3 = error
        L2_3 = "string expected"
        L1_3 = L1_3(L2_3)
      end
      return L1_3
    end
    
    return L1_2
  else
    L1_2 = error
    L2_2 = "unexpected key type: "
    L3_2 = tostring
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = "by_"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  L3_2 = A0_2.spec
  L3_2 = L3_2.field_by_name
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L4_2 = L3_2.iskey
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = error
  L5_2 = "defs "
  L6_2 = A0_2.name
  L7_2 = " dnt constaint key fied "
  L8_2 = A1_2
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2(L5_2)
  ::lbl_19::
  L4_2 = L3_2.type
  if L4_2 ~= "integer" then
    L4_2 = L3_2.type
    if L4_2 ~= "number" then
      goto lbl_28
    end
  end
  L4_2 = tonumber
  ::lbl_28::
  if not L4_2 then
    L4_2 = tostring
  end
  L5_2 = assert
  L6_2 = A0_2[L2_2]
  L5_2 = L5_2(L6_2)
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = L4_2
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L1_3 = L5_2[L1_3]
    return L1_3
  end
  
  L7_2 = L5_1
  L8_2 = L3_2.type
  L7_2, L8_2 = L7_2(L8_2)
  return L6_2, L7_2, L8_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  L6_2 = nil
  L7_2 = A2_2.key_def
  if L7_2 then
    L7_2 = A2_2.key_def
    L3_2 = L2_1[L7_2]
    if not L3_2 then
      L7_2 = error
      L8_2 = "unknown key_def "
      L9_2 = A2_2.key_def
      L8_2 = L8_2 .. L9_2
      L7_2(L8_2)
    end
    L7_2 = L6_1
    L8_2 = L3_2
    L9_2 = A2_2.key
    if not L9_2 then
      L9_2 = "id"
    end
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    L6_2 = L8_2
    L5_2 = L7_2
  else
    L7_2 = A2_2.key_type
    if L7_2 then
      L7_2 = L5_1
      L8_2 = A2_2.key_type
      L7_2 = L7_2(L8_2)
      L6_2 = L7_2
    end
  end
  L7_2 = A2_2.struct
  if L7_2 then
    L7_2 = A2_2.struct
    L8_2 = A2_2.key_def
    L7_2.key_def = L8_2
    L7_2 = A2_2.struct
    L8_2 = A2_2.key
    L7_2.key = L8_2
    L7_2 = A2_2.struct
    L7_2.check_key = L6_2
    L7_2 = A2_2.struct
    L7_2.get_def = L5_2
  end
  L7_2 = A2_2.class
  if L7_2 then
    L7_2 = require
    L8_2 = A2_2.class
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_53
    end
  end
  L7_2 = {}
  ::lbl_53::
  L8_2 = {}
  L8_2.name = A1_2
  L9_2 = A2_2.extra_fields
  L8_2.extra_fields = L9_2
  A0_2[A1_2] = L8_2
  L9_2 = setmetatable
  L10_2 = L8_2
  L11_2 = {}
  
  function L12_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A2_2.class
    if L2_3 and A1_3 == "root" then
      L2_3 = A0_2
      return L2_3
    end
    L2_3 = L7_2[A1_3]
    if L2_3 then
      L2_3 = L7_2[A1_3]
      return L2_3
    end
    L2_3 = A2_2.extra_fields
    if L2_3 then
      L2_3 = A2_2.extra_fields
      L2_3 = L2_3[A1_3]
      if L2_3 then
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.create_accessor2
        L4_3 = A1_2
        L5_3 = A1_3
        L6_3 = A2_2.extra_fields
        L6_3 = L6_3[A1_3]
        return L2_3(L3_3, L4_3, L5_3, L6_3)
      end
    end
    if A1_3 == "clear" then
      L2_3 = A0_2._readonly
      if L2_3 then
        L2_3 = error
        L3_3 = "readonly storage "
        L4_3 = A1_2
        L3_3 = L3_3 .. L4_3
        L2_3(L3_3)
      end
      
      function L2_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_2._ds
        L1_4 = L0_4
        L0_4 = L0_4.remove_key
        L2_4 = A1_2
        L0_4(L1_4, L2_4)
      end
      
      return L2_3
    end
    L2_3 = A2_2.list
    if L2_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.create_list_acessor2
      L4_3 = A1_2
      L5_3 = A1_3
      L6_3 = A2_2.list
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
      if L2_3 then
        goto lbl_57
      end
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.create_struct_acessor2
    L4_3 = A1_2
    L5_3 = A1_3
    L6_3 = A2_2.struct
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    ::lbl_57::
    L3_3 = rawset
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = L2_3
    L3_3(L4_3, L5_3, L6_3)
    return L2_3
  end
  
  L11_2.__index = L12_2
  
  function L12_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = error
    L3_3 = "write top level object "
    L4_3 = A1_2
    L5_3 = "/"
    L6_3 = A1_3
    L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3
    L2_3(L3_3)
  end
  
  L11_2.__newindex = L12_2
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L4_1
    L1_3 = A0_2._ds
    L2_3 = L1_3
    L1_3 = L1_3.get_key
    L3_3 = A1_2
    L4_3 = nil
    L5_3 = -1
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    if not L1_3 then
      L1_3 = {}
    end
    L2_3 = L5_2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = #L0_3
    return L1_3
  end
  
  L11_2.__len = L12_2
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L4_1
    L1_3 = A0_2._ds
    L2_3 = L1_3
    L1_3 = L1_3.get_key
    L3_3 = A1_2
    L4_3 = nil
    L5_3 = -1
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    if not L1_3 then
      L1_3 = {}
    end
    L2_3 = L5_2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = 1
    
    function L2_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4
      L0_4 = L1_3
      L0_4 = L0_3[L0_4]
      L1_4 = L1_3
      L1_4 = L1_4 + 1
      L1_3 = L1_4
      L1_4 = L0_4
      L2_4 = L0_4 or L2_4
      if L0_4 then
        L2_4 = A0_2
        L3_4 = L2_4
        L2_4 = L2_4.create_struct_acessor2
        L4_4 = A1_2
        L5_4 = L0_4
        L6_4 = A2_2.struct
        L2_4 = L2_4(L3_4, L4_4, L5_4, L6_4)
      end
      return L1_4, L2_4
    end
    
    L3_3 = L2_3
    L4_3 = L0_3
    L5_3 = nil
    return L3_3, L4_3, L5_3
  end
  
  L11_2.__pairs = L12_2
  return L9_2(L10_2, L11_2)
end

L3_1.create_map_acessor = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2.class
  if L3_2 then
    L3_2 = require
    L4_2 = A2_2.class
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_10
    end
  end
  L3_2 = {}
  ::lbl_10::
  L4_2 = {}
  L4_2.name = A1_2
  L5_2 = A2_2.extra_fields
  L4_2.extra_fields = L5_2
  L5_2 = setmetatable
  L6_2 = L4_2
  L7_2 = {}
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A2_2.class
    if L2_3 and A1_3 == "root" then
      L2_3 = A0_2
      return L2_3
    end
    L2_3 = L3_2[A1_3]
    if L2_3 then
      L2_3 = L3_2[A1_3]
      return L2_3
    end
    L2_3 = A2_2.extra_fields
    if L2_3 then
      L2_3 = A2_2.extra_fields
      L2_3 = L2_3[A1_3]
      if L2_3 then
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.create_accessor2
        L4_3 = A1_2
        L5_3 = A1_3
        L6_3 = A2_2.extra_fields
        L6_3 = L6_3[A1_3]
        return L2_3(L3_3, L4_3, L5_3, L6_3)
      end
    end
    if A1_3 == "clear" then
      L2_3 = A0_2._readonly
      if L2_3 then
        L2_3 = error
        L3_3 = "readonly storage "
        L4_3 = A1_2
        L3_3 = L3_3 .. L4_3
        L2_3(L3_3)
      end
      
      function L2_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_2._ds
        L1_4 = L0_4
        L0_4 = L0_4.remove_key
        L2_4 = A1_2
        L0_4(L1_4, L2_4)
      end
      
      return L2_3
    end
    L2_3 = type
    L3_3 = A1_3
    L2_3 = L2_3(L3_3)
    if L2_3 == "number" then
      L2_3 = A2_2.max_len
      if not L2_3 then
        goto lbl_58
      end
      L2_3 = A2_2.max_len
      if not (A1_3 > L2_3) then
        goto lbl_58
      end
    end
    L2_3 = error
    L3_3 = "invalid list idx "
    L4_3 = tostring
    L5_3 = A1_3
    L4_3 = L4_3(L5_3)
    L3_3 = L3_3 .. L4_3
    L2_3(L3_3)
    ::lbl_58::
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.create_struct_acessor2
    L4_3 = A1_2
    L5_3 = tostring
    L6_3 = A1_3
    L5_3 = L5_3(L6_3)
    L6_3 = A2_2.struct
    return L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L7_2.__index = L8_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = error
    L3_3 = "write top level object "
    L4_3 = A1_2
    L5_3 = "/"
    L6_3 = A1_3
    L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3
    L2_3(L3_3)
  end
  
  L7_2.__newindex = L8_2
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = 0
    
    function L1_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4
      L0_4 = L0_3
      L0_4 = L0_4 + 1
      L0_3 = L0_4
      L0_4 = L0_3
      L1_4 = A2_2.max_len
      if L0_4 > L1_4 then
        L0_4 = nil
        return L0_4
      end
      L0_4 = L0_3
      L1_4 = A0_2
      L2_4 = L1_4
      L1_4 = L1_4.create_struct_acessor2
      L3_4 = A1_2
      L4_4 = tostring
      L5_4 = L0_3
      L4_4 = L4_4(L5_4)
      L5_4 = A2_2.struct
      L1_4, L2_4, L3_4, L4_4, L5_4 = L1_4(L2_4, L3_4, L4_4, L5_4)
      return L0_4, L1_4, L2_4, L3_4, L4_4, L5_4
    end
    
    L2_3 = L1_3
    L3_3 = {}
    L4_3 = L0_3
    return L2_3, L3_3, L4_3
  end
  
  L7_2.__ipairs = L8_2
  return L5_2(L6_2, L7_2)
end

L3_1.create_list_acessor = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2.type
  if L3_2 == "struct" then
    L3_2 = {}
    A0_2[A1_2] = L3_2
    L4_2 = pairs
    L5_2 = A2_2.fields
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.create_accessor2
      L11_2 = A1_2
      L12_2 = L7_2
      L13_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L3_2[L7_2] = L9_2
    end
    L4_2 = {}
    L4_2.root = A0_2
    L5_2 = A2_2.class
    if L5_2 then
      L5_2 = setmetatable
      L6_2 = L4_2
      L7_2 = {}
      L8_2 = require
      L9_2 = A2_2.class
      L8_2 = L8_2(L9_2)
      L7_2.__index = L8_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2 = L5_2
    end
    L5_2 = setmetatable
    L6_2 = L3_2
    L7_2 = {}
    L7_2.__index = L4_2
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3
      L2_3 = error
      L3_3 = "write top level object "
      L4_3 = A1_2
      L5_3 = "/"
      L6_3 = A1_3
      L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3
      L2_3(L3_3)
    end
    
    L7_2.__newindex = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L4_2._init
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2._init
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
    return L5_2
  else
    L3_2 = A2_2.type
    if L3_2 == "map" then
      L4_2 = A0_2
      L3_2 = A0_2.create_map_acessor
      L5_2 = A1_2
      L6_2 = A2_2
      return L3_2(L4_2, L5_2, L6_2)
    else
      L3_2 = A2_2.type
      if L3_2 == "list" then
        L4_2 = A0_2
        L3_2 = A0_2.create_list_acessor
        L5_2 = A1_2
        L6_2 = A2_2
        return L3_2(L4_2, L5_2, L6_2)
      else
        L3_2 = A2_2.type
        if L3_2 == "extmap" then
          L3_2 = setmetatable
          L4_2 = {}
          L4_2.extmap_name = A1_2
          L5_2 = {}
          
          function L6_2(A0_3, A1_3)
            local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
            if not A1_3 then
              L2_3 = error
              L3_3 = "access nil key for "
              L4_3 = A1_2
              L3_3 = L3_3 .. L4_3
              L2_3(L3_3)
            end
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.create_map_acessor
            L4_3 = A1_2
            L5_3 = "_"
            L6_3 = tostring
            L7_3 = A1_3
            L6_3 = L6_3(L7_3)
            L4_3 = L4_3 .. L5_3 .. L6_3
            L5_3 = A2_2
            return L2_3(L3_3, L4_3, L5_3)
          end
          
          L5_2.__index = L6_2
          
          function L6_2(A0_3, A1_3)
            local L2_3, L3_3, L4_3, L5_3, L6_3
            L2_3 = error
            L3_3 = "write top level object "
            L4_3 = A1_2
            L5_3 = "/"
            L6_3 = A1_3
            L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3
            L2_3(L3_3)
          end
          
          L5_2.__newindex = L6_2
          
          function L6_2(A0_3)
            local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
            L1_3 = A0_2._ds
            L2_3 = L1_3
            L1_3 = L1_3.get_key
            L3_3 = nil
            L4_3 = nil
            L5_3 = -1
            L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
            if not L1_3 then
              L1_3 = {}
            end
            L2_3 = {}
            L3_3 = ipairs
            L4_3 = L1_3
            L3_3, L4_3, L5_3 = L3_3(L4_3)
            for L6_3, L7_3 in L3_3, L4_3, L5_3 do
              L8_3 = string
              L8_3 = L8_3.match
              L9_3 = L7_3
              L10_3 = "^"
              L11_3 = A1_2
              L12_3 = "_(.+)$"
              L10_3 = L10_3 .. L11_3 .. L12_3
              L8_3 = L8_3(L9_3, L10_3)
              if L8_3 then
                L9_3 = table
                L9_3 = L9_3.insert
                L10_3 = L2_3
                L11_3 = L8_3
                L9_3(L10_3, L11_3)
              end
            end
            L3_3 = 1
            
            function L4_3()
              local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4
              L0_4 = L3_3
              L0_4 = L2_3[L0_4]
              L1_4 = L3_3
              L1_4 = L1_4 + 1
              L3_3 = L1_4
              L1_4 = L0_4
              L2_4 = A1_2
              L3_4 = "_"
              L4_4 = tostring
              L5_4 = L0_4
              L4_4 = L4_4(L5_4)
              L2_4 = L2_4 .. L3_4 .. L4_4
              L2_4 = A0_2[L2_4]
              return L1_4, L2_4
            end
            
            L5_3 = L4_3
            L6_3 = L2_3
            L7_3 = nil
            return L5_3, L6_3, L7_3
          end
          
          L5_2.__pairs = L6_2
          return L3_2(L4_2, L5_2)
        else
          L3_2 = error
          L4_2 = "unknown type "
          L5_2 = tostring
          L6_2 = A2_2.type
          L5_2 = L5_2(L6_2)
          L6_2 = " at "
          L7_2 = A1_2
          L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
          L3_2(L4_2)
        end
      end
    end
  end
end

L3_1.create_accessor1 = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2._ds
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.__k1
  L5_2 = A0_2.__k2
  L6_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.root
  L3_2 = L3_2._ds
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = A0_2.__k1
  L6_2 = A0_2.__k2
  L7_2 = A1_2
  L8_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L1_2 = L1_2._ds
  L2_2 = L1_2
  L1_2 = L1_2.remove_key
  L3_2 = A0_2.__k1
  L4_2 = A0_2.__k2
  return L1_2(L2_2, L3_2, L4_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.__keys
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.__def
  L2_2 = L2_2.mask_fields
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.__def
    L3_2 = L3_2.mask_fields
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = string
      L7_2 = L7_2.match
      L8_2 = A1_2
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.__def
  L1_2 = L1_2.class_select
  L1_2 = L1_2.class
  L2_2 = rawset
  L3_2 = A0_2
  L4_2 = "__class"
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = rawset
  L3_2 = A0_2
  L4_2 = "__class"
  L5_2 = assert
  L6_2 = L1_2
  L7_2 = A0_2
  L6_2, L7_2 = L6_2(L7_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.slave_update_class
  L4_2 = A0_2.__k1
  L5_2 = A0_2.__k2
  L2_2(L3_2, L4_2, L5_2)
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = tonumber
  L3_2 = A0_2.__k2
  L2_2 = L2_2(L3_2)
  L1_2.id = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.root
  L3_2 = L3_2._ds
  L4_2 = L3_2
  L3_2 = L3_2.get_key
  L5_2 = A0_2.__k1
  L6_2 = A0_2.__k2
  L7_2 = -1
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L10_1
    L8_2 = A0_2
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = A0_2.root
      L7_2 = L7_2._ds
      L8_2 = L7_2
      L7_2 = L7_2.get
      L9_2 = A0_2.__k1
      L10_2 = A0_2.__k2
      L11_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      if not L7_2 then
        L7_2 = 0
      end
      L1_2[L6_2] = L7_2
    end
  end
  return L1_2
end

L13_1 = {}
L13_1.get = L7_1
L13_1.set = L8_1
L13_1.clear = L9_1
L13_1.is_valid_key = L10_1
L13_1.update_class = L11_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A0_2.__k1
  L3_2 = A0_2.__k2
  if A1_2 == "def" then
    L4_2 = A0_2.__def
    L4_2 = L4_2.get_def
    if L4_2 then
      L4_2 = A0_2.__def
      L4_2 = L4_2.get_def
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L4_2 = error
        L5_2 = "unknown key "
        L6_2 = L3_2
        L5_2 = L5_2 .. L6_2
        L4_2 = L4_2(L5_2)
      end
      L5_2 = rawset
      L6_2 = A0_2
      L7_2 = "def"
      L8_2 = L4_2
      L5_2(L6_2, L7_2, L8_2)
      return L4_2
    end
  end
  L4_2 = L13_1[A1_2]
  if L4_2 then
    L4_2 = L13_1[A1_2]
    return L4_2
  end
  L4_2 = rawget
  L5_2 = A0_2
  L6_2 = "__class"
  L4_2 = L4_2(L5_2, L6_2)
  if A1_2 == "dump" then
    if L4_2 then
      L5_2 = L4_2.dump
      if L5_2 then
        goto lbl_47
      end
    end
    L5_2 = L12_1
    return L5_2
  end
  ::lbl_47::
  L5_2 = L10_1
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2._ds
    L6_2 = L5_2
    L5_2 = L5_2.get
    L7_2 = L2_2
    L8_2 = L3_2
    L9_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    if not L5_2 then
      L5_2 = 0
    end
    return L5_2
  end
  if L4_2 then
    L5_2 = L4_2[A1_2]
    if L5_2 then
      L5_2 = L4_2[A1_2]
      return L5_2
    end
  end
  L5_2 = error
  L6_2 = "access unknown key "
  L7_2 = L2_2
  L8_2 = "/"
  L9_2 = L3_2
  L10_2 = "/"
  L11_2 = A1_2
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  L5_2(L6_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.root
  L3_2 = L3_2._readonly
  if L3_2 then
    L3_2 = error
    L4_2 = "readonly storage "
    L5_2 = tostring
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    L6_2 = " "
    L7_2 = A0_2.__k1
    L8_2 = "/"
    L9_2 = A0_2.__k2
    L10_2 = "/"
    L11_2 = A1_2
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
    L3_2(L4_2)
  end
  L3_2 = L10_1
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2._ds
    L4_2 = L3_2
    L3_2 = L3_2.set
    L5_2 = A0_2.__k1
    L6_2 = A0_2.__k2
    L7_2 = A1_2
    L8_2 = A2_2
    return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  L3_2 = error
  L4_2 = "access unknown key "
  L5_2 = A0_2.__k1
  L6_2 = "/"
  L7_2 = A0_2.__k2
  L8_2 = "/"
  L9_2 = A1_2
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L3_2(L4_2)
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L15_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.__def
  L3_2 = L3_2.class_select
  L3_2 = L3_2.field
  if L3_2 == A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_class
    L3_2(L4_2)
  end
end

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L1_2 = L1_2._ds
  L2_2 = L1_2
  L1_2 = L1_2.get_key
  L3_2 = A0_2.__k1
  L4_2 = A0_2.__k2
  L5_2 = -1
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L10_1
    L9_2 = A0_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = A0_2.root
      L8_2 = L8_2._ds
      L9_2 = L8_2
      L8_2 = L8_2.get
      L10_2 = A0_2.__k1
      L11_2 = A0_2.__k2
      L12_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      if not L8_2 then
        L8_2 = 0
      end
      L2_2[L7_2] = L8_2
    end
  end
  L3_2 = pairs
  L4_2 = L2_2
  return L3_2(L4_2)
end

L18_1 = {}
L18_1.__index = L14_1
L18_1.__newindex = L15_1
L18_1.__pairs = L17_1
L19_1 = {}
L19_1.__index = L14_1
L19_1.__newindex = L16_1
L19_1.__pairs = L17_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 then
    L4_2 = error
    L5_2 = "invalid k1"
    L4_2(L5_2)
  end
  if not A2_2 then
    L4_2 = error
    L5_2 = "invalid k2 for "
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
  end
  L4_2 = A3_2._fieldstet
  if not L4_2 then
    L5_2 = {}
    L4_2 = L5_2
    L5_2 = ipairs
    L6_2 = A3_2.fields
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L4_2[L9_2] = true
    end
    A3_2._fieldstet = L4_2
  end
  L5_2 = A3_2.class
  L6_2 = type
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  if L6_2 == "string" then
    L6_2 = require
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    A3_2.class = L6_2
    L5_2 = A3_2.class
  else
    L6_2 = type
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    if L6_2 == "function" then
      L6_2 = A3_2.class
      L7_2 = A2_2
      L6_2 = L6_2(L7_2)
      L5_2 = L6_2
    end
  end
  L6_2 = {}
  L6_2.root = A0_2
  L7_2 = A0_2[A1_2]
  L6_2.parent = L7_2
  L7_2 = A3_2.key
  if not L7_2 then
    L7_2 = "id"
  end
  L8_2 = A3_2.key_def
  if L8_2 then
    L8_2 = tonumber
    L9_2 = A2_2
    L8_2 = L8_2(L9_2)
  end
  L6_2[L7_2] = L8_2
  L7_2 = A3_2.key_def
  L7_2 = not L7_2 and L7_2
  L6_2.key = L7_2
  L6_2.__class = L5_2
  L6_2.__k1 = A1_2
  L6_2.__k2 = A2_2
  L6_2.__def = A3_2
  L6_2.__keys = L4_2
  L7_2 = nil
  L8_2 = A3_2.class_select
  if L8_2 then
    L8_2 = setmetatable
    L9_2 = L6_2
    L10_2 = L19_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L8_2
    L9_2 = L7_2
    L8_2 = L7_2.update_class
    L8_2(L9_2)
  else
    L8_2 = setmetatable
    L9_2 = L6_2
    L10_2 = L18_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L8_2
  end
  return L7_2
end

L3_1.create_struct_acessor2 = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L1_2 = L1_2._ds
  L2_2 = L1_2
  L1_2 = L1_2.remove_key
  L3_2 = A0_2.__k1
  L4_2 = A0_2.__k2
  L1_2(L2_2, L3_2, L4_2)
end

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = A0_2.root
  L2_2 = L2_2._ds
  L3_2 = L2_2
  L2_2 = L2_2.get_key
  L4_2 = A0_2.__k1
  L5_2 = A0_2.__k2
  L6_2 = -1
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = tonumber
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = A0_2.root
    L9_2 = L9_2._ds
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = A0_2.__k1
    L12_2 = A0_2.__k2
    L13_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    if not L9_2 then
      L9_2 = 0
    end
    L1_2[L8_2] = L9_2
  end
  return L1_2
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    L2_2 = A0_2.root
    L2_2 = L2_2._ds
    L3_2 = L2_2
    L2_2 = L2_2.get
    L4_2 = A0_2.__k1
    L5_2 = A0_2.__k2
    L6_2 = tostring
    L7_2 = A1_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    if not L2_2 then
      L2_2 = 0
    end
    return L2_2
  end
  L2_2 = A0_2.__def
  L2_2 = L2_2.class
  if A1_2 == "type_name" then
    L3_2 = A0_2.__k1
    return L3_2
  end
  if A1_2 == "key" then
    L3_2 = A0_2.__def
    L3_2 = L3_2.key_def
    if not L3_2 then
      L3_2 = A0_2.__k2
      return L3_2
    end
  end
  if L2_2 then
    L3_2 = L2_2[A1_2]
    if L3_2 then
      L3_2 = L2_2[A1_2]
      return L3_2
    end
  end
  if A1_2 == "root" then
    L3_2 = A0_2.root
    return L3_2
  end
  if A1_2 == "dump" then
    L3_2 = L21_1
    return L3_2
  end
  if A1_2 == "clear" then
    L3_2 = A0_2.root
    L3_2 = L3_2._readonly
    if L3_2 then
      L3_2 = error
      L4_2 = "readonly storage "
      L5_2 = A0_2.__k1
      L6_2 = "/"
      L7_2 = A0_2.__k2
      L8_2 = "/"
      L9_2 = A1_2
      L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
      L3_2(L4_2)
    end
    L3_2 = L20_1
    return L3_2
  end
  if A1_2 == "set" then
    L3_2 = A0_2._readonly
    if L3_2 then
      L3_2 = error
      L4_2 = "readonly storage "
      L5_2 = A0_2.__k1
      L6_2 = "/"
      L7_2 = A0_2.__k2
      L8_2 = "/"
      L9_2 = A1_2
      L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
      L3_2(L4_2)
    end
    L3_2 = L20_1
    L4_2 = A0_2
    L3_2(L4_2)
    
    function L3_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      L2_3 = ipairs
      L3_3 = A1_3
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = A0_2.root
        L7_3 = L7_3._ds
        L8_3 = L7_3
        L7_3 = L7_3.set
        L9_3 = A0_2.__k1
        L10_3 = A0_2.__k2
        L11_3 = L5_3
        L12_3 = L6_3
        L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
      end
    end
    
    return L3_2
  end
  L3_2 = error
  L4_2 = "access out of bound key "
  L5_2 = A0_2.__k1
  L6_2 = "/"
  L7_2 = A0_2.__k2
  L8_2 = "/"
  L9_2 = A1_2
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L3_2(L4_2)
end

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.root
  L3_2 = L3_2._readonly
  if L3_2 then
    L3_2 = error
    L4_2 = "readonly storage "
    L5_2 = A0_2.__k1
    L6_2 = "/"
    L7_2 = A0_2.__k2
    L8_2 = "/"
    L9_2 = A1_2
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    L3_2(L4_2)
  end
  L3_2 = type
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 ~= "number" then
    L3_2 = error
    L4_2 = "invalid list index "
    L5_2 = A0_2.__k1
    L6_2 = "/"
    L7_2 = A0_2.__k2
    L8_2 = "/"
    L9_2 = A1_2
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    L3_2(L4_2)
  end
  L3_2 = tonumber
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.__def
  L5_2 = L4_2.max_len
  if L5_2 then
    L5_2 = L4_2.max_len
    if A1_2 > L5_2 then
      L5_2 = error
      L6_2 = "too big list index "
      L7_2 = A0_2.__k1
      L8_2 = "/"
      L9_2 = A0_2.__k2
      L10_2 = "/"
      L11_2 = A1_2
      L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
      L5_2(L6_2)
    end
  end
  L5_2 = A0_2.root
  L5_2 = L5_2._ds
  L6_2 = L5_2
  L5_2 = L5_2.set
  L7_2 = A0_2.__k1
  L8_2 = A0_2.__k2
  L9_2 = tostring
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L10_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = L21_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  return L2_2
end

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L21_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  return L2_2(L3_2)
end

L26_1 = {}
L26_1.__index = L22_1
L26_1.__newindex = L23_1
L26_1.__len = L24_1
L26_1.__ipairs = L25_1

function L27_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = type
  L5_2 = A3_2.class
  L4_2 = L4_2(L5_2)
  if L4_2 == "string" then
    L4_2 = require
    L5_2 = A3_2.class
    L4_2 = L4_2(L5_2)
    A3_2.class = L4_2
  end
  L4_2 = setmetatable
  L5_2 = {}
  L5_2.root = A0_2
  L5_2.__k1 = A1_2
  L5_2.__k2 = A2_2
  L5_2.__def = A3_2
  L6_2 = L26_1
  return L4_2(L5_2, L6_2)
end

L3_1.create_list_acessor2 = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L2_2 = L2_2._ds
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.__k1
  L5_2 = A0_2.__k2
  L6_2 = tostring
  L7_2 = A1_2
  L6_2, L7_2 = L6_2(L7_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.root
  L3_2 = L3_2._readonly
  if L3_2 then
    L3_2 = error
    L4_2 = "readonly storage "
    L5_2 = tostring
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    L6_2 = " "
    L7_2 = A0_2.__k1
    L8_2 = "/"
    L9_2 = A0_2.__k2
    L10_2 = "/"
    L11_2 = A1_2
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
    L3_2(L4_2)
  end
  L3_2 = A0_2.root
  L3_2 = L3_2._ds
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = A0_2.__k1
  L6_2 = A0_2.__k2
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L1_2 = L1_2._ds
  L2_2 = L1_2
  L1_2 = L1_2.get_key
  L3_2 = A0_2.__k1
  L4_2 = A0_2.__k2
  L5_2 = -1
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = 1
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L2_2
    L0_3 = L1_2[L0_3]
    L1_3 = L2_2
    L1_3 = L1_3 + 1
    L2_2 = L1_3
    L1_3 = L0_3
    L2_3 = A0_2.root
    L2_3 = L2_3._ds
    L3_3 = L2_3
    L2_3 = L2_3.get
    L4_3 = A0_2.__k1
    L5_3 = A0_2.__k2
    L6_3 = L0_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L2_3 = 0
    end
    return L1_3, L2_3
  end
  
  L4_2 = L3_2
  L5_2 = L1_2
  L6_2 = nil
  return L4_2, L5_2, L6_2
end

L30_1 = {}
L30_1.__index = L27_1
L30_1.__newindex = L28_1
L30_1.__pairs = L29_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = rawget
  L3_2 = A0_2
  L4_2 = "__get_def"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.__get_def
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      goto lbl_25
    end
  end
  L2_2 = A0_2.root
  L2_2 = L2_2._ds
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.__k1
  L5_2 = A0_2.__k2
  L6_2 = tostring
  L7_2 = A1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  if not L2_2 then
    L2_2 = 0
  end
  do return L2_2 end
  ::lbl_25::
  L2_2 = error
  L3_2 = "access unknown key "
  L4_2 = A0_2.__k1
  L5_2 = "/"
  L6_2 = A0_2.__k2
  L7_2 = "/"
  L8_2 = A1_2
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
  L2_2(L3_2)
end

function L32_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.root
  L3_2 = L3_2._readonly
  if L3_2 then
    L3_2 = error
    L4_2 = "readonly storage "
    L5_2 = tostring
    L6_2 = A0_2.root
    L5_2 = L5_2(L6_2)
    L6_2 = " "
    L7_2 = A0_2.__k1
    L8_2 = "/"
    L9_2 = A0_2.__k2
    L10_2 = "/"
    L11_2 = A1_2
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
    L3_2(L4_2)
  end
  L3_2 = rawget
  L4_2 = A0_2
  L5_2 = "__get_def"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.__get_def
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      goto lbl_40
    end
  end
  L3_2 = A0_2.root
  L3_2 = L3_2._ds
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = A0_2.__k1
  L6_2 = A0_2.__k2
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  do return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2) end
  ::lbl_40::
  L3_2 = error
  L4_2 = "access unknown key "
  L5_2 = A0_2.__k1
  L6_2 = "/"
  L7_2 = A0_2.__k2
  L8_2 = "/"
  L9_2 = A1_2
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L3_2(L4_2)
end

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1
  L2_2 = A0_2.root
  L2_2 = L2_2._ds
  L3_2 = L2_2
  L2_2 = L2_2.get_key
  L4_2 = A0_2.__k1
  L5_2 = A0_2.__k2
  L6_2 = -1
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = rawget
  L4_2 = A0_2
  L5_2 = "__get_def"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = 1
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L2_2
    L0_3 = L1_2[L0_3]
    L1_3 = L2_2
    L1_3 = L1_3 + 1
    L2_2 = L1_3
    L1_3 = L0_3
    L2_3 = A0_2.root
    L2_3 = L2_3._ds
    L3_3 = L2_3
    L2_3 = L2_3.get
    L4_3 = A0_2.__k1
    L5_3 = A0_2.__k2
    L6_3 = L0_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L2_3 = 0
    end
    return L1_3, L2_3
  end
  
  L4_2 = L3_2
  L5_2 = L1_2
  L6_2 = nil
  return L4_2, L5_2, L6_2
end

L34_1 = {}
L34_1.__index = L31_1
L34_1.__newindex = L32_1
L34_1.__pairs = L33_1

function L35_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A3_2.type
  if L4_2 == "struct" then
    L5_2 = A0_2
    L4_2 = A0_2.create_struct_acessor2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    return L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L4_2 = A3_2.type
    if L4_2 == "list" then
      L5_2 = A0_2
      L4_2 = A0_2.create_list_acessor2
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      return L4_2(L5_2, L6_2, L7_2, L8_2)
    else
      L4_2 = A3_2.type
      if L4_2 == "set" then
        L4_2 = setmetatable
        L5_2 = {}
        L5_2.root = A0_2
        L5_2.__k1 = A1_2
        L5_2.__k2 = A2_2
        L6_2 = L30_1
        return L4_2(L5_2, L6_2)
      else
        L4_2 = A3_2.type
        if L4_2 == "map" then
          L4_2 = nil
          L5_2 = nil
          L6_2 = nil
          L7_2 = A3_2.key_def
          if L7_2 then
            L7_2 = A3_2.key_def
            L4_2 = L2_1[L7_2]
            if not L4_2 then
              L7_2 = error
              L8_2 = "unknown key_def "
              L9_2 = A3_2.key_def
              L8_2 = L8_2 .. L9_2
              L7_2(L8_2)
            end
            L7_2 = L6_1
            L8_2 = L4_2
            L9_2 = A3_2.key
            if not L9_2 then
              L9_2 = "id"
            end
            L7_2 = L7_2(L8_2, L9_2)
            L6_2 = L7_2
          end
          L7_2 = setmetatable
          L8_2 = {}
          L8_2.root = A0_2
          L8_2.__def = A3_2
          L8_2.__get_def = L6_2
          L8_2.__k1 = A1_2
          L8_2.__k2 = A2_2
          L9_2 = L34_1
          return L7_2(L8_2, L9_2)
        else
          L4_2 = error
          L5_2 = "unknown type "
          L6_2 = tostring
          L7_2 = A3_2.type
          L6_2 = L6_2(L7_2)
          L7_2 = " at "
          L8_2 = A1_2
          L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
          L4_2(L5_2)
        end
      end
    end
  end
end

L3_1.create_accessor2 = L35_1

function L35_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2._ds
  L6_2 = L5_2
  L5_2 = L5_2.subtract
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L3_1.subtract = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tostring
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.gsub
  L3_2 = "(,)"
  L4_2 = "#{comma}"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = L1_2
  L1_2 = L1_2.gsub
  L3_2 = "(/)"
  L4_2 = "#{slash}"
  return L1_2(L2_2, L3_2, L4_2)
end

L3_1.encode_string = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tostring
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.gsub
  L3_2 = "(#{comma})"
  L4_2 = ","
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = L1_2
  L1_2 = L1_2.gsub
  L3_2 = "(#{slash})"
  L4_2 = "/"
  return L1_2(L2_2, L3_2, L4_2)
end

L3_1.decode_string = L35_1
return L3_1
