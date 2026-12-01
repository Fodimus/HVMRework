local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.guild.expedition_opponent_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.layout = "ui/guild/expedition_opponent_window_boss.layout"
  A0_2.opponent_type = A3_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = L4_1.bosses
  L3_2 = nil
  L4_2 = nil
  L5_2 = L6_1.expedition_opponent_type
  L5_2 = L5_2.pve_boss
  if A0_2 == L5_2 then
    L5_2 = ipairs
    L6_2 = L2_2.by_id_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = ipairs
      L11_2 = A1_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = L9_2.name
        L16_2 = L4_1.units
        L16_2 = L16_2.by_id
        L17_2 = L14_2.id
        L16_2 = L16_2[L17_2]
        L16_2 = L16_2.name
        if L15_2 == L16_2 then
          L3_2 = L14_2.id
          L4_2 = L13_2
          L15_2 = L3_2
          L16_2 = L4_2
          return L15_2, L16_2
        end
      end
    end
  else
    L4_2 = 1
    L5_2 = A1_2[L4_2]
    L3_2 = L5_2.id
    L5_2 = L3_2
    L6_2 = L4_2
    return L5_2, L6_2
  end
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = A0_2.opponent_type
  L3_2 = A0_2.enemies
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2.opponent
  L3_2 = L3_2.units
  L3_2 = L3_2[L2_2]
  L3_2.is_boss = true
  L3_2 = TRSTR
  L4_2 = "guild_expedition."
  L5_2 = L4_1.units
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L1_2]
  L5_2 = L5_2.name
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2.root
  L5_2 = L3_2
  L6_2 = " "
  L7_2 = A0_2.opponent_position
  L8_2 = "/"
  L9_2 = A0_2.opponent_count
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L4_2.caption = L5_2
  L4_2 = L3_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/baloon_title.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.item_popup = L4_2
end

L7_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L8_1
  L2_2 = A0_2.opponent_type
  L3_2 = A0_2.enemies
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L6_2 = "guild_expedition."
  L7_2 = L4_1.units
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L1_2]
  L7_2 = L7_2.name
  L8_2 = ".description"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A0_2.enemies
  L5_2 = L5_2[L2_2]
  L5_2 = L5_2.max_hp
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.enemies
  L5_2 = L5_2[L2_2]
  L6_2 = math
  L6_2 = L6_2.ceil
  L7_2 = L5_2.is_dead
  if not L7_2 then
    L7_2 = L5_2.hp_percent
    if L7_2 then
      goto lbl_35
    end
  end
  L7_2 = 0
  ::lbl_35::
  L7_2 = L4_2 * L7_2
  L7_2 = L7_2 / 100
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "boss_info"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.caption = L3_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "boss_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L2_1.get_avatar_image
  L9_2 = L4_1.units
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L1_2]
  L9_2 = L9_2.name
  L8_2 = L8_2(L9_2)
  L7_2.image = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "boss_health_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["pve_boss.hp_format"]
  L11_2 = L5_1.int_to_string
  L12_2 = L6_2
  L11_2 = L11_2(L12_2)
  L9_2.curr = L11_2
  L11_2 = L5_1.int_to_string
  L12_2 = L4_2
  L11_2 = L11_2(L12_2)
  L9_2.max = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L7_2 = L5_2.is_dead
  if not L7_2 then
    L7_2 = L5_2.hp_percent
    if L7_2 then
      goto lbl_80
    end
  end
  L7_2 = 0
  ::lbl_80::
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "progress_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 100 - L7_2
  L10_2 = "%"
  L9_2 = L9_2 .. L10_2
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "progress"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 100 - L7_2
  L8_2.progressPosition = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "boss_level"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2["hero_info.level"]
  L10_2 = " "
  L11_2 = L5_2.level
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2.caption = L9_2
end

L7_1.fill_heroes = L9_1
return L7_1
