local L0_133884, L5_133889 = require, "utils.common"
L0_133884 = L0_133884(L5_133889)
L5_133889 = require
local L5_133889, L2_133886 = L5_133889("model.commands.base"), "model.commands.base"
L2_133886 = require
L2_133886 = L2_133886("model.defs")
local L3_133887 = L0_133884.class, L5_133889
local L3_133887, L4_133888 = L3_133887(L5_133889), L5_133889
L4_133888 = {}
L4_133888.hero_id = {type = "number"}
L4_133888.tag = {type = "string"}
L4_133888.changes = {type = "number"}
L3_133887.arguments_def = L4_133888

function L4_133888(A0_133890, A1_133891)
  local L3_133892 = L3_133887.baseclass._init, A0_133890, "quantum_converter_generate"
  local L4_133893 = A0_133890, "quantum_converter_generate", A1_133891
  L3_133892(L4_133893, "quantum_converter_generate", A1_133891)
  local L5_133894 = "quantum_converter_generate"
end

L3_133887._init = L4_133888

function L4_133888(A0_133895, A1_133896)
  local L2_133897, L3_133898, L4_133899, L5_133900
  L2_133897 = A0_133895.args
  L2_133897 = L2_133897.hero_id
  L3_133898 = A1_133896.exec_time
  L4_133899 = A0_133895.args
  L4_133899 = L4_133899.tag
  L5_133900 = A0_133895.args
  L5_133900 = L5_133900.changes
  if L5_133900 < 0 then
    local L6_133901 = A0_133895.throw, "can not generate nagative"
    L6_133901("can not generate nagative")
    local L7_133902 = "can not generate nagative"
  end
  L6_133901 = A1_133896.ds
  L6_133901 = L6_133901.quantum_converter
  L7_133902 = A1_133896.ds
  L7_133902 = L7_133902.heroes
  L7_133902 = L7_133902[L2_133897]
  if not L7_133902 then
    A0_133895.throw("hero not exist")
  end
  local L8_133903 = A0_133895.assert
  local L9_133904 = L7_133902:get_stone_item_def(), "should not do anything as there is no soul stone in config for that hero"
  L8_133903 = L8_133903(L9_133904, "should not do anything as there is no soul stone in config for that hero")
  L9_133904 = L8_133903.id
  if not L6_133901:can_be_convert(A1_133896, L2_133897, L5_133900) then
    local L10_133905 = A0_133895.throw, "need more hero_stone"
    L10_133905("need more hero_stone")
    local L11_133906 = "need more hero_stone"
  end
  L10_133905 = L2_133886.action_settings
  L10_133905 = L10_133905.quantum_converter_stone_price
  L10_133905 = L5_133900 * L10_133905
  L11_133906 = A1_133896.ds
  L11_133906 = L11_133906.user
  L11_133906 = L11_133906.resources
  L11_133906 = L11_133906.converter_stone
  if L10_133905 > L11_133906 then
    A0_133895.throw("need more converter_stone")
  end
  local L12_133907 = A1_133896.ds.actions.get, A1_133896.ds.actions, "quantum_converter"
  L12_133907 = L12_133907(A1_133896.ds.actions, "quantum_converter", L3_133898)
  if not L12_133907.active then
    A0_133895.throw("action not active")
  end
  L6_133901:set_info(L12_133907.def, L2_133897, L4_133899, L5_133900)
  local L13_133908 = L6_133901.get_converter_list, L6_133901, A1_133896
  L13_133908 = L13_133908(L6_133901, A1_133896, L2_133897, L4_133899, L3_133898)
  if not L13_133908 or not next(L13_133908) then
    A0_133895.throw("cant convert no have variants")
  end
  A1_133896.ds.user:spend_converter_stone(L10_133905, A0_133895)
  L6_133901:set_converter_list(L13_133908)
  local L14_133909, L15_133910 = A1_133896.data_storage.subtract, A1_133896.data_storage, "inventory"
  local L16_133911 = "inventory", "items"
  local L17_133912 = "items", L9_133904
  local L18_133913 = L9_133904, L2_133886.action_settings
  L14_133909(L15_133910, L16_133911, L17_133912, L18_133913, L5_133900 * L2_133886.action_settings.quantum_converter_stone_count)
  local L19_133914 = L5_133900 * L2_133886.action_settings.quantum_converter_stone_count
end

L3_133887.execute_impl = L4_133888
return L3_133887
