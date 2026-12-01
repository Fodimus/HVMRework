local L0_139834, L6_139840 = require, "utils.common"
L0_139834 = L0_139834(L6_139840)
L6_139840 = require
local L6_139840, L2_139836 = L6_139840("model.commands.base"), "model.commands.base"
L2_139836 = require
local L2_139836, L3_139837 = L2_139836("model.defs"), "model.defs"
L3_139837 = require
L3_139837 = L3_139837("model.constants")
local L4_139838 = L0_139834.class, L6_139840
local L4_139838, L5_139839 = L4_139838(L6_139840), L6_139840
L5_139839 = {}
L5_139839.hero_id = {type = "number"}
L4_139838.arguments_def = L5_139839

function L5_139839(A0_139841, A1_139842)
  local L3_139843 = L4_139838.baseclass._init, A0_139841, "unlock_hero"
  local L4_139844 = A0_139841, "unlock_hero", A1_139842
  L3_139843(L4_139844, "unlock_hero", A1_139842)
  local L5_139845 = "unlock_hero"
end

L4_139838._init = L5_139839

function L5_139839(A0_139846, A1_139847)
  local L2_139848, L3_139849
  L2_139848 = A0_139846.args
  L2_139848 = L2_139848.hero_id
  L3_139849 = L2_139836.units
  L3_139849 = L3_139849.by_id
  L3_139849 = L3_139849[L2_139848]
  if L3_139849.unit_type == L3_139837.unit_type.hero then
    A0_139846:unlock_hero_unit(A1_139847)
  elseif L3_139849.unit_type == L3_139837.unit_type.pet then
    A0_139846:unlock_pet_unit(A1_139847)
  elseif L3_139849.unit_type == L3_139837.unit_type.titan then
    local L4_139850, L5_139851 = A0_139846.unlock_titan_unit, A0_139846, A1_139847
    L4_139850(L5_139851, A1_139847)
    local L6_139852 = A1_139847
  end
end

L4_139838.execute_impl = L5_139839

function L5_139839(A0_139853, A1_139854)
  local L2_139855
  L2_139855 = A0_139853.args
  L2_139855 = L2_139855.hero_id
  local L3_139856 = A1_139854.ds.inventory.get_hero_drop, A1_139854.ds.inventory, L2_139855
  L3_139856 = L3_139856(A1_139854.ds.inventory, L2_139855)
  if 1 < L3_139856 then
    local L4_139857 = A0_139853.throw, "hero already in drop"
    L4_139857("hero already in drop")
  end
  L4_139857 = A1_139854.ds
  L4_139857 = L4_139857.heroes
  L4_139857 = L4_139857[L2_139855]
  if L4_139857:is_unlocked() then
    A0_139853.throw("hero already unlocked")
  end
  local L5_139858 = L4_139857:get_stones_for_open()
  local L11_139864 = A0_139853.add_item, A0_139853, A1_139854, {
    type = L3_139837.reward_type.item,
    id = L4_139857:get_stone_item_def().id,
    amount = -L5_139858
  }, L4_139857:get_stone_item_def()
  L11_139864(A0_139853, A1_139854, {
    type = L3_139837.reward_type.item,
    id = L4_139857:get_stone_item_def().id,
    amount = -L5_139858
  })
  L11_139864 = A0_139853.add_item
  local L7_139860 = A0_139853, A1_139854
  local L8_139861 = A1_139854, {
    type = L3_139837.reward_type.hero
  }
  local L10_139863 = {
    type = L3_139837.reward_type.hero
  }
  L10_139863.id = L2_139855
  L10_139863.amount = 1
  L11_139864(L7_139860, L8_139861, L10_139863)
end

L4_139838.unlock_hero_unit = L5_139839

function L5_139839(A0_139865, A1_139866)
  local L2_139867
  L2_139867 = A0_139865.args
  L2_139867 = L2_139867.hero_id
  local L3_139868 = A1_139866.ds.inventory.get_pet_drop, A1_139866.ds.inventory, L2_139867
  L3_139868 = L3_139868(A1_139866.ds.inventory, L2_139867)
  if 0 < L3_139868 then
    local L4_139869 = A0_139865.throw, "pet already in drop"
    L4_139869("pet already in drop")
  end
  L4_139869 = A1_139866.ds
  L4_139869 = L4_139869.pets
  L4_139869 = L4_139869[L2_139867]
  if L4_139869:is_unlocked() then
    A0_139865.throw("pet already unlocked")
  end
  if not L4_139869:is_available(A1_139866.exec_time) then
    A0_139865.throw("pet not available now")
  end
  local L5_139870 = L4_139869:get_stones_for_open()
  local L11_139876 = A0_139865.add_item, A0_139865, A1_139866, {
    type = L3_139837.reward_type.item,
    id = L4_139869:get_stone_item_def().id,
    amount = -L5_139870
  }, L4_139869:get_stone_item_def()
  L11_139876(A0_139865, A1_139866, {
    type = L3_139837.reward_type.item,
    id = L4_139869:get_stone_item_def().id,
    amount = -L5_139870
  })
  L11_139876 = A0_139865.add_item
  local L7_139872 = A0_139865, A1_139866
  local L8_139873 = A1_139866, {
    type = L3_139837.reward_type.pet
  }
  local L10_139875 = {
    type = L3_139837.reward_type.pet
  }
  L10_139875.id = L2_139867
  L10_139875.amount = 1
  L11_139876(L7_139872, L8_139873, L10_139875)
end

L4_139838.unlock_pet_unit = L5_139839

function L5_139839(A0_139877, A1_139878)
  local L2_139879
  L2_139879 = A0_139877.args
  L2_139879 = L2_139879.hero_id
  local L3_139880 = A1_139878.ds.inventory.get_titan_drop, A1_139878.ds.inventory, L2_139879
  L3_139880 = L3_139880(A1_139878.ds.inventory, L2_139879)
  if 0 < L3_139880 then
    local L4_139881 = A0_139877.throw, "titan already in drop"
    L4_139881("titan already in drop")
  end
  L4_139881 = A1_139878.ds
  L4_139881 = L4_139881.titans
  L4_139881 = L4_139881[L2_139879]
  if L4_139881:is_unlocked() then
    A0_139877.throw("titan already unlocked")
  end
  if not L4_139881:is_available(A1_139878.exec_time) then
    A0_139877.throw("titan not available now")
  end
  local L5_139882 = L4_139881:get_stones_for_open()
  local L11_139888 = A0_139877.add_item, A0_139877, A1_139878, {
    type = L3_139837.reward_type.item,
    id = L4_139881:get_stone_item_def().id,
    amount = -L5_139882
  }, L4_139881:get_stone_item_def()
  L11_139888(A0_139877, A1_139878, {
    type = L3_139837.reward_type.item,
    id = L4_139881:get_stone_item_def().id,
    amount = -L5_139882
  })
  L11_139888 = A0_139877.add_item
  local L7_139884 = A0_139877, A1_139878
  local L8_139885 = A1_139878, {
    type = L3_139837.reward_type.titan
  }
  local L10_139887 = {
    type = L3_139837.reward_type.titan
  }
  L10_139887.id = L2_139879
  L10_139887.amount = 1
  L11_139888(L7_139884, L8_139885, L10_139887)
end

L4_139838.unlock_titan_unit = L5_139839
return L4_139838
