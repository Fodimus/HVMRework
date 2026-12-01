local L0_100718, L8_100726, L9_100727 = require, "utils.common", nil
L0_100718 = L0_100718(L8_100726)
L8_100726 = require
L9_100727 = "client.context"
L8_100726 = L8_100726(L9_100727)
L9_100727 = require
local L9_100727, L3_100721 = L9_100727("isometric_battle.tutorial.minigame_tower_unit"), "isometric_battle.tutorial.minigame_tower_unit"
L3_100721 = require
local L3_100721, L4_100722 = L3_100721("isometric_battle.tutorial.minigame_tower"), "isometric_battle.tutorial.minigame_tower"
L4_100722 = require
local L4_100722, L5_100723 = L4_100722("model.defs"), "model.defs"
L5_100723 = require
L5_100723 = L5_100723("battle.minigame_tower.minigame_tower_battle")
local L6_100724 = L0_100718.class, L5_100723
local L6_100724, L7_100725 = L6_100724(L5_100723), L5_100723
L7_100725 = 1

function L6_100724.load_hero(A0_100728)
  local L1_100729, L2_100730 = L1_100719.instance.model.heroes[L7_100725]:dump(), L1_100719.instance.model.heroes[L7_100725]
  L2_100730 = L1_100729.active_skin
  if L2_100730 then
    L2_100730 = L4_100722.skins
    L2_100730 = L2_100730.by_id
    L2_100730 = L2_100730[L1_100729.active_skin]
    if L2_100730 then
      goto lbl_18
    end
  end
  L2_100730 = nil
  ::lbl_18::
  local L3_100731 = L2_100720, L1_100729
  L3_100731 = L3_100731(L1_100729, {
    hp = A0_100728.data.hero_attack_value,
    scale = L8_100726,
    pos = A0_100728:hero_start_pos(),
    is_player = true,
    skelet = L2_100730 and L2_100730.skelet or nil
  })
  L3_100731:put_to_scene(A0_100728)
  L3_100731:start_animation("Idle", true)
  local L7_100735 = L3_100731.start_animation
  L7_100735 = table
  L7_100735 = L7_100735.insert
  local L5_100733 = A0_100728.units, L3_100731
  L7_100735(L5_100733, L3_100731)
  local L6_100734 = L3_100731
  return L3_100731
end

function L6_100724.present(A0_100736, A1_100737)
  A0_100736.root_container = A1_100737
  A0_100736._background_img = {
    file = application.background_file("gamedata/art/backgrounds/bg_minigame_tower")
  }
  A0_100736:load_background()
  A0_100736:on_resize()
  A1_100737:AddObject(A0_100736.background_container)
  A1_100737:AddObject(A0_100736.root)
  local L4_100740 = A1_100737.AddObject
  L4_100740 = L3_100721
  L4_100740 = L4_100740(A0_100736)
  A0_100736.tower = L4_100740
  L4_100740 = A0_100736.tower
  L4_100740 = L4_100740.load
  L4_100740(L4_100740)
  L4_100740 = A0_100736.load_hero
  L4_100740 = L4_100740(A0_100736)
  A0_100736.hero = L4_100740
  L4_100740 = A0_100736.align_objects
  L4_100740(A0_100736)
  local L3_100739 = A0_100736
end

return L6_100724
