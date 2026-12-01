local L0_75021 = require, "utils.common"
local L0_75021, L1_75022 = L0_75021("utils.common"), "utils.common"
L1_75022 = require
L1_75022 = L1_75022("ui.modal_base")
local L2_75023 = L0_75021.class, L1_75022
local L2_75023, L3_75024 = L2_75023(L1_75022), L1_75022
L2_75023.name = "mechanics_closed"

function L3_75024(A0_75025, A1_75026, A2_75027)
  local L5_75030 = L2_75023.baseclass._init
  L5_75030(A0_75025)
  local L4_75029 = A0_75025
  A0_75025.layout = "ui/alerts/mechanics_closed.layout"
  L5_75030 = {}
  L5_75030.headquarters = "guild"
  L5_75030.tower = "islands"
  L5_75030.bosses_portal = "island_guardian"
  L5_75030.pvp = "arena"
  L4_75029 = L5_75030[A1_75026]
  L4_75029 = L4_75029 or A1_75026
  A0_75025.area = L4_75029
  A0_75025.level = A2_75027
  L4_75029 = {}
  L4_75029.arena = "pvp"
  L4_75029.timeportal = "island_items"
  L4_75029.trial_portal = "island_resources"
  L4_75029.headquarters = "guild"
  L4_75029.bosses_portal = "island_guardian"
  A0_75025.area_title = L4_75029[A1_75026] or A1_75026
end

L2_75023._init = L3_75024

function L3_75024(A0_75031)
  L2_75023.baseclass.on_show(A0_75031)
  local L1_75032 = "mechanics.", A0_75031.area_title
  local L1_75032, L2_75033 = L1_75032 .. A0_75031.area_title, A0_75031.area_title
  L2_75033 = "alert.mechanics_closed.unlock_when_lvl_format"
  local L3_75034 = "alert.mechanics_closed.header_", A0_75031.area
  local L3_75034, L4_75035 = L3_75034 .. A0_75031.area, A0_75031.area
  L4_75035 = "alert.mechanics_closed.description"
  local L5_75036 = "gamedata/art/mechanics_announce/", A0_75031.area
  L5_75036 = L5_75036 .. A0_75031.area .. ".nxi"
  local L6_75037 = A0_75031.root.findWidget, A0_75031.root, "wnd_caption"
  L6_75037 = L6_75037(A0_75031.root, "wnd_caption")
  L6_75037.caption = L0_75021.format({
    TRSTR[L1_75032]
  })
  local L7_75038 = A0_75031.root.findWidget, A0_75031.root, "unlock_when"
  L7_75038 = L7_75038(A0_75031.root, "unlock_when")
  L7_75038.caption = L0_75021.format({
    TRSTR[L2_75033],
    level = A0_75031.level
  })
  local L8_75039 = A0_75031.root.findWidget, A0_75031.root, "header"
  L8_75039 = L8_75039(A0_75031.root, "header")
  L8_75039.caption = L0_75021.format({
    TRSTR[L3_75034]
  })
  local L9_75040 = A0_75031.root.findWidget, A0_75031.root, "desc"
  L9_75040 = L9_75040(A0_75031.root, "desc")
  L9_75040.caption = L0_75021.format({
    TRSTR[L4_75035]
  })
  local L10_75041 = application.resources.GetDelayedImage, application.resources, L5_75036
  L10_75041 = L10_75041(application.resources, L5_75036)
  local L11_75042, L12_75043 = A0_75031.root.findWidget, A0_75031.root, "image"
  local L11_75042, L13_75044 = L11_75042(L12_75043, "image"), "image"
  L11_75042.image = L10_75041
end

L2_75023.on_show = L3_75024

function L3_75024(A0_75045)
  L2_75023.baseclass.on_close(A0_75045)
  local L2_75046 = L2_75023.baseclass.on_close
end

L2_75023.on_close = L3_75024

function L3_75024(A0_75047, ...)
  A0_75047:close()
end

L2_75023.on_close_MouseButtonClick = L3_75024

function L3_75024(A0_75048)
  A0_75048:close()
end

L2_75023.on_btn_ok_MouseButtonClick = L3_75024
return L2_75023
