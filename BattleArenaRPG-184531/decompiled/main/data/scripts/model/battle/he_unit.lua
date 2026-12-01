local L0_122637 = require, "utils.common"
local L0_122637, L1_122638 = L0_122637("utils.common"), "utils.common"
L1_122638 = require
local L1_122638, L2_122639 = L1_122638("model.battle.unit"), "model.battle.unit"
L2_122639 = require
local L2_122639, L3_122640 = L2_122639("model.constants"), "model.constants"
L3_122640 = require
L3_122640 = L3_122640("model.defs")
local L4_122641 = L0_122637.class, L1_122638
local L4_122641, L5_122642 = L4_122641(L1_122638), L1_122638

function L5_122642(A0_122643)
  L4_122641.baseclass.init_attribs(A0_122643)
  A0_122643:check_hero_event()
  local L2_122644 = A0_122643.check_hero_event
end

L4_122641.init_attribs = L5_122642

function L5_122642(A0_122645)
  if A0_122645.def.unit_type ~= L2_122639.unit_type.hero then
    return
  end
  if type(A0_122645.in_hero_event) == "boolean" then
    if A0_122645.in_hero_event then
      A0_122645:apply_hero_event_buff()
      local L1_122646 = A0_122645.apply_hero_event_buff
    end
    return
  end
  A0_122645.in_hero_event = false
  L1_122646 = A0_122645.proto
  L1_122646 = L1_122646.selected_at
  L1_122646 = L1_122646 or 0
  local L2_122647, L3_122648 = L3_122640.get_event_season, L3_122640, L1_122646
  L2_122647 = L2_122647(L3_122648, L1_122646, "hero_event")
  if L2_122647 then
    L3_122648 = L3_122640.hero_event_seasons
    L3_122648 = L3_122648.by_id
    L3_122648 = L3_122648[L2_122647]
    if L3_122648 then
      goto lbl_38
    end
  end
  L3_122648 = nil
  ::lbl_38::
  if L3_122648 and L3_122648.hero_id == A0_122645.def.id then
    A0_122645:apply_hero_event_buff()
    A0_122645.in_hero_event = true
  end
  local L4_122649 = log.info, "[Unit] check hero_event for unit "
  local L5_122650 = "[Unit] check hero_event for unit ", A0_122645.def
  local L6_122651 = A0_122645.def.id, A0_122645.def
  local L7_122652 = A0_122645.def.name, L1_122646
  local L8_122653 = L1_122646, A0_122645.in_hero_event
  L4_122649(L5_122650, L6_122651, L7_122652, L8_122653, A0_122645.in_hero_event)
  local L9_122654 = A0_122645.in_hero_event
end

L4_122641.check_hero_event = L5_122642

function L5_122642(A0_122655)
  local L1_122656, L2_122657
  L1_122656 = A0_122655.battle
  if not L1_122656 then
    return
  end
  L1_122656 = L3_122640.hero_event_settings
  L1_122656 = L1_122656.hero_hp_mod
  L1_122656 = L1_122656 or 0
  L1_122656 = L1_122656 * 0.01
  L2_122657 = A0_122655.attribs
  L2_122657 = L2_122657.HP
  L1_122656 = L1_122656 * L2_122657
  L2_122657 = A0_122655.attribs
  L2_122657.HP = A0_122655.attribs.HP + L1_122656
  L2_122657 = L3_122640.hero_event_settings
  L2_122657 = L2_122657.hero_mp_mod
  L2_122657 = L2_122657 or 0
  A0_122655.attribs.REDUCE_ENERGY_CONSUMPTION = A0_122655.attribs.REDUCE_ENERGY_CONSUMPTION + L2_122657
  if A0_122655.attribs.REDUCE_ENERGY_CONSUMPTION > 99 then
    A0_122655.attribs.REDUCE_ENERGY_CONSUMPTION = 99
    L2_122657 = L2_122657 - (A0_122655.attribs.REDUCE_ENERGY_CONSUMPTION - 99)
  end
  log.info("[Unit] apply hero_event for unit ", A0_122655.def.id, A0_122655.def.name)
  local L3_122658 = log.info, "hero_event hp_mod = "
  local L4_122659 = "hero_event hp_mod = ", L1_122656
  local L5_122660 = L1_122656, "mp_mod = "
  local L6_122661 = "mp_mod = ", L2_122657
  L3_122658(L4_122659, L5_122660, L6_122661, L2_122657)
  local L7_122662 = L2_122657
end

L4_122641.apply_hero_event_buff = L5_122642
return L4_122641
