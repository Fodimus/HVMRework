local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "alerts.base_hero_upgrade"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.hero_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "evolution"
L4_1.parent_visible = true

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.hero
  A0_2.hero = L2_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "evolution_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_stars"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.fill_stars
  L3_2 = L1_2
  L4_2 = A0_2.hero
  L4_2 = L4_2.new
  L5_2 = false
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L3_1.hero_stars_in_level
  L3_2 = A0_2.hero
  L3_2 = L3_2.new
  L3_2 = L3_2.stars
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 + 1
  L3_2 = L3_1.hero_stars_count_in_level
  L4_2 = A0_2.hero
  L4_2 = L4_2.new
  L4_2 = L4_2.stars
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "star_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.enabled = false
  end
  L3_2 = A0_2
  L2_2 = A0_2.prepare_star
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L4_1.on_show = L5_1
return L4_1
