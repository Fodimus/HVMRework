local L0_228932 = require, "utils.common"
local L0_228932, L1_228933 = L0_228932("utils.common"), "utils.common"
L1_228933 = require
local L1_228933, L2_228934 = L1_228933("window.hero_choose.hero_choose_base_modal"), "window.hero_choose.hero_choose_base_modal"
L2_228934 = require
local L2_228934, L3_228935 = L2_228934("client.context"), "client.context"
L3_228935 = require
L3_228935 = L3_228935("client.utils")
local L4_228936 = L0_228932.class, L1_228933
local L4_228936, L5_228937 = L4_228936(L1_228933), L1_228933
L4_228936.name = "campaign_hero_choose"

function L5_228937(A0_228938, ...)
  local L1_228939, L2_228940, L3_228941
  L1_228939 = L4_228936.baseclass
  L1_228939 = L1_228939._init
  L2_228940 = A0_228938
  L3_228941 = ...
  L1_228939(L2_228940, L3_228941)
  L1_228939 = {L2_228940}
  L2_228940 = {}
  L2_228940.layout = "ui/hero_choose/middle_panel.layout"
  A0_228938.layout_subitems = L1_228939
end

L4_228936._init = L5_228937

function L5_228937(A0_228942)
  local L1_228943
  L1_228943 = L2_228934.instance
  L1_228943 = L1_228943.model
  L1_228943 = L1_228943.heroes
  return L1_228943
end

L4_228936.get_campaign_heroes = L5_228937

function L5_228937(A0_228944)
  A0_228944.enemies = {}
  local L1_228945 = A0_228944:get_campaign_heroes()
  local L2_228946, L3_228947 = A0_228944.create_available_heroes, A0_228944, L1_228945
  L2_228946(L3_228947, L1_228945)
  local L4_228948 = L1_228945
end

L4_228936.fill_heroes_enemies = L5_228937

function L5_228937(A0_228949)
  A0_228949:resize_tabs()
end

L4_228936.setup_window_type = L5_228937
return L4_228936
