local L0_34903, L1_34904, L2_34905, L3_34906

function L0_34903(A0_34912, A1_34913, A2_34914, A3_34915)
  local L4_34916, L5_34917 = A1_34913.base_take_effect_on, A1_34913, A2_34914
  local L6_34918 = A2_34914, A3_34915
  L4_34916 = L4_34916(L5_34917, L6_34918, A3_34915)
  if L4_34916 then
    L5_34917 = A1_34913.unit
    L6_34918 = L5_34917.support_skills
    L6_34918 = L6_34918.PetHermes_atk2
    if L6_34918 then
      local L7_34919, L8_34920 = L6_34918.take_effect_on, L6_34918, A2_34914
      local L9_34921 = A2_34914, A3_34915
      L7_34919(L8_34920, L9_34921, A3_34915)
      local L10_34922 = A3_34915
    end
  end
  return L4_34916
end

local L1_34904, L4_34907 = function(A0_34923, A1_34924)
  local L2_34925
  L2_34925 = A1_34924.caster
  L2_34925 = L2_34925.support_skills
  L2_34925 = L2_34925.PetHermes_atk3
  if A1_34924.timer >= 0 and A1_34924.unit:is_alive() then
    local L5_34928 = L2_34925.take_effect_on, L2_34925, A1_34924.unit, A1_34924.caster
    L5_34928(L2_34925, A1_34924.unit, A1_34924.caster)
    local L6_34929 = L2_34925
  end
  L5_34928 = A0_34923
  L6_34929 = A1_34924
  L5_34928(L6_34929)
end, nil

function L2_34905(A0_34930, A1_34931, A2_34932)
  local L3_34933 = A0_34930, A1_34931
  local L4_34934 = A1_34931, A2_34932
  local L3_34933, L5_34935 = L3_34933(L4_34934, A2_34932), A2_34932
  L4_34934 = A1_34931.unit
  L5_34935 = L4_34934.support_skills
  L5_34935 = L5_34935.PetHermes_atk3
  if L5_34935 then
    local L7_34936 = override_method, L3_34933.on_removed, L1_34904
    local L7_34936, L8_34937 = L7_34936(L3_34933.on_removed, L1_34904), L3_34933.on_removed
    L3_34933.on_removed = L7_34936
  end
  return L3_34933
end

L3_34906 = pet
L3_34906 = L3_34906.skills
L3_34906 = L3_34906.PetHermes_atk
if L3_34906 then
  L4_34907 = override_method
  local L5_34908 = L3_34906.take_effect_on, L0_34903
  local L4_34907, L6_34909 = L4_34907(L5_34908, L0_34903), L0_34903
  L3_34906.take_effect_on = L4_34907
end
L4_34907 = pet
L4_34907 = L4_34907.support_skills
L4_34907 = L4_34907.PetHermes_atk2
L5_34908 = pet
L5_34908 = L5_34908.support_skills
L5_34908 = L5_34908.PetHermes_atk3
if L4_34907 and L5_34908 then
  L6_34909 = override_method
  local L7_34910 = L4_34907.create_buff, L2_34905
  local L6_34909, L8_34911 = L6_34909(L7_34910, L2_34905), L2_34905
  L4_34907.create_buff = L6_34909
end
