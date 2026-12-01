local L0_274002 = require, "utils.common"
local L0_274002, L1_274003 = L0_274002("utils.common"), "utils.common"
L1_274003 = require
L1_274003 = L1_274003("window.chest.chest_opening_base_modal")
local L2_274004 = L0_274002.class, L1_274003
local L2_274004, L3_274005 = L2_274004(L1_274003), L1_274003
L2_274004.name = "multy_chest_opening"

function L3_274005(A0_274006, A1_274007, A2_274008, A3_274009)
  local L4_274010 = A3_274009.extract, A3_274009, A2_274008[1]
  L4_274010 = L4_274010(A3_274009, A2_274008[1])
  local L5_274011 = L2_274004.baseclass._init, A0_274006
  local L6_274012 = A0_274006, A1_274007[1]
  local L7_274013 = A1_274007[1], {
    A2_274008[1]
  }
  local L8_274014 = {
    A2_274008[1]
  }, A2_274008[1]
  L5_274011(L6_274012, L7_274013, L8_274014, L4_274010)
  local L9_274015 = L4_274010
  A0_274006.full_drop = A3_274009
  A0_274006.layout = "ui/chests/currency_opening_window.layout"
  A0_274006.chests = A2_274008
  A0_274006.visual_data = A1_274007
  A0_274006.current_chest = 1
end

L2_274004._init = L3_274005

function L3_274005(A0_274016, ...)
  local L1_274017 = A0_274016.root.findWidget, A0_274016.root, "header"
  L1_274017 = L1_274017(A0_274016.root, "header")
  A0_274016.chest_pos = {
    L1_274017.absolutePosition.left + 282,
    L1_274017.absolutePosition.top + 90
  }
  local L2_274018 = A0_274016.root.findWidget, A0_274016.root, "panel"
  L2_274018 = L2_274018(A0_274016.root, "panel")
  local L3_274019 = MyGUI.IntPoint, L2_274018.left
  local L4_274020 = L2_274018.left, 280
  local L3_274019, L5_274021 = L3_274019(L4_274020, 280), 280
  L2_274018.position = L3_274019
  L3_274019 = L2_274004.baseclass
  L3_274019 = L3_274019.prepare_gui
  L4_274020 = A0_274016
  L5_274021 = ...
  L3_274019(L4_274020, L5_274021)
end

L2_274004.prepare_gui = L3_274005

function L3_274005(A0_274022)
  A0_274022.money_widgets = {
    gold = "add_gold_label_button",
    gems = "add_crystals_label_button"
  }
  local L1_274023, L2_274024 = A0_274022.root.findWidget, A0_274022.root, "currency_label_root"
  local L1_274023, L3_274025 = L1_274023(L2_274024, "currency_label_root"), "currency_label_root"
  L1_274023.visible = false
end

L2_274004.prepare_money_widgets = L3_274005

function L3_274005(A0_274026)
  local L1_274027, L2_274028
  L1_274027 = A0_274026.current_chest
  L1_274027 = L1_274027 + 1
  L2_274028 = A0_274026.chests
  L2_274028 = #L2_274028
  L1_274027 = L1_274027 <= L2_274028
  return L1_274027
end

L2_274004.has_next = L3_274005

function L3_274005(A0_274029, ...)
  if A0_274029.state == "finished" then
    A0_274029:on_window_close_pressed()
  else
    A0_274029:skip_animation()
    local L2_274030 = A0_274029.skip_animation
  end
end

L2_274004.on_next_MouseButtonClick = L3_274005

function L3_274005(A0_274031, ...)
  A0_274031:on_window_close_pressed()
end

L2_274004.on_close_MouseButtonClick = L3_274005

function L3_274005(A0_274032)
  local L1_274033 = L2_274004.baseclass.get_chest_anim_data, A0_274032
  local L1_274033, L2_274034 = L1_274033(A0_274032), A0_274032
  L2_274034 = A0_274032.data
  L2_274034 = L2_274034.type
  if L2_274034 then
    L2_274034 = A0_274032.data
    L2_274034 = L2_274034.type
    if L2_274034 == "pets" then
      L1_274033.animation_name = "/images/animations/pet_summon.nxa"
    end
  end
  return L1_274033
end

L2_274004.get_chest_anim_data = L3_274005

function L3_274005(A0_274035)
  local L1_274036 = A0_274035:has_next()
  if L1_274036 then
    A0_274035:open_more_chest()
  else
    local L2_274037 = L2_274004.baseclass.on_window_close_pressed, A0_274035
    L2_274037(A0_274035)
    local L3_274038 = A0_274035
  end
end

L2_274004.on_window_close_pressed = L3_274005

function L3_274005(A0_274039)
  A0_274039.root:findWidget("chest_label").caption = A0_274039:format_chest_name()
  local L1_274040 = A0_274039.root.findWidget, A0_274039.root, "league_label"
  L1_274040 = L1_274040(A0_274039.root, "league_label")
  local L2_274041, L3_274042 = A0_274039:format_chest_league(), A0_274039
  L1_274040.caption = L2_274041
end

L2_274004.update_header = L3_274005

function L3_274005(A0_274043)
  A0_274043.current_chest = A0_274043.current_chest + 1
  A0_274043.rewards = {
    A0_274043.chests[A0_274043.current_chest]
  }
  A0_274043.data = A0_274043.visual_data[A0_274043.current_chest]
  A0_274043:prepare_data()
  A0_274043:update_header()
  if A0_274043.state == "prepare" then
    return
  else
    if A0_274043.fill_items_thread then
      A0_274043.thread:RemoveThread(A0_274043.fill_items_thread)
      A0_274043.fill_items_thread = nil
    end
    A0_274043.state = "prepare"
    A0_274043.fill_items_thread = Sandbox.LuaThread(function()
      A0_274043:drop_out_items()
      A0_274043.drop = A0_274043.full_drop:extract(A0_274043.chests[A0_274043.current_chest])
      A0_274043.chest:load(A0_274043:get_chest_anim_data())
      local L2_274049 = A0_274043.chest._skeleton.data.SetMix, A0_274043.chest._skeleton.data, "chest_opening", "chest_opened_2"
      local L3_274050 = A0_274043.chest._skeleton.data, "chest_opening", "chest_opened_2", 0
      L2_274049(L3_274050, "chest_opening", "chest_opened_2", 0)
      local L4_274051 = "chest_opening"
      L2_274049 = A0_274043.chest
      L2_274049 = L2_274049._skeleton
      A0_274043.skeleton = L2_274049
      L2_274049 = A0_274043
      L3_274050 = L2_274049
      L2_274049 = L2_274049.draw_chest_gui
      L2_274049(L3_274050)
    end)
    local L1_274044, L2_274045 = A0_274043.thread.AddThread, A0_274043.thread, A0_274043.fill_items_thread
    L1_274044(L2_274045, A0_274043.fill_items_thread)
    local L3_274046 = A0_274043.fill_items_thread
  end
end

L2_274004.open_more_chest = L3_274005

function L3_274005(A0_274052, A1_274053)
  local L2_274054 = A0_274052.root.findWidget, A0_274052.root, "background"
  L2_274054 = L2_274054(A0_274052.root, "background")
  local L3_274055 = "shared/gamedata/art/", A1_274053
  L3_274055 = L3_274055 .. A1_274053
  local L4_274056 = application.background_file, L3_274055
  local L4_274056, L5_274057 = L4_274056(L3_274055), L3_274055
  L2_274054.background = L4_274056
end

L2_274004.change_back_image = L3_274005

function L3_274005(A0_274058)
  L2_274004.baseclass.drop_out_items(A0_274058)
  A0_274058.drop:free()
  A0_274058.full_drop:free()
  local L2_274059 = A0_274058.full_drop.free
end

L2_274004.drop_out_items = L3_274005
return L2_274004
