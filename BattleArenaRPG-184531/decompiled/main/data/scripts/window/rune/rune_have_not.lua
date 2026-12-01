local L0_281606 = require, "utils.common"
local L0_281606, L1_281607 = L0_281606("utils.common"), "utils.common"
L1_281607 = require
local L1_281607, L2_281608 = L1_281607("ui.modal_base"), "ui.modal_base"
L2_281608 = require
L2_281608 = L2_281608("client.utils")
local L3_281609 = L0_281606.class, L1_281607
local L3_281609, L4_281610 = L3_281609(L1_281607), L1_281607
L3_281609.name = "rune_have_not_modal"

function L4_281610(A0_281611, A1_281612)
  L3_281609.baseclass._init(A0_281611)
  local L3_281613 = L3_281609.baseclass._init
  A0_281611.layout = "ui/rune/rune_have_not.layout"
  L3_281613 = A1_281612.hero_def
  L3_281613 = L3_281613.id
  A0_281611._hero_id = L3_281613
end

L3_281609._init = L4_281610

function L4_281610(A0_281614)
  L3_281609.baseclass.on_show(A0_281614)
  local L6_281620 = A0_281614.root, L0_281606.format, {
    TRSTR["relic.use_for_hero"],
    hero_name = L2_281608.get_hero_name(A0_281614._hero_id)
  }, TRSTR["relic.use_for_hero"], L2_281608.get_hero_name(A0_281614._hero_id)
  L6_281620.caption = L0_281606.format({
    TRSTR["relic.use_for_hero"],
    hero_name = L2_281608.get_hero_name(A0_281614._hero_id)
  })
  L6_281620 = A0_281614.root
  L6_281620 = L6_281620.findWidget
  L6_281620 = L6_281620(L6_281620, "glow")
  L6_281620.image = application.resources:GetDelayedImage("gamedata/art/runes/glow_have_not.nxi")
  L6_281620 = A0_281614.root
  L6_281620 = L6_281620.findWidget
  L6_281620 = L6_281620(L6_281620, "bg")
  local L2_281616, L3_281617 = application.resources.GetDelayedImage, application.resources, "gamedata/art/runes/bg_have_not.nxi"
  local L2_281616, L4_281618 = L2_281616(L3_281617, "gamedata/art/runes/bg_have_not.nxi"), "gamedata/art/runes/bg_have_not.nxi"
  L6_281620.image = L2_281616
end

L3_281609.on_show = L4_281610

function L4_281610(A0_281621, ...)
  A0_281621.accepted = true
  A0_281621:close()
  local L1_281622, L2_281623 = A0_281621.close, A0_281621
end

L3_281609.on_go_to_shop_MouseButtonClick = L4_281610
return L3_281609
