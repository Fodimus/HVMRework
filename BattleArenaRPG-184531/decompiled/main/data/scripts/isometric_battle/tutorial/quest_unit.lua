local L0_100964 = require, "utils.common"
local L0_100964, L1_100965 = L0_100964("utils.common"), "utils.common"
L1_100965 = require
local L1_100965, L2_100966 = L1_100965("isometric_battle.tutorial.unit"), "isometric_battle.tutorial.unit"
L2_100966 = require
L2_100966 = L2_100966("isometric_battle.tutorial.hp_bar")
local L3_100967 = L0_100964.class, L1_100965
local L3_100967, L4_100968 = L3_100967(L1_100965), L1_100965

function L4_100968(A0_100969, A1_100970)
  local L2_100971
  L2_100971 = A0_100969.model
  L2_100971 = L2_100971.config
  L2_100971 = L2_100971.is_battle
  if not L2_100971 then
    L2_100971 = {}
    L2_100971.hp = A0_100969.model.sp
    L2_100971.is_player = A0_100969.model:is_player()
    local L3_100972 = L2_100966, L2_100971
    local L4_100973 = L2_100971, A0_100969
    local L3_100972, L5_100974 = L3_100972(L4_100973, A0_100969), A0_100969
    A0_100969.bars = L3_100972
  end
end

L3_100967.initialize_bars = L4_100968

function L4_100968(A0_100975)
  if A0_100975.bars then
    if A0_100975.model.activator then
      A0_100975.bars:show_battle_popup()
      local L1_100976, L2_100977 = A0_100975.bars.show_battle_popup, A0_100975.bars
      repeat
        do break end -- pseudo-goto
        L1_100976 = A0_100975.bars
        L1_100976 = L1_100976._container
        L1_100976.Visible = false
      until true
    end
  end
end

L3_100967.configure_bars = L4_100968

function L4_100968(A0_100978, A1_100979, A2_100980)
  if L3_100967.baseclass.baseclass.check_touch(A0_100978, A1_100979, A2_100980) and A2_100980 then
    if A0_100978.model.quests then
    elseif A0_100978.model._attach_quest then
    elseif A0_100978.model._interest_type == "battle_unit" then
      local L4_100981, L5_100982 = L3_100967.baseclass.baseclass.check_touch(A0_100978, A1_100979, A2_100980), A0_100978.battle.on_battle_unit_click, A0_100978.battle, A0_100978.model
      L5_100982(A0_100978.battle, A0_100978.model)
      local L6_100983 = A0_100978.battle
    end
  end
  return L4_100981
end

L3_100967.check_touch = L4_100968
return L3_100967
