local L0_275055 = require, "utils.common"
local L0_275055, L1_275056 = L0_275055("utils.common"), "utils.common"
L1_275056 = require
local L1_275056, L2_275057 = L1_275056("window.paragon.update_wnd"), "window.paragon.update_wnd"
L2_275057 = require
L2_275057 = L2_275057("model.attribs")
local L3_275058 = L0_275055.class, L1_275056
local L3_275058, L4_275059 = L3_275058(L1_275056), L1_275056
L3_275058.name = "paragon.update_wnd.titan"

function L4_275059(A0_275060, A1_275061, A2_275062)
  local L4_275063 = L3_275058.baseclass._init, A0_275060, A1_275061
  local L5_275064 = A0_275060, A1_275061, A2_275062
  L4_275063(L5_275064, A1_275061, A2_275062)
  local L6_275065 = A1_275061
  A0_275060.layout = "ui/paragon/update_wnd.layout"
end

L3_275058._init = L4_275059

function L4_275059(A0_275066)
  return L2_275057.base_attrib_names
end

L3_275058.get_attribs = L4_275059
return L3_275058
