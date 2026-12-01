local L0_83778, L4_83782 = require, "utils.common"
L0_83778 = L0_83778(L4_83782)
L4_83782 = require
local L4_83782, L2_83780 = L4_83782("client.context"), "client.context"
L2_83780 = require
local L2_83780, L3_83781 = L2_83780("ui.scene_manager"), "ui.scene_manager"
L3_83781 = L0_83778.class
local L5_83783 = require("client.actions.action_with_btn")
L3_83781 = L3_83781(L5_83783, require("client.actions.action_with_btn"))
L3_83781.main_btn_layout = "ui/main/action_icon.layout"
L3_83781.priority = 11

function L5_83783(A0_83784)
  local L2_83785 = L3_83781.baseclass._init, A0_83784, "he_hero_packs"
  L2_83785(A0_83784, "he_hero_packs")
  local L3_83786 = A0_83784
end

L3_83781._init = L5_83783

function L5_83783(A0_83787)
  local L1_83788 = A0_83787:get()
  local L2_83789 = L1_83788.active
  if L1_83788.active then
    L2_83789 = require
    L2_83789 = L2_83789("window.actions.hero_event.season_packs")
    local L3_83790 = L2_83789()
    L3_83790:show()
    local L4_83791, L5_83792 = L3_83790.show, L3_83790
  end
end

L3_83781.on_click = L5_83783

function L5_83783(A0_83793)
  local L1_83794, L2_83795, L3_83796, L4_83797, L5_83798
  L1_83794 = {}
  L2_83795 = A0_83793._name
  L1_83794.name = L2_83795
  L1_83794.icon = ""
  L2_83795 = {}
  L2_83795.window = ""
  L3_83796 = L1_83794.icon
  L2_83795.icon = L3_83796
  L3_83796 = L1_83779.instance
  L4_83797 = L3_83796.hero_event
  L5_83798 = L4_83797
  L4_83797 = L4_83797.get_action_info
  L4_83797 = L4_83797(L5_83798, L3_83796:server_time())
  L1_83794.def = L2_83795
  L5_83798 = L4_83797.active
  if L5_83798 then
    L5_83798 = L4_83797.active
    L1_83794.active = L5_83798
    L5_83798 = L4_83797.start_at
    L1_83794.start_at = L5_83798
    L5_83798 = L4_83797.end_at
    L1_83794.end_at = L5_83798
    L5_83798 = L4_83797.current_season
    L1_83794.current_season = L5_83798
    L5_83798 = L4_83797.current_season
    L5_83798 = L5_83798.hero_def
    local L6_83799 = "avatar/", L5_83798.name
    local L7_83800 = L5_83798.name, ".jpg"
    local L6_83799, L8_83801 = L6_83799 .. L7_83800 .. ".jpg", ".jpg"
    L1_83794.icon = L6_83799
  end
  return L1_83794
end

L3_83781.get = L5_83783

function L5_83783(A0_83802)
  if L2_83780.current_scene and L2_83780.current_scene.name == "HeroEventScene" then
    local L1_83803, L2_83804 = A0_83802:get(), A0_83802
    L2_83804 = L1_83803.active
    return L2_83804
  end
end

L3_83781.need_show_btn = L5_83783
return L3_83781
