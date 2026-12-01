local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "client.utils"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "alerts.base_hero_upgrade"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "upgrade_hero"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.hero_id
  A0_2.hero_id = L2_2
  L2_2 = A1_2.hero
  A0_2.hero = L2_2
  A0_2.layout = "ui/alerts/upgrade_hero_window.layout"
  L2_2 = A1_2.stars
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.stars = L2_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L0_1.get_hero_name
  L2_2 = A0_2.hero
  L2_2 = L2_2.new
  L2_2 = L2_2.id
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "caption"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = L1_2
  L2_2 = TRSTR
  L2_2 = L2_2["hero_info.evolution"]
  L3_2 = ": "
  L2_2 = L2_2 .. L3_2
  L3_2 = 1
  L4_2 = A0_2.stars
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2
    L8_2 = L1_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2.icon_star
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L9_2 = " "
    L2_2 = L7_2 .. L8_2 .. L9_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "evolution_lb"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "quality_lb"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["hero_info.upgrade"]
  L5_2 = ": "
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rank_caption"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = L0_1.rank_to_color
  L4_2 = A0_2.hero
  L4_2 = L4_2.new
  L4_2 = L4_2.rank
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "upgrade_frame"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.colour = L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "upgrade_frame"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.rank_to_frame
  L6_2 = A0_2.hero
  L6_2 = L6_2.new
  L6_2 = L6_2.rank
  L5_2 = L5_2(L6_2)
  L4_2.multistate = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "upgrade_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = L0_1.rank_to_name
  L7_2 = A0_2.hero
  L7_2 = L7_2.new
  L7_2 = L7_2.rank
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.prepare_star
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "upgrade_frame"
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end

L3_1.on_show = L4_1
return L3_1
