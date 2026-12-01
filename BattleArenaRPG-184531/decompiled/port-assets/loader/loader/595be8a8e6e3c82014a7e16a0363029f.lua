local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = {}
L0_1.version = "0.9.0"
L1_1 = {}
L1_1.separator = "&"
L0_1.options = L1_1
L1_1 = {}
L1_1.acap = 674
L1_1.cap = 1026
L1_1.dict = 2628
L1_1.ftp = 21
L1_1.gopher = 70
L1_1.http = 80
L1_1.https = 443
L1_1.iax = 4569
L1_1.icap = 1344
L1_1.imap = 143
L1_1.ipp = 631
L1_1.ldap = 389
L1_1.mtqp = 1038
L1_1.mupdate = 3905
L1_1.news = 2009
L1_1.nfs = 2049
L1_1.nntp = 119
L1_1.rtsp = 554
L1_1.sip = 5060
L1_1.snmp = 161
L1_1.telnet = 23
L1_1.tftp = 69
L1_1.vemmi = 575
L1_1.afs = 1483
L1_1.jms = 5673
L1_1.rsync = 873
L1_1.prospero = 191
L1_1.videotex = 516
L0_1.services = L1_1
L1_1 = {}
L1_1["-"] = true
L1_1._ = true
L1_1["."] = true
L1_1["!"] = true
L1_1["~"] = true
L1_1["*"] = true
L1_1["'"] = true
L1_1["("] = true
L1_1[")"] = true
L1_1[":"] = true
L1_1["@"] = true
L1_1["&"] = true
L1_1["="] = true
L1_1["+"] = true
L1_1["$"] = true
L1_1[","] = true
L1_1[";"] = true

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.gsub
  L3_2 = "+"
  L4_2 = " "
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.gsub
  L4_2 = "%%(%x%x)"
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = string
    L1_3 = L1_3.char
    L2_3 = tonumber
    L3_3 = A0_3
    L4_3 = 16
    L2_3, L3_3, L4_3 = L2_3(L3_3, L4_3)
    return L1_3(L2_3, L3_3, L4_3)
  end
  
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  return L2_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.gsub
  L3_2 = "([^A-Za-z0-9%_%.%-%~])"
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = string
    L1_3 = L1_3.upper
    L2_3 = string
    L2_3 = L2_3.format
    L3_3 = "%%%02x"
    L4_3 = string
    L4_3 = L4_3.byte
    L5_3 = A0_3
    L4_3, L5_3 = L4_3(L5_3)
    L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3, L4_3, L5_3)
    return L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  return L1_2
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.gsub
  L4_2 = "%%20"
  L5_2 = "+"
  return L2_2(L3_2, L4_2, L5_2)
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  
  function L1_2(A0_3)
    local L1_3, L2_3
    L1_3 = L1_1[A0_3]
    if L1_3 then
      return A0_3
    end
    L1_3 = L3_1
    L2_3 = A0_3
    return L1_3(L2_3)
  end
  
  L3_2 = A0_2
  L2_2 = A0_2.gsub
  L4_2 = "([^a-zA-Z0-9])"
  L5_2 = L1_2
  return L2_2(L3_2, L4_2, L5_2)
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = ""
  L2_2 = A0_2.path
  if L2_2 then
    L2_2 = A0_2.path
    L4_2 = L2_2
    L3_2 = L2_2.gsub
    L5_2 = "([^/]+)"
    
    function L6_2(A0_3)
      local L1_3, L2_3
      L1_3 = L5_1
      L2_3 = A0_3
      return L1_3(L2_3)
    end
    
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = L1_2
    L4_2 = tostring
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L1_2 = L3_2 .. L4_2
  end
  L2_2 = A0_2.query
  if L2_2 then
    L2_2 = tostring
    L3_2 = A0_2.query
    L2_2 = L2_2(L3_2)
    if L2_2 ~= "" then
      L3_2 = L1_2
      L4_2 = "?"
      L5_2 = L2_2
      L1_2 = L3_2 .. L4_2 .. L5_2
    end
  end
  L2_2 = A0_2.host
  if L2_2 then
    L2_2 = A0_2.host
    L3_2 = A0_2.port
    if L3_2 then
      L3_2 = A0_2.scheme
      if L3_2 then
        L3_2 = L0_1.services
        L4_2 = A0_2.scheme
        L3_2 = L3_2[L4_2]
        L4_2 = A0_2.port
        if L3_2 ~= L4_2 then
          L3_2 = L2_2
          L4_2 = ":"
          L5_2 = A0_2.port
          L2_2 = L3_2 .. L4_2 .. L5_2
        end
      end
    end
    L3_2 = nil
    L4_2 = A0_2.user
    if L4_2 then
      L4_2 = A0_2.user
      if L4_2 ~= "" then
        L3_2 = A0_2.user
        L4_2 = A0_2.password
        if L4_2 then
          L4_2 = L3_2
          L5_2 = ":"
          L6_2 = A0_2.password
          L3_2 = L4_2 .. L5_2 .. L6_2
        end
      end
    end
    if L3_2 and L3_2 ~= "" then
      L4_2 = L3_2
      L5_2 = "@"
      L6_2 = L2_2
      L2_2 = L4_2 .. L5_2 .. L6_2
    end
    if L2_2 then
      if L1_2 ~= "" then
        L4_2 = "//"
        L5_2 = L2_2
        L6_2 = "/"
        L8_2 = L1_2
        L7_2 = L1_2.gsub
        L9_2 = "^/+"
        L10_2 = ""
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L1_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
      else
        L4_2 = "//"
        L5_2 = L2_2
        L1_2 = L4_2 .. L5_2
      end
    end
  end
  L2_2 = A0_2.scheme
  if L2_2 then
    L2_2 = A0_2.scheme
    L3_2 = ":"
    L4_2 = L1_2
    L1_2 = L2_2 .. L3_2 .. L4_2
  end
  L2_2 = A0_2.fragment
  if L2_2 then
    L2_2 = L1_2
    L3_2 = "#"
    L4_2 = A0_2.fragment
    L1_2 = L2_2 .. L3_2 .. L4_2
  end
  return L1_2
end

L0_1.build = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  if not A1_2 then
    L4_2 = L0_1.options
    L4_2 = L4_2.separator
    A1_2 = L4_2 or A1_2
    if not L4_2 then
      A1_2 = "&"
    end
  end
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = #L4_2
    L9_2 = L9_2 + 1
    L4_2[L9_2] = L8_2
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  L5_2(L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2[L9_2]
    L11_2 = L3_1
    L12_2 = tostring
    L13_2 = L9_2
    L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2)
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    L9_2 = L11_2
    if A2_2 then
      L11_2 = string
      L11_2 = L11_2.format
      L12_2 = "%s[%s]"
      L13_2 = tostring
      L14_2 = A2_2
      L13_2 = L13_2(L14_2)
      L14_2 = tostring
      L15_2 = L9_2
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      L9_2 = L11_2
    end
    L11_2 = type
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 == "table" then
      L11_2 = #L3_2
      L11_2 = L11_2 + 1
      L12_2 = L0_1.buildQuery
      L13_2 = L10_2
      L14_2 = A1_2
      L15_2 = L9_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L3_2[L11_2] = L12_2
    else
      L11_2 = L4_1
      L12_2 = tostring
      L13_2 = L10_2
      L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      if L11_2 ~= "" then
        L12_2 = #L3_2
        L12_2 = L12_2 + 1
        L13_2 = string
        L13_2 = L13_2.format
        L14_2 = "%s=%s"
        L15_2 = L9_2
        L16_2 = L11_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L3_2[L12_2] = L13_2
      else
        L12_2 = #L3_2
        L12_2 = L12_2 + 1
        L3_2[L12_2] = L9_2
      end
    end
  end
  L5_2 = table
  L5_2 = L5_2.concat
  L6_2 = L3_2
  L7_2 = A1_2
  return L5_2(L6_2, L7_2)
end

L0_1.buildQuery = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if not A1_2 then
    L2_2 = L0_1.options
    L2_2 = L2_2.separator
    A1_2 = L2_2 or A1_2
    if not L2_2 then
      A1_2 = "&"
    end
  end
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.gmatch
  L5_2 = string
  L5_2 = L5_2.format
  L6_2 = "([^%q=]+)(=*[^%q=]*)"
  L7_2 = A1_2
  L8_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_1
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L11_2 = L8_2
    L10_2 = L8_2.gsub
    L12_2 = "%[([^%]]*)%]"
    
    function L13_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = string
      L1_3 = L1_3.find
      L2_3 = A0_3
      L3_3 = "^-?%d+$"
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L1_3 = tonumber
        L2_3 = A0_3
        L1_3 = L1_3(L2_3)
        A0_3 = L1_3
      else
        L1_3 = L2_1
        L2_3 = A0_3
        L1_3 = L1_3(L2_3)
        A0_3 = L1_3
      end
      L1_3 = table
      L1_3 = L1_3.insert
      L2_3 = L9_2
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
      L1_3 = "="
      return L1_3
    end
    
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L8_2 = L10_2
    L11_2 = L8_2
    L10_2 = L8_2.gsub
    L12_2 = "=+.*$"
    L13_2 = ""
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L8_2 = L10_2
    L11_2 = L8_2
    L10_2 = L8_2.gsub
    L12_2 = "%s"
    L13_2 = "_"
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L8_2 = L10_2
    L11_2 = L7_2
    L10_2 = L7_2.gsub
    L12_2 = "^=+"
    L13_2 = ""
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L7_2 = L10_2
    L10_2 = L2_2[L8_2]
    if not L10_2 then
      L10_2 = {}
      L2_2[L8_2] = L10_2
    end
    L10_2 = #L9_2
    if 0 < L10_2 then
      L10_2 = type
      L11_2 = L2_2[L8_2]
      L10_2 = L10_2(L11_2)
      if L10_2 ~= "table" then
        L10_2 = {}
        L2_2[L8_2] = L10_2
    end
    else
      L10_2 = #L9_2
      if L10_2 == 0 then
        L10_2 = type
        L11_2 = L2_2[L8_2]
        L10_2 = L10_2(L11_2)
        if L10_2 == "table" then
          L10_2 = L2_1
          L11_2 = L7_2
          L10_2 = L10_2(L11_2)
          L2_2[L8_2] = L10_2
        end
      end
    end
    L10_2 = L2_2[L8_2]
    L11_2 = ipairs
    L12_2 = L9_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = type
      L17_2 = L10_2
      L16_2 = L16_2(L17_2)
      if L16_2 ~= "table" then
        L16_2 = {}
        L10_2 = L16_2
      end
      if L15_2 == "" then
        L16_2 = #L10_2
        L15_2 = L16_2 + 1
      end
      L16_2 = L10_2[L15_2]
      if not L16_2 then
        L16_2 = {}
        L10_2[L15_2] = L16_2
      end
      L16_2 = #L9_2
      if L14_2 == L16_2 then
        L16_2 = L2_1
        L17_2 = L7_2
        L16_2 = L16_2(L17_2)
        L10_2[L15_2] = L16_2
      end
      L10_2 = L10_2[L15_2]
    end
  end
  L3_2 = setmetatable
  L4_2 = L2_2
  L5_2 = {}
  L6_2 = L0_1.buildQuery
  L5_2.__tostring = L6_2
  L3_2(L4_2, L5_2)
  return L2_2
end

L0_1.parseQuery = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "table" then
    L3_2 = L0_1.buildQuery
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = L0_1.parseQuery
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.query = L3_2
  return L2_2
end

L0_1.setQuery = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.authority = A1_2
  A0_2.port = nil
  A0_2.host = nil
  A0_2.userinfo = nil
  A0_2.user = nil
  A0_2.password = nil
  L3_2 = A1_2
  L2_2 = A1_2.gsub
  L4_2 = "^([^@]*)@"
  
  function L5_2(A0_3)
    local L1_3
    A0_2.userinfo = A0_3
    L1_3 = ""
    return L1_3
  end
  
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A1_2 = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.gsub
  L4_2 = "^%[[^%]]+%]"
  
  function L5_2(A0_3)
    local L1_3
    A0_2.host = A0_3
    L1_3 = ""
    return L1_3
  end
  
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A1_2 = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.gsub
  L4_2 = ":([^:]*)$"
  
  function L5_2(A0_3)
    local L1_3, L2_3
    L1_3 = tonumber
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    A0_2.port = L1_3
    L1_3 = ""
    return L1_3
  end
  
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A1_2 = L2_2
  if A1_2 ~= "" then
    L2_2 = A0_2.host
    if not L2_2 then
      L3_2 = A1_2
      L2_2 = A1_2.lower
      L2_2 = L2_2(L3_2)
      A0_2.host = L2_2
    end
  end
  L2_2 = A0_2.userinfo
  if L2_2 then
    L2_2 = A0_2.userinfo
    L4_2 = L2_2
    L3_2 = L2_2.gsub
    L5_2 = ":([^:]*)$"
    
    function L6_2(A0_3)
      local L1_3
      A0_2.password = A0_3
      L1_3 = ""
      return L1_3
    end
    
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L3_2
    A0_2.user = L2_2
  end
  return A1_2
end

L0_1.setAuthority = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = L0_1.setAuthority
  L3_2 = L1_2
  L4_2 = ""
  L2_2(L3_2, L4_2)
  L2_2 = L0_1.setQuery
  L3_2 = L1_2
  L4_2 = ""
  L2_2(L3_2, L4_2)
  L2_2 = tostring
  L3_2 = A0_2 or L3_2
  if not A0_2 then
    L3_2 = ""
  end
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.gsub
  L5_2 = "#(.*)$"
  
  function L6_2(A0_3)
    local L1_3
    L1_2.fragment = A0_3
    L1_3 = ""
    return L1_3
  end
  
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2 = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.gsub
  L5_2 = "^([%w][%w%+%-%.]*)%:"
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.lower
    L1_3 = L1_3(L2_3)
    L1_2.scheme = L1_3
    L1_3 = ""
    return L1_3
  end
  
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2 = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.gsub
  L5_2 = "%?(.*)"
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L0_1.setQuery
    L2_3 = L1_2
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
    L1_3 = ""
    return L1_3
  end
  
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2 = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.gsub
  L5_2 = "^//([^/]*)"
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L0_1.setAuthority
    L2_3 = L1_2
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
    L1_3 = ""
    return L1_3
  end
  
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2 = L3_2
  L3_2 = L2_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L1_2.path = L3_2
  L3_2 = setmetatable
  L4_2 = L1_2
  L5_2 = {}
  L6_2 = L0_1
  L5_2.__index = L6_2
  L6_2 = L0_1.build
  L5_2.__tostring = L6_2
  L3_2(L4_2, L5_2)
  return L1_2
end

L0_1.parse = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.len
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    L2_2 = ""
    return L2_2
  end
  L2_2 = false
  L3_2 = false
  L4_2 = string
  L4_2 = L4_2.sub
  L5_2 = A0_2
  L6_2 = 1
  L7_2 = 1
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 == "/" then
    L2_2 = true
  end
  L4_2 = string
  L4_2 = L4_2.len
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if 1 < L4_2 or L2_2 == false then
    L4_2 = string
    L4_2 = L4_2.sub
    L5_2 = A0_2
    L6_2 = -1
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 == "/" then
      L3_2 = true
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.gsub
  L6_2 = "[^/]+"
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = table
    L1_3 = L1_3.insert
    L2_3 = L1_2
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 == ".." then
      if 0 < L5_2 then
        L5_2 = L5_2 - 1
      end
    elseif L10_2 ~= "." then
      L5_2 = L5_2 + 1
      L4_2[L5_2] = L10_2
    end
  end
  L6_2 = ""
  L7_2 = #L4_2
  if 0 < L7_2 and 0 < L5_2 then
    L7_2 = table
    L7_2 = L7_2.concat
    L8_2 = L4_2
    L9_2 = "/"
    L10_2 = 1
    L11_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L6_2 = L7_2
  else
    L6_2 = ""
  end
  if L2_2 then
    L7_2 = "/"
    L8_2 = L6_2
    L6_2 = L7_2 .. L8_2
  end
  if L3_2 then
    L7_2 = L6_2
    L8_2 = "/"
    L6_2 = L7_2 .. L8_2
  end
  return L6_2
end

L0_1.removeDotSegments = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = string
  L2_2 = L2_2.sub
  L3_2 = A1_2
  L4_2 = 1
  L5_2 = 1
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 == "/" then
    L2_2 = "/"
    L3_2 = string
    L3_2 = L3_2.gsub
    L4_2 = A1_2
    L5_2 = "^[%./]+"
    L6_2 = ""
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L2_2 .. L3_2
    return L2_2
  end
  L2_2 = A0_2
  if A1_2 ~= "" then
    L3_2 = "/"
    L5_2 = L2_2
    L4_2 = L2_2.gsub
    L6_2 = "[^/]*$"
    L7_2 = ""
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L2_2 = L3_2 .. L4_2
  end
  L3_2 = L2_2
  L4_2 = A1_2
  L2_2 = L3_2 .. L4_2
  L4_2 = L2_2
  L3_2 = L2_2.gsub
  L5_2 = "([^/]*%./)"
  
  function L6_2(A0_3)
    local L1_3
    if A0_3 ~= "./" then
      return A0_3
    else
      L1_3 = ""
      return L1_3
    end
  end
  
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2 = L3_2
  L3_2 = string
  L3_2 = L3_2.gsub
  L4_2 = L2_2
  L5_2 = "/%.$"
  L6_2 = "/"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2 = L3_2
  L3_2 = nil
  while L3_2 ~= L2_2 do
    L3_2 = L2_2
    L4_2 = string
    L4_2 = L4_2.gsub
    L5_2 = L3_2
    L6_2 = "([^/]*/%.%./)"
    
    function L7_2(A0_3)
      local L1_3
      if A0_3 ~= "../../" then
        L1_3 = ""
        return L1_3
      else
        return A0_3
      end
    end
    
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L2_2 = L4_2
  end
  L4_2 = string
  L4_2 = L4_2.gsub
  L5_2 = L2_2
  L6_2 = "([^/]*/%.%.?)$"
  
  function L7_2(A0_3)
    local L1_3
    if A0_3 ~= "../.." then
      L1_3 = ""
      return L1_3
    else
      return A0_3
    end
  end
  
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L2_2 = L4_2
  L4_2 = nil
  while L4_2 ~= L2_2 do
    L4_2 = L2_2
    L5_2 = string
    L5_2 = L5_2.gsub
    L6_2 = L4_2
    L7_2 = "^/?%.%./"
    L8_2 = ""
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L2_2 = L5_2
  end
  L5_2 = "/"
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  return L5_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "string" then
    L2_2 = L0_1.parse
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    A0_2 = L2_2
  end
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "string" then
    L2_2 = L0_1.parse
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    A1_2 = L2_2
  end
  L2_2 = A1_2.scheme
  if L2_2 then
    return A1_2
  else
    L2_2 = A0_2.scheme
    A1_2.scheme = L2_2
    L2_2 = A1_2.authority
    if L2_2 then
      L2_2 = A1_2.authority
      if L2_2 ~= "" then
        goto lbl_59
      end
    end
    L3_2 = A1_2
    L2_2 = A1_2.setAuthority
    L4_2 = A0_2.authority
    L2_2(L3_2, L4_2)
    L2_2 = A1_2.path
    if L2_2 then
      L2_2 = A1_2.path
      if L2_2 ~= "" then
        goto lbl_54
      end
    end
    L2_2 = A0_2.path
    A1_2.path = L2_2
    L2_2 = A1_2.query
    if L2_2 then
      L3_2 = next
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      if L3_2 then
        goto lbl_59
      end
    end
    L3_2 = A0_2.query
    A1_2.query = L3_2
    goto lbl_59
    ::lbl_54::
    L2_2 = L6_1
    L3_2 = A0_2.path
    L4_2 = A1_2.path
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.path = L2_2
    ::lbl_59::
    return A1_2
  end
end

L0_1.resolve = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 == "string" then
    L1_2 = L0_1.parse
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2 = L1_2
  end
  L1_2 = A0_2.path
  if L1_2 then
    L1_2 = A0_2.path
    L2_2 = L6_1
    L3_2 = L1_2
    L4_2 = ""
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
    L2_2 = string
    L2_2 = L2_2.gsub
    L3_2 = L1_2
    L4_2 = "//+"
    L5_2 = "/"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2 = L2_2
    A0_2.path = L1_2
  end
  return A0_2
end

L0_1.normalize = L7_1
return L0_1
