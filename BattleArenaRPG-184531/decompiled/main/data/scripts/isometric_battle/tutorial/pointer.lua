local L0_100909, L4_100913 = require, "utils.common"
L0_100909 = L0_100909(L4_100913)
L4_100913 = require
L4_100913 = L4_100913("isometric_battle.pointer")
local L2_100911 = L0_100909.class, L4_100913
local L2_100911, L3_100912 = L2_100911(L4_100913), L4_100913

function L3_100912(A0_100914, A1_100915, A2_100916)
  local L4_100917 = L2_100911.baseclass._init, A0_100914, A1_100915
  local L5_100918 = A0_100914, A1_100915, A2_100916
  L4_100917(L5_100918, A1_100915, A2_100916)
  local L6_100919 = A1_100915
  A0_100914.alpha_by_distance = 150000
end

L2_100911._init = L3_100912

function L3_100912(A0_100920)
  return 120
end

L2_100911.get_center_position_ofsef = L3_100912
L3_100912 = 1.1

function L2_100911.update(A0_100921, A1_100922)
  local L5_100926, L6_100927, L7_100928, L8_100929 = L2_100911.baseclass.update, nil, nil, nil
  L6_100927 = A0_100921
  L7_100928 = A1_100922
  L5_100926(L6_100927, L7_100928)
  L5_100926 = A0_100921.nearest_poi
  if L5_100926 then
    L5_100926 = A0_100921.arrow_container
    if L5_100926 then
      L5_100926 = A0_100921.battle
      L5_100926 = L5_100926.model
      L5_100926 = L5_100926.main_hero
      if L5_100926 then
        L6_100927 = A0_100921.alpha_by_distance
        if L6_100927 then
          L6_100927 = L5_100926.position
          L6_100927 = L6_100927[1]
          L7_100928 = L5_100926.position
          L7_100928 = L7_100928[2]
          L8_100929 = A0_100921.nearest_poi
          L8_100929 = L8_100929.center_position
          L8_100929 = L8_100929[1]
          L8_100929 = L6_100927 - L8_100929
          if (L8_100929 * L8_100929 + (L7_100928 - A0_100921.nearest_poi.center_position[2]) * (L7_100928 - A0_100921.nearest_poi.center_position[2])) / A0_100921.alpha_by_distance <= 1 + L3_100912 then
            if (L8_100929 * L8_100929 + (L7_100928 - A0_100921.nearest_poi.center_position[2]) * (L7_100928 - A0_100921.nearest_poi.center_position[2])) / A0_100921.alpha_by_distance - L3_100912 < 0 then
            end
            local L9_100930, L10_100931 = L7_100928 - A0_100921.nearest_poi.center_position[2], L8_100929 * L8_100929 + (L7_100928 - A0_100921.nearest_poi.center_position[2]) * (L7_100928 - A0_100921.nearest_poi.center_position[2]), 0, A0_100921.change_alpha, A0_100921, 0
            local L11_100932 = 0, A0_100921:change_alpha(0)
          end
        end
      end
    end
  end
end

return L2_100911
