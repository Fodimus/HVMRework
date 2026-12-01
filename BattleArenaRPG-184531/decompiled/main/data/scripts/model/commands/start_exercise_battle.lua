local L0_137468, L6_137474 = require, "utils.common"
L0_137468 = L0_137468(L6_137474)
L6_137474 = require
local L6_137474, L2_137470 = L6_137474("model.commands.base"), "model.commands.base"
L2_137470 = require
local L2_137470, L3_137471 = L2_137470("model.defs"), "model.defs"
L3_137471 = require
L3_137471 = L3_137471("model.constants")
local L4_137472 = L0_137468.class, L6_137474
local L4_137472, L5_137473 = L4_137472(L6_137474), L6_137474
L5_137473 = {}
L5_137473.stage_id = {type = "number"}
L5_137473.heroes = {type = "table"}
L4_137472.arguments_def = L5_137473

function L5_137473(A0_137475, A1_137476)
  local L3_137477 = L4_137472.baseclass._init, A0_137475, "start_exercise_battle"
  local L4_137478 = A0_137475, "start_exercise_battle", A1_137476
  L3_137477(L4_137478, "start_exercise_battle", A1_137476)
  local L5_137479 = "start_exercise_battle"
end

L4_137472._init = L5_137473

function L5_137473(A0_137480, A1_137481)
  local L2_137482
  L2_137482 = "islands"
  local L3_137483, L4_137484 = A0_137480.divide_units, A0_137480, A0_137480.args
  local L3_137483, L4_137484, L5_137485 = L3_137483(L4_137484, A0_137480.args.heroes)
  L5_137485 = #L3_137483
  if L5_137485 < 1 then
    A0_137480.throw("empty heroes")
  end
  if 5 < L5_137485 then
    A0_137480.throw("too many heroes")
  end
  if 1 < #L4_137484 then
    A0_137480.throw("too many pets")
  end
  local L6_137486 = A0_137480.assert, L2_137470.special_stages
  local L7_137487 = L2_137470.special_stages.by_id[A0_137480.args.stage_id], "unknown stage_id"
  L6_137486 = L6_137486(L7_137487, "unknown stage_id")
  L7_137487 = A1_137481.ds
  L7_137487 = L7_137487.islands_squad
  L7_137487 = L7_137487[L6_137486.exercise_id]
  local L8_137488 = L7_137487.set, L7_137487, A0_137480.args
  L8_137488(L7_137487, A0_137480.args.heroes, A0_137480.throw)
  L8_137488 = A1_137481.ds
  L8_137488 = L8_137488.special_stages
  L8_137488 = L8_137488[L6_137486.id]
  A0_137480.assert(L8_137488:is_unlocked(), "stage locked")
  local L9_137489 = A0_137480.assert
  local L10_137490 = L8_137488:is_available(), "stage unavailable"
  L9_137489(L10_137490, "stage unavailable")
  L9_137489 = A1_137481.ds
  L9_137489 = L9_137489.special_stages
  L10_137490 = assert
  L10_137490 = L10_137490(L2_137470.exercises.by_id[L6_137486.exercise_id], "unknown exercise:" .. tostring(L6_137486.exercise_id))
  A0_137480.assert(L8_137488:is_active_today(A1_137481.exec_time), "today closed")
  local L11_137491 = L8_137488.get_day_starts, L8_137488, A1_137481.exec_time
  L11_137491 = L11_137491(L8_137488, A1_137481.exec_time)
  L11_137491 = L11_137491 + 1
  local L12_137492 = L8_137488:get_chances_limit()
  log.debug("limit", L11_137491, L12_137492)
  if L11_137491 > L12_137492 then
    A0_137480.throw("day starts limit reached")
  end
  local L13_137493 = L8_137488:get_energy_cost()
  if L13_137493 and 0 < L13_137493 then
    if L13_137493 > A1_137481.ds.user:get_energy(A1_137481.exec_time) then
    end
    local L19_137499 = A1_137481.ds.user:get_energy(A1_137481.exec_time)
    local L20_137500 = A1_137481.ds.user:get_energy(A1_137481.exec_time)
  end
  L20_137500 = A1_137481
  L19_137499 = A1_137481.rand32
  L19_137499 = L19_137499(L20_137500)
  L8_137488.start_id = L19_137499
  L20_137500 = L8_137488
  L19_137499 = L8_137488.get_day_starts
  L19_137499 = L19_137499(L20_137500, A1_137481.exec_time)
  L20_137500 = L8_137488.set_day_starts
  L20_137500(L8_137488, L19_137499, A1_137481.exec_time)
  L20_137500 = L7_137487.has_mercenary
  L20_137500 = L20_137500(L7_137487)
  if L20_137500 then
    L20_137500 = L7_137487.remove_mercenary
    L20_137500(L7_137487)
    L20_137500 = A1_137481.ds
    L20_137500 = L20_137500.mercenaries
    L20_137500 = L20_137500[L2_137482]
    L20_137500 = L20_137500.use
    local L16_137496 = L20_137500, A0_137480
    L20_137500(L16_137496, A0_137480)
    local L17_137497 = A0_137480
  end
end

L4_137472.execute_impl = L5_137473
return L4_137472
