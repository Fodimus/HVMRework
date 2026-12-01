local L0_247924, L6_247930, L7_247931 = require, "utils.common", nil
L0_247924 = L0_247924(L6_247930)
L6_247930 = require
L7_247931 = "client.context"
L6_247930 = L6_247930(L7_247931)
L7_247931 = require
local L7_247931, L3_247927 = L7_247931("ui.string"), "ui.string"
L3_247927 = require
local L3_247927, L4_247928 = L3_247927("ui.utils"), "ui.utils"
L4_247928 = require
L4_247928 = L4_247928("ui.player_cell")
local L5_247929 = L0_247924.class()

function L5_247929._init(A0_247932, A1_247933, A2_247934, A3_247935, A4_247936)
  A0_247932.window = A1_247933
  local L7_247938 = assert(A2_247934, "need division")
  A0_247932.division = L7_247938
  A0_247932.container = A3_247935
  A0_247932.cell_layout = "ui/guild/clanwar/division_memeber_item_battle.layout"
  L7_247938 = A0_247932.fill_members
  L7_247938(A0_247932)
end

function L5_247929.fill_members(A0_247939)
  A0_247939.members = A0_247939.division.users
end

function L5_247929.getItemsCount(A0_247940)
  local L1_247941
  L1_247941 = A0_247940.members
  L1_247941 = #L1_247941
  return L1_247941
end

function L5_247929.getItemData(A0_247942, A1_247943)
  local L2_247944, L3_247945
  L2_247944 = A0_247942.members
  L3_247945 = A1_247943 + 1
  L2_247944 = L2_247944[L3_247945]
  return L2_247944
end

function L5_247929.createWidget(A0_247946, A1_247947)
  local L2_247948, L3_247949 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_247946.cell_layout
  local L4_247950 = A0_247946.cell_layout, ""
  local L5_247951 = "", A1_247947
  local L2_247948, L6_247952 = L2_247948(L3_247949, L4_247950, L5_247951, A1_247947), A1_247947
  if not L2_247948 then
    L3_247949 = nil
    return L3_247949
  end
  L3_247949 = L2_247948[1]
  return L3_247949
end

function L5_247929.updateWidget(A0_247968, A1_247969, A2_247970, A3_247971)
  if A3_247971.update then
    local L4_247972, L5_247973 = A1_247969.findWidget, A1_247969, "bg"
    L4_247972 = L4_247972(L5_247973, "bg")
    L5_247973 = L3_247927.setup_top_element_bg
    L5_247973(L4_247972, A2_247970.uid == L1_247925.instance.user_id)
    L5_247973 = L4_247928.fill_player_cell
    L5_247973(A1_247969:findWidget("user_icon"), A2_247970)
    L5_247973 = L3_247927.set_shrinked_name
    L5_247973(A1_247969:findWidget("user_name"), A2_247970.name)
    L5_247973 = A0_247968.window
    L5_247973 = L5_247973._guild_model
    local L6_247974 = L6_247930, L5_247973
    local L7_247975 = L5_247973, A2_247970
    local L8_247976 = A2_247970, A0_247968.division
    L6_247974, L7_247975, L8_247976 = L6_247974(L7_247975, L8_247976, A0_247968.division.def.id)
    local L9_247977, L10_247978 = A1_247969.findWidget, A1_247969, "attacks_info"
    L9_247977 = L9_247977(L10_247978, "attacks_info")
    L10_247978 = L0_247924.format
    local L14_247982 = {L15_247983}, TRSTR["guild_expedition.attacks.all"], L8_247976, L7_247975, "#ffffff/"
    local L15_247983 = TRSTR["guild_expedition.attacks.all"], L8_247976, L7_247975, "#ffffff/", L6_247974
    local L16_247984 = L8_247976 .. L7_247975 .. "#ffffff/" .. L6_247974
    L14_247982.count = L16_247984
    L10_247978 = L10_247978(L14_247982)
    L9_247977.caption = L10_247978
    L10_247978 = 0 < L6_247974
    L9_247977.visible = L10_247978
    L10_247978 = "---"
    L14_247982 = A2_247970.scores
    if L14_247982 then
      L14_247982 = L2_247926.int_to_string
      L15_247983 = A2_247970.scores
      L14_247982 = L14_247982(L15_247983)
      L15_247983 = " "
      L16_247984 = TRSTR
      L16_247984 = L16_247984.icon_sword
      L10_247978 = L14_247982 .. L15_247983 .. L16_247984
    end
    L15_247983 = A1_247969
    L14_247982 = A1_247969.findWidget
    L16_247984 = "rating"
    L14_247982 = L14_247982(L15_247983, L16_247984)
    L14_247982.caption = L10_247978
  end
end

return L5_247929
