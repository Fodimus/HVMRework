local L0_136848, L8_136856 = require, "utils.common"
L0_136848 = L0_136848(L8_136856)
L8_136856 = require
local L8_136856, L2_136850 = L8_136856("model.commands.base"), "model.commands.base"
L2_136850 = require
local L2_136850, L3_136851 = L2_136850("model.defs"), "model.defs"
L3_136851 = require
local L3_136851, L4_136852 = L3_136851("model.hero"), "model.hero"
L4_136852 = require
local L4_136852, L5_136853 = L4_136852("model.titan"), "model.titan"
L5_136853 = require
L5_136853 = L5_136853("model.constants")
local L6_136854 = L0_136848.class, L8_136856
local L6_136854, L7_136855 = L6_136854(L8_136856), L8_136856

function L7_136855(A0_136857, A1_136858)
  local L3_136859 = L6_136854.baseclass._init, A0_136857, "skin_apply"
  local L4_136860 = A0_136857, "skin_apply", A1_136858
  L3_136859(L4_136860, "skin_apply", A1_136858)
  local L5_136861 = "skin_apply"
end

L6_136854._init = L7_136855
L7_136855 = {}
L7_136855.hero_id = {type = "number"}
L7_136855.skin_id = {type = "number"}
L7_136855.unit_type = {type = "number", is_enum = "unit_type"}
L6_136854.arguments_def = L7_136855

function L7_136855(A0_136862, A1_136863)
  if A0_136862.args.unit_type == L5_136853.unit_type.titan then
    A0_136862:apply_titan_skin(A1_136863)
  elseif A0_136862.args.unit_type == L5_136853.unit_type.hero then
    local L2_136864, L3_136865 = A0_136862.apply_hero_skin, A0_136862, A1_136863
    L2_136864(L3_136865, A1_136863)
    local L4_136866 = A1_136863
  end
end

L6_136854.execute_impl = L7_136855

function L7_136855(A0_136867, A1_136868)
  local L2_136869, L3_136870
  L2_136869 = A0_136867.args
  local L2_136869, L4_136871 = L2_136869.hero_id, nil
  L3_136870 = A0_136867.args
  L3_136870 = L3_136870.skin_id
  L4_136871 = L3_136851.check_hero_exist
  L4_136871(A1_136868, L2_136869)
  L4_136871 = L2_136850.skins
  L4_136871 = L4_136871.by_id
  L4_136871 = L4_136871[L3_136870]
  if not L4_136871 then
    local L5_136872 = A0_136867.throw, "skin def not exist"
    L5_136872("skin def not exist")
  end
  L5_136872 = A1_136868.ds
  L5_136872 = L5_136872.heroes
  L5_136872 = L5_136872[L2_136869]
  local L6_136873 = L5_136872.get_skin_level, L5_136872, L3_136870
  L6_136873 = L6_136873(L5_136872, L3_136870)
  if L6_136873 == 0 and not L4_136871.is_default then
    A0_136867.throw("hero not have skin")
  end
  local L7_136874, L8_136875 = A1_136868.data_storage.set, A1_136868.data_storage, "heroes"
  local L9_136876 = "heroes", L2_136869
  local L10_136877 = L2_136869, "active_skin"
  local L11_136878 = "active_skin", L3_136870
  L7_136874(L8_136875, L9_136876, L10_136877, L11_136878, L3_136870)
  local L12_136879 = L3_136870
end

L6_136854.apply_hero_skin = L7_136855

function L7_136855(A0_136880, A1_136881)
  local L2_136882, L3_136883
  L2_136882 = A0_136880.args
  local L2_136882, L4_136884 = L2_136882.hero_id, nil
  L3_136883 = A0_136880.args
  L3_136883 = L3_136883.skin_id
  L4_136884 = L4_136852.check_exist
  L4_136884(A1_136881, L2_136882)
  L4_136884 = L2_136850.titans_skins
  L4_136884 = L4_136884.by_id
  L4_136884 = L4_136884[L3_136883]
  if not L4_136884 then
    local L5_136885 = A0_136880.throw, "skin def not exist"
    L5_136885("skin def not exist")
  end
  L5_136885 = A1_136881.ds
  L5_136885 = L5_136885.titans
  L5_136885 = L5_136885[L2_136882]
  local L6_136886 = L5_136885.get_skin_level, L5_136885, L3_136883
  L6_136886 = L6_136886(L5_136885, L3_136883)
  if L6_136886 == 0 and not L4_136884.is_default then
    A0_136880.throw("titan not have skin")
  end
  local L7_136887, L8_136888 = A1_136881.data_storage.set, A1_136881.data_storage, "titans"
  local L9_136889 = "titans", L2_136882
  local L10_136890 = L2_136882, "active_skin"
  local L11_136891 = "active_skin", L3_136883
  L7_136887(L8_136888, L9_136889, L10_136890, L11_136891, L3_136883)
  local L12_136892 = L3_136883
end

L6_136854.apply_titan_skin = L7_136855
return L6_136854
