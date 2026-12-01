local L0_295004 = require, "utils.common"
local L0_295004, L1_295005 = L0_295004("utils.common"), "utils.common"
L1_295005 = require
local L1_295005, L2_295006 = L1_295005("window.rune.rune_have_not"), "window.rune.rune_have_not"
L2_295006 = require
local L2_295006, L3_295007 = L2_295006("client.utils"), "client.utils"
L3_295007 = require
L3_295007 = L3_295007("client.context")
local L4_295008 = L0_295004.class, L1_295005
local L4_295008, L5_295009 = L4_295008(L1_295005), L1_295005
L4_295008.name = "titans_rune_have_not_modal"

function L5_295009(A0_295010)
  L4_295008.baseclass.on_show(A0_295010)
  local L6_295016 = A0_295010.root, L0_295004.format, {
    TRSTR["relic.use_for_hero"],
    hero_name = L2_295006.get_unit_name(A0_295010._hero_id)
  }, TRSTR["relic.use_for_hero"], L2_295006.get_unit_name(A0_295010._hero_id)
  L6_295016.caption = L0_295004.format({
    TRSTR["relic.use_for_hero"],
    hero_name = L2_295006.get_unit_name(A0_295010._hero_id)
  })
  L6_295016 = A0_295010.root
  L6_295016 = L6_295016.findWidget
  L6_295016 = L6_295016(L6_295016, "glow")
  L6_295016.image = application.resources:GetDelayedImage("gamedata/art/runes/glow_have_not.nxi")
  L6_295016 = A0_295010.root
  L6_295016 = L6_295016.findWidget
  L6_295016 = L6_295016(L6_295016, "bg")
  L6_295016.image = application.resources:GetDelayedImage("gamedata/art/titans_runes/bg_have_not.nxi")
  L6_295016 = A0_295010.root
  L6_295016 = L6_295016.findWidget
  L6_295016 = L6_295016(L6_295016, "rune_descr")
  L6_295016.caption = TRSTR["titans_rune.have_not.descr"]
  L6_295016 = A0_295010.root
  L6_295016 = L6_295016.findWidget
  L6_295016 = L6_295016(L6_295016, "rune_use_text")
  L6_295016.caption = TRSTR["titans_rune.have_not.use"]
  L6_295016 = L3_295007.instance
  L6_295016 = L6_295016.model
  L6_295016 = L6_295016.actions
  L6_295016 = L6_295016.get
  local L5_295015 = L6_295016
  L6_295016 = L6_295016(L5_295015, "titans_rune_pack", L3_295007.instance:server_time())
  L5_295015 = L6_295016.active
  if L5_295015 then
    L5_295015 = A0_295010.root
    L5_295015 = L5_295015.findWidget
    L5_295015 = L5_295015(L5_295015, "go_to_shop")
    L5_295015.visible = true
    L5_295015 = A0_295010.root
    L5_295015 = L5_295015.findWidget
    L5_295015 = L5_295015(L5_295015, "go_to_shop")
    L5_295015.caption = TRSTR["titans_rune.have_not.btn_shop"]
  else
    L5_295015 = A0_295010.root
    L5_295015 = L5_295015.findWidget
    local L3_295013 = L5_295015, "go_to_shop"
    local L5_295015, L4_295014 = L5_295015(L3_295013, "go_to_shop"), "go_to_shop"
    L5_295015.visible = false
  end
end

L4_295008.on_show = L5_295009
return L4_295008
