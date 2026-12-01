local L0_295017 = require, "utils.common"
local L0_295017, L1_295018 = L0_295017("utils.common"), "utils.common"
L1_295018 = require
local L1_295018, L2_295019 = L1_295018("client.utils"), "client.utils"
L2_295019 = require
local L2_295019, L3_295020 = L2_295019("ui.notification_popup"), "ui.notification_popup"
L3_295020 = require
local L3_295020, L4_295021 = L3_295020("client.context"), "client.context"
L4_295021 = require
local L4_295021, L5_295022 = L4_295021("model.defs"), "model.defs"
L5_295022 = require
local L5_295022, L6_295023 = L5_295022("ui.actions"), "ui.actions"
L6_295023 = require
L6_295023 = L6_295023("window.rune.rune_popup")
local L7_295024 = L0_295017.class, L6_295023
local L7_295024, L8_295025 = L7_295024(L6_295023), L6_295023

function L8_295025(A0_295026, A1_295027)
  A0_295026.is_pressed = nil
  local L5_295031, L6_295032, L7_295033 = A0_295026.root, nil, nil
  L6_295032 = L5_295031
  L5_295031 = L5_295031.findWidget
  L7_295033 = "deuse"
  L5_295031 = L5_295031(L6_295032, L7_295033)
  L6_295032 = A1_295027.def
  L6_295032 = L6_295032.quality
  L7_295033 = L4_295021.titans_runes_deuse
  L7_295033 = L7_295033.by_id
  L7_295033 = L7_295033[L6_295032]
  L7_295033 = L7_295033.price
  local L9_295035 = L3_295020.instance.model.user.resources.gems, L7_295033 > L3_295020.instance.model.user.resources.gems and L1_295018.colors.insufficient or "", L0_295017.format, {
    TRSTR["rune.deuse"]
  }, TRSTR["rune.deuse"], L7_295033 > L3_295020.instance.model.user.resources.gems and L1_295018.colors.insufficient or ""
  local L11_295037 = L7_295033 > L3_295020.instance.model.user.resources.gems and L1_295018.colors.insufficient or "", L0_295017.format, {
    TRSTR["rune.deuse"]
  }, TRSTR["rune.deuse"], L7_295033 > L3_295020.instance.model.user.resources.gems and L1_295018.colors.insufficient or "", L7_295033, "#ffffff"
  local L12_295038 = L0_295017.format, {
    TRSTR["rune.deuse"]
  }, TRSTR["rune.deuse"], L7_295033 > L3_295020.instance.model.user.resources.gems and L1_295018.colors.insufficient or "", L7_295033, "#ffffff", TRSTR
  local L13_295039 = {
    TRSTR["rune.deuse"]
  }, TRSTR["rune.deuse"], (L7_295033 > L3_295020.instance.model.user.resources.gems and L1_295018.colors.insufficient or "") .. L7_295033 .. "#ffffff" .. TRSTR.icon_gems
  L13_295039.price = (L7_295033 > L3_295020.instance.model.user.resources.gems and L1_295018.colors.insufficient or "") .. L7_295033 .. "#ffffff" .. TRSTR.icon_gems
  L12_295038 = L12_295038(L13_295039)
  L5_295031.caption = L12_295038
end

L7_295024.set_deuse_bnt = L8_295025

function L8_295025(A0_295040, A1_295041, A2_295042, A3_295043, A4_295044)
  local L5_295045 = A0_295040.root.findWidget, A0_295040.root, "title"
  L5_295045 = L5_295045(A0_295040.root, "title")
  local L6_295046 = A0_295040.root.findWidget, A0_295040.root, "description"
  L6_295046 = L6_295046(A0_295040.root, "description")
  local L7_295047 = A0_295040.root.findWidget, A0_295040.root, "deuse"
  L7_295047 = L7_295047(A0_295040.root, "deuse")
  L5_295045.caption = L1_295018.get_titans_rune_name(A1_295041.id)
  L6_295046.caption = A2_295042
  A0_295040:set_deuse_bnt(A1_295041)
  local L10_295050 = A0_295040.set_deuse_bnt
  L10_295050 = L7_295047.eventMouseButtonPressed
  local L9_295049 = L7_295047, function()
    local L1_295051 = A0_295040.on_deuse_click, A0_295040, A1_295041
    local L2_295052 = A0_295040, A1_295041, A3_295043
    local L3_295053 = A1_295041, A3_295043, A4_295044
    L1_295051(L2_295052, L3_295053, A3_295043, A4_295044)
    local L4_295054 = A3_295043
  end
  L10_295050(L9_295049, function()
    local L1_295051 = A0_295040.on_deuse_click, A0_295040, A1_295041
    local L2_295052 = A0_295040, A1_295041, A3_295043
    local L3_295053 = A1_295041, A3_295043, A4_295044
    L1_295051(L2_295052, L3_295053, A3_295043, A4_295044)
    local L4_295054 = A3_295043
  end)
end

L7_295024.update_info = L8_295025

function L8_295025(A0_295055, A1_295056, A2_295057, A3_295058)
  local L6_295061 = log.debug
  L6_295061("on_deuse_click")
  local L5_295060 = "on_deuse_click"
  L6_295061 = A1_295056.def
  L6_295061 = L6_295061.quality
  L5_295060 = L4_295021.titans_runes_deuse
  L5_295060 = L5_295060.by_id
  L5_295060 = L5_295060[L6_295061]
  L5_295060 = L5_295060.price
  if L5_295060 > L3_295020.instance.model.user.resources.gems then
  elseif not A0_295055.is_pressed then
    A0_295055.is_pressed = true
    local L9_295064 = L3_295020.instance.model.user.resources.gems, A0_295055.window.deuse_rune, A0_295055.window, A2_295057, A3_295058
    A0_295055.window:deuse_rune(A2_295057, A3_295058)
    local L10_295065 = A0_295055.window.deuse_rune
    L10_295065 = A0_295055.root
    L10_295065 = L10_295065.hide
    L10_295065(L10_295065)
  end
end

L7_295024.on_deuse_click = L8_295025
return L7_295024
