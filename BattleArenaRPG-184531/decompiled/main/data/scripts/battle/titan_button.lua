local L0_80178 = require, "utils.common"
local L0_80178, L1_80179 = L0_80178("utils.common"), "utils.common"
L1_80179 = require
local L1_80179, L2_80180 = L1_80179("battle.hero_button"), "battle.hero_button"
L2_80180 = require
local L2_80180, L3_80181 = L2_80180("ui.titan_cell"), "ui.titan_cell"
L3_80181 = require
L3_80181 = L3_80181("client.utils")
local L4_80182 = L0_80178.class, L1_80179
local L4_80182, L5_80183 = L4_80182(L1_80179), L1_80179

function L5_80183(A0_80184)
  local L1_80185
  L1_80185 = A0_80184._layout
  L1_80185 = L1_80185.parent
  local L2_80186, L3_80187 = L1_80185.getUserString, L1_80185, "Mirror"
  L2_80186 = L2_80186(L3_80187, "Mirror")
  L2_80186 = L1_80185 and false
  L3_80187 = L2_80180.fill_layout
  L3_80187(A0_80184._layout:findWidget("hero_cell"), A0_80184._hero.model, {mirror = L2_80186})
  L3_80187 = L2_80180.set_alive
  L3_80187(A0_80184._layout)
  L3_80187 = L3_80181.get_ult_icon_for_hero
  L3_80187 = L3_80187(A0_80184._hero.model.def.id)
  A0_80184._layout:findWidget("skill_icon").image = L3_80187
  A0_80184._layout:findWidget("mp_progress").bg_image = L3_80187
  A0_80184._layout:findWidget("mp_progress").image = images.battle.skill_progress_line
  A0_80184._layout:findWidget("skill_frame").colour = L3_80181.titan_rank_to_color(A0_80184._hero.model.rank)
  A0_80184._mp_progress = L2_80180.get_mp_progress(A0_80184._layout)
  A0_80184._hp_progress = L2_80180.get_hp_progress(A0_80184._layout)
  A0_80184._parent:set_hero_button_click(A0_80184)
  A0_80184:setup_mp_scene()
  A0_80184:setup_icon_scene()
  A0_80184:setup_glow()
  A0_80184:setup_stun_scene()
  A0_80184:set_hp_level(0)
  A0_80184._hp_progress:force()
  local L7_80191 = A0_80184.set_mp_level, A0_80184, A0_80184._hero.model.mp / A0_80184._hero.model.attribs.MP
  L7_80191(A0_80184, A0_80184._hero.model.mp / A0_80184._hero.model.attribs.MP)
  L7_80191 = A0_80184._mp_progress
  L7_80191 = L7_80191.force
  L7_80191(L7_80191)
  local L5_80189 = L7_80191
end

L4_80182.setup = L5_80183

function L5_80183(A0_80192)
  L4_80182.baseclass.dead(A0_80192)
  local L1_80193, L2_80194 = A0_80192._layout.findWidget, A0_80192._layout, "arrow"
  local L1_80193, L3_80195 = L1_80193(L2_80194, "arrow"), "arrow"
  if L1_80193 then
    L2_80194 = L1_80193.visible
    if L2_80194 then
      L1_80193.colour = "#808080"
    end
  end
end

L4_80182.dead = L5_80183
return L4_80182
