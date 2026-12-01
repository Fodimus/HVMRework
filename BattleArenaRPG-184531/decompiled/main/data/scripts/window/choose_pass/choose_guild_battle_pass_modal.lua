local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_pass_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.battle_pass.reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.guild.battle_pass.skin_rnd_list_reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.guild.battle_pass.relic_rnd_reward_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.relic_cell"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "choose_guild_battle_pass_modal"

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/choose_pass/guild_choose_pass_window.layout"
  A0_2._pass_level = A1_2
  A0_2._legend_amount = 0
  A0_2._legend_stone = nil
  L2_2 = {}
  A0_2.skin_rnd_rewards_list = L2_2
  A0_2.epic_skin_reward = nil
  A0_2.relic_reward = nil
  L2_2 = {}
  A0_2.relics_rnd_rewards_list = L2_2
  L2_2 = {}
  A0_2.relic_socket_coins = L2_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_rewards_data
  L1_2(L2_2)
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L1_2 = L10_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skin_rnd_reward_popup = L1_2
  L1_2 = L11_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L4_2 = "guild_bp"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.relic_rnd_reward_popup = L1_2
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2._legend_amount = 0
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_defs_list
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.pass_level
    L8_2 = A0_2._pass_level
    if L7_2 == L8_2 then
      L7_2 = L6_2.reward_type
      L8_2 = L3_1.extra_reward_type
      L8_2 = L8_2.skin
      if L7_2 == L8_2 then
        A0_2.epic_skin_reward = L6_2
      end
      L7_2 = L6_2.reward_type
      L8_2 = L3_1.extra_reward_type
      L8_2 = L8_2.legend_soul_stone_rnd
      if L7_2 == L8_2 then
        L7_2 = L6_2.id
        A0_2._legend_stone = L7_2
        L7_2 = A0_2._legend_amount
        L8_2 = L6_2.reward_amount
        L9_2 = L6_2.reward_variants
        if not L9_2 then
          L9_2 = 1
        end
        L8_2 = L8_2 * L9_2
        L7_2 = L7_2 + L8_2
        A0_2._legend_amount = L7_2
      end
      L7_2 = L6_2.reward_type
      L8_2 = L3_1.extra_reward_type
      L8_2 = L8_2.skin_rnd
      if L7_2 == L8_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A0_2.skin_rnd_rewards_list
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
      L7_2 = L6_2.reward_type
      L8_2 = L3_1.extra_reward_type
      L8_2 = L8_2.relic
      if L7_2 == L8_2 then
        A0_2.relic_reward = L6_2
      end
      L7_2 = L6_2.reward_type
      L8_2 = L3_1.extra_reward_type
      L8_2 = L8_2.relic_rnd
      if L7_2 == L8_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A0_2.relics_rnd_rewards_list
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
      L7_2 = L6_2.reward_type
      L8_2 = L3_1.reward_type
      L8_2 = L8_2.relic_socket_coins
      if L7_2 == L8_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A0_2.relic_socket_coins
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
    end
  end
end

L14_1.fill_rewards_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_relic
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass_rewards
  L1_2(L2_2)
end

L14_1.fill_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.guild_battle_pass
  L3_2 = L2_2
  L2_2 = L2_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    A0_2._action_end_time = 0
  else
    L3_2 = L2_2.to
    A0_2._action_end_time = L3_2
  end
end

L14_1.set_action_time = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.by_level
  L3_2 = A0_2._pass_level
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.donate_id
  return L2_2
end

L14_1.pass_donate_id = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.by_level
  L3_2 = A0_2._pass_level
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.advanced_donate_id
  return L2_2
end

L14_1.advance_pass_donate_id = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = L4_1.guild_bp_pass_rewards
  L2_2 = L2_2.by_donate_id
  L2_2 = L2_2[A1_2]
  return L2_2
end

L14_1.pass_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = images
  L1_2 = L1_2.guild_battle_pass
  L2_2 = A0_2._pass_level
  L3_2 = "_pass"
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  L2_2 = nil
  return L1_2, L2_2
end

L14_1.pass_icon = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L4_2 = L14_1.baseclass
  L4_2 = L4_2.fill_pass
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = TRSTR
  L5_2 = "guild_bp."
  L6_2 = A0_2._pass_level
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "descr"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "guild_bp.pass.descr_1_"
  L8_2 = A0_2._pass_level
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L5_2.visible = true
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "title"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L4_2
  L7_2 = A1_2.name
  if L7_2 == "advance_pass" then
    L7_2 = TRSTR
    L8_2 = "guild_bp.advance_"
    L9_2 = A0_2._pass_level
    L10_2 = "_pass"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2 = L7_2[L8_2]
    L6_2.caption = L7_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "pass_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.left
  L10_2 = 52
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L8_2 = A0_2._pass_level
  if L8_2 == "golden" then
    L8_2 = L2_1.instance
    L9_2 = L8_2.model
    L9_2 = L9_2.guild_battle_pass
    L10_2 = L9_2
    L9_2 = L9_2.get_modifier_by_donate_id
    L11_2 = A2_2
    L12_2 = A0_2._pass_level
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = A1_2
    L10_2 = A1_2.findWidget
    L12_2 = "personal_bonus"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "guild_bonus"
    L11_2 = L11_2(L12_2, L13_2)
    if L9_2 then
      L12_2 = "x"
      L13_2 = L9_2
      L12_2 = L12_2 .. L13_2
      if L12_2 then
        goto lbl_69
      end
    end
    L12_2 = ""
    ::lbl_69::
    L10_2.caption = L12_2
    if L9_2 then
      L12_2 = "x"
      L13_2 = L9_2
      L12_2 = L12_2 .. L13_2
      if L12_2 then
        goto lbl_78
      end
    end
    L12_2 = ""
    ::lbl_78::
    L11_2.caption = L12_2
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "rewards_text"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = MyGUI
    L13_2 = L13_2.IntPoint
    L14_2 = L12_2.left
    L15_2 = 131
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.position = L13_2
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L15_2 = L15_2["guild_bp.pass.descr_4"]
    L14_2.bonus = L9_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L12_2.caption = L13_2
  else
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "guild_bonus"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "personal_bonus"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "guild_progress_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "personal_progress_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L9_2 = A0_2
    L8_2 = A0_2.get_pass_rewards
    L10_2 = A2_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = ""
    L10_2 = L2_1.instance
    L11_2 = L10_2.model
    L11_2 = L11_2.guild_battle_pass
    L12_2 = ipairs
    L13_2 = L8_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L3_1.reward_type
      L17_2 = L17_2._tostring
      L18_2 = L16_2.type
      L17_2 = L17_2[L18_2]
      L18_2 = "#ffffff"
      L19_2 = L16_2.amount
      L21_2 = L11_2
      L20_2 = L11_2.get_modifier
      L22_2 = L17_2
      L20_2 = L20_2(L21_2, L22_2)
      if L20_2 then
        L18_2 = "#67EF54"
        L22_2 = L11_2
        L21_2 = L11_2.apply_modifier
        L23_2 = L19_2
        L24_2 = L20_2
        L21_2 = L21_2(L22_2, L23_2, L24_2)
        L19_2 = L21_2
      end
      L21_2 = L9_2
      L22_2 = L18_2
      L23_2 = "  +"
      L24_2 = L12_1.int_to_string
      L25_2 = L19_2
      L24_2 = L24_2(L25_2)
      L9_2 = L21_2 .. L22_2 .. L23_2 .. L24_2
      L21_2 = L9_2
      L22_2 = "#ffffff"
      L24_2 = A0_2
      L23_2 = A0_2.get_reward_icon
      L25_2 = L16_2.type
      L23_2 = L23_2(L24_2, L25_2)
      L9_2 = L21_2 .. L22_2 .. L23_2
    end
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "rewards_text"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.caption = L9_2
  end
end

L14_1.fill_pass = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = nil
  L2_2 = A0_2.epic_skin_reward
  if L2_2 then
    L2_2 = A0_2.epic_skin_reward
    L1_2 = L2_2.reward_id
  end
  if not L1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "hero_container"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    return
  end
  L2_2 = L4_1.skins
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L7_1.skin_type_to_color
  L4_2 = L2_2.type
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "skin_type"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = L7_1.get_skin_name
  L7_2 = L2_2.id
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.get_hero_name
  L6_2 = L2_2.hero_id
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_scene"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "anim_scene_w"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.type
  L7_2 = L3_1.skin_types
  L7_2 = L7_2.epic
  if L6_2 == L7_2 then
    L6_2 = "purple_glow.nxa"
    if L6_2 then
      goto lbl_61
    end
  end
  L6_2 = "green_glow.nxa"
  ::lbl_61::
  L7_2 = L2_2.skelet
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "tap_hero"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2
  L8_2 = L8_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = L2_2
    L0_3(L1_3, L2_3)
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = Sandbox
  L8_2 = L8_2.ContainerBlend
  L8_2 = L8_2()
  L10_2 = L8_2
  L9_2 = L8_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = L7_1.get_skelet_fly_tr
  L11_2 = L7_2
  L10_2 = L10_2(L11_2)
  L11_2 = L4_2.height
  L11_2 = L10_2 * L11_2
  L12_2 = Sandbox
  L12_2 = L12_2.Vector2f
  L13_2 = L4_2.width
  L13_2 = L13_2 * 0.5
  L14_2 = L4_2.height
  L14_2 = L14_2 * 0.75
  L14_2 = L14_2 + L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.Translate = L12_2
  L12_2 = L8_1.load_skeleton_animation
  L13_2 = {}
  L13_2.skelet = L7_2
  L14_2 = L4_1
  L15_2 = L14_2
  L14_2 = L14_2.get_animations_info
  L16_2 = L7_2
  L14_2 = L14_2(L15_2, L16_2)
  L14_2 = L14_2.scale
  L14_2 = L14_2 * 1.3
  L13_2.scale = L14_2
  L13_2.shared = true
  L12_2 = L12_2(L13_2)
  L13_2 = A0_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L12_2.controller
  L13_2(L14_2, L15_2)
  L13_2 = Sandbox
  L13_2 = L13_2.Container
  L13_2 = L13_2()
  L15_2 = L13_2
  L14_2 = L13_2.GetTransformModificator
  L14_2 = L14_2(L15_2)
  L15_2 = Sandbox
  L15_2 = L15_2.Vector2f
  L16_2 = L4_2.width
  L16_2 = L16_2 * 0.5
  L17_2 = L4_2.height
  L17_2 = L17_2 * 0.5
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.Translate = L15_2
  L15_2 = L8_1.load_skeleton_animation
  L16_2 = {}
  L16_2.scale = 0.2
  L17_2 = "/images/animations/"
  L18_2 = L6_2
  L17_2 = L17_2 .. L18_2
  L16_2.skelet = L17_2
  L16_2.shared = true
  L15_2 = L15_2(L16_2)
  L16_2 = A0_2.thread
  L17_2 = L16_2
  L16_2 = L16_2.AddThread
  L18_2 = L15_2.controller
  L16_2(L17_2, L18_2)
  L16_2 = L12_2.controller
  L17_2 = L16_2
  L16_2 = L16_2.StartAnimation
  L18_2 = "Idle"
  L19_2 = 0
  L16_2(L17_2, L18_2, L19_2)
  L16_2 = L15_2.controller
  L17_2 = L16_2
  L16_2 = L16_2.StartAnimation
  L18_2 = "Start"
  L19_2 = 0
  L16_2(L17_2, L18_2, L19_2)
  A0_2.animation = L12_2
  L5_2.object = L13_2
  L17_2 = L13_2
  L16_2 = L13_2.AddObject
  L18_2 = L15_2.container
  L16_2(L17_2, L18_2)
  L4_2.object = L8_2
  L16_2 = L6_1.create_delayed_container
  L17_2 = {}
  L18_2 = {}
  L19_2 = 0
  L20_2 = -50
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L17_2.pos = L18_2
  L16_2 = L16_2(L17_2)
  L18_2 = L16_2
  L17_2 = L16_2.AddObject
  L19_2 = L12_2.container
  L17_2(L18_2, L19_2)
  L18_2 = L8_2
  L17_2 = L8_2.AddObject
  L19_2 = L16_2
  L17_2(L18_2, L19_2)
end

L14_1.fill_hero = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "relics_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = nil
  L3_2 = A0_2.epic_skin_reward
  if L3_2 then
    L2_2 = nil
  else
    L3_2 = A0_2.relic_reward
    if L3_2 then
      L3_2 = A0_2.relic_reward
      L2_2 = L3_2.reward_id
    end
  end
  if not L2_2 then
    L1_2.visible = false
    return
  end
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "relic_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/relic/item_big_reward.layout"
  L7_2 = ""
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = L13_1.fill_layout
  L6_2 = L4_2
  L7_2 = {}
  L7_2.id = L2_2
  L7_2.tag = "any"
  L5_2(L6_2, L7_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "relic_title"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L7_1.get_relic_name
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "relic_descr"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L7_1.get_relic_descr
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L7_2 = "\n"
  L8_2 = "#0fe7ff"
  L9_2 = L7_1.get_relic_effect_descr
  L10_2 = L2_2
  L11_2 = true
  L9_2 = L9_2(L10_2, L11_2)
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  L5_2.caption = L6_2
end

L14_1.fill_relic = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = A0_2.animation
    L3_2 = L4_1.units
    L3_2 = L3_2.by_id
    L4_2 = A1_2.hero_id
    L3_2 = L3_2[L4_2]
    if L2_2 and L3_2 then
      L4_2 = L3_2.tap_preview_anim
      if L4_2 == "" then
        L4_2 = "Cheer"
        if L4_2 then
          goto lbl_20
        end
      end
      L4_2 = L3_2.tap_preview_anim
      ::lbl_20::
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.StartAnimation
      L7_2 = L4_2
      L8_2 = 1
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.AddAnimation
      L7_2 = "Idle"
      L8_2 = 0
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L14_1.on_hero_click = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reward_header"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = 0
  L5_2 = L1_2.top
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.position = L3_2
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = 220
  L5_2 = L1_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.size = L3_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = A0_2.skin_rnd_rewards_list
  L6_2 = #L6_2
  if 0 < L6_2 then
    L7_2 = L1_2
    L6_2 = L1_2.createWidget
    L8_2 = "Widget"
    L9_2 = "ng_common_image_skin"
    L10_2 = MyGUI
    L10_2 = L10_2.IntCoord
    L11_2 = 0
    L12_2 = 0
    L13_2 = 48
    L14_2 = 48
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L12_2 = "Center"
    L11_2 = L11_2(L12_2)
    L12_2 = ""
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L7_2 = L5_1.fill_guild_bp_reward
    L8_2 = L6_2
    L9_2 = {}
    L10_2 = A0_2.skin_rnd_rewards_list
    L10_2 = L10_2[1]
    L10_2 = L10_2.reward_id
    L9_2.reward_id = L10_2
    L10_2 = L3_1.extra_reward_type
    L10_2 = L10_2.skin_rnd
    L9_2.reward_type = L10_2
    L7_2(L8_2, L9_2)
    L7_2 = {}
    L8_2 = {}
    L9_2 = A0_2.skin_rnd_rewards_list
    L9_2 = L9_2[1]
    L9_2 = L9_2.reward_type
    L8_2.reward_type = L9_2
    L9_2 = A0_2.skin_rnd_rewards_list
    L9_2 = L9_2[1]
    L9_2 = L9_2.reward_id
    L8_2.reward_id = L9_2
    L9_2 = A0_2.skin_rnd_rewards_list
    L9_2 = L9_2[1]
    L9_2 = L9_2.reward_amount
    L8_2.reward_amount = L9_2
    L7_2.def = L8_2
    L8_2 = {}
    L7_2.extra_skin_rnd_reward_list = L8_2
    L8_2 = 2
    L9_2 = A0_2.skin_rnd_rewards_list
    L9_2 = #L9_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L7_2.extra_skin_rnd_reward_list
      L14_2 = A0_2.skin_rnd_rewards_list
      L14_2 = L14_2[L11_2]
      L14_2 = L14_2.reward_id
      L12_2(L13_2, L14_2)
    end
    L9_2 = L6_2
    L8_2 = L6_2.eventMouseButtonClick
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2.skin_rnd_reward_popup
      L2_3 = L1_3
      L1_3 = L1_3.show
      L3_3 = A0_3
      L4_3 = L7_2
      L5_3 = {}
      L5_3.skip_bnt = true
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L8_2(L9_2, L10_2)
    L6_2.inheritsPick = false
    L4_2[0] = L6_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L3_2
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
  end
  L6_2 = A0_2._legend_stone
  if L6_2 then
    L6_2 = A0_2._legend_amount
    if 0 < L6_2 then
      L7_2 = L1_2
      L6_2 = L1_2.createWidget
      L8_2 = "Widget"
      L9_2 = "ng_common_image_skin"
      L10_2 = MyGUI
      L10_2 = L10_2.IntCoord
      L11_2 = 0
      L12_2 = 0
      L13_2 = 44
      L14_2 = 44
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      L11_2 = MyGUI
      L11_2 = L11_2.Align
      L12_2 = "Center"
      L11_2 = L11_2(L12_2)
      L12_2 = ""
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L7_2 = L5_1.fill_guild_bp_reward
      L8_2 = L6_2
      L9_2 = {}
      L10_2 = A0_2._legend_amount
      L9_2.reward_amount = L10_2
      L10_2 = L3_1.extra_reward_type
      L10_2 = L10_2.legend_soul_stone_rnd
      L9_2.reward_type = L10_2
      L10_2 = {}
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L7_2
      L8_2 = L7_2.findWidget
      L10_2 = "reward"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = MyGUI
      L9_2 = L9_2.IntSize
      L10_2 = 40
      L11_2 = 40
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.size = L9_2
      L9_2 = MyGUI
      L9_2 = L9_2.IntPoint
      L10_2 = 6
      L11_2 = 6
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.position = L9_2
      L9_2 = {}
      L10_2 = {}
      L11_2 = L3_1.extra_reward_type
      L11_2 = L11_2.legend_soul_stone_rnd
      L10_2.reward_type = L11_2
      L11_2 = A0_2._legend_stone
      L10_2.reward_id = L11_2
      L11_2 = A0_2._legend_amount
      L10_2.reward_amount = L11_2
      L9_2.def = L10_2
      if L7_2 then
        L10_2 = L6_1.setup_button_click
        L11_2 = L6_2
        
        function L12_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2.reward_popup
          L1_3 = L0_3
          L0_3 = L0_3.show
          L2_3 = L6_2
          L3_3 = L9_2
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L10_2(L11_2, L12_2)
      end
      L6_2.inheritsPick = false
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L6_2
      L10_2(L11_2, L12_2)
      L4_2[1] = L6_2
    end
  end
  L6_2 = A0_2.epic_skin_reward
  if L6_2 then
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/player_cell/skin_medium_reward.layout"
    L9_2 = ""
    L10_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L7_2 = L4_1.skins
    L7_2 = L7_2.by_id
    L8_2 = A0_2.epic_skin_reward
    L8_2 = L8_2.reward_id
    L7_2 = L7_2[L8_2]
    L9_2 = L6_2
    L8_2 = L6_2.findSkinWidget
    L10_2 = "hero_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L6_1.get_avatar_image
    L10_2 = L7_2.icon
    L9_2 = L9_2(L10_2)
    L8_2.image = L9_2
    L9_2 = L6_2
    L8_2 = L6_2.findSkinWidget
    L10_2 = "hero_frame"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L7_1.skin_type_to_color
      L10_2 = L7_2.type
      L9_2 = L9_2(L10_2)
      L8_2.colour = L9_2
    end
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = 0
    L11_2 = -4
    L9_2 = L9_2(L10_2, L11_2)
    L6_2.position = L9_2
    L9_2 = {}
    L10_2 = {}
    L11_2 = A0_2.epic_skin_reward
    L11_2 = L11_2.reward_type
    L10_2.reward_type = L11_2
    L11_2 = A0_2.epic_skin_reward
    L11_2 = L11_2.reward_id
    L10_2.reward_id = L11_2
    L11_2 = A0_2.epic_skin_reward
    L11_2 = L11_2.reward_amount
    L10_2.reward_amount = L11_2
    L9_2.def = L10_2
    L11_2 = L6_2
    L10_2 = L6_2.eventMouseButtonClick
    
    function L12_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2.reward_popup
      L2_3 = L1_3
      L1_3 = L1_3.show
      L3_3 = A0_3
      L4_3 = L9_2
      L5_3 = {}
      L5_3.skip_bnt = true
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L10_2(L11_2, L12_2)
    L6_2.inheritsPick = false
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L6_2
    L10_2(L11_2, L12_2)
    L4_2[2] = L6_2
  end
  L6_2 = A0_2.relics_rnd_rewards_list
  L6_2 = #L6_2
  if 0 < L6_2 then
    L7_2 = L1_2
    L6_2 = L1_2.createWidget
    L8_2 = "ItemWidget"
    L9_2 = "nx_relic_51"
    L10_2 = MyGUI
    L10_2 = L10_2.IntCoord
    L11_2 = 0
    L12_2 = 0
    L13_2 = 44
    L14_2 = 44
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L12_2 = "Center"
    L11_2 = L11_2(L12_2)
    L12_2 = ""
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L7_2 = A0_2.relics_rnd_rewards_list
    L7_2 = L7_2[1]
    L7_2 = L7_2.reward_id
    L8_2 = L4_1.relics_random_lists
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.relics
    L9_2 = L9_2.by_variant
    L9_2 = L9_2[1]
    L9_2 = L9_2.relic
    L10_2 = L13_1.fill_layout
    L11_2 = L6_2
    L12_2 = {}
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L13_2 = L9_2.tag
    L12_2.tag = L13_2
    L13_2 = nil
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L7_1.get_relic_icon
    L11_2 = "random_relic"
    L10_2 = L10_2(L11_2)
    L6_2.image = L10_2
    L6_2.inheritsPick = false
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L6_2
    L10_2(L11_2, L12_2)
    L4_2[3] = L6_2
    L11_2 = L6_2
    L10_2 = L6_2.eventMouseButtonClick
    
    function L12_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = L5_1.get_popup_reward_info
      L2_3 = {}
      L3_3 = L3_1.extra_reward_type
      L3_3 = L3_3.relic_rnd
      L2_3.type = L3_3
      L3_3 = A0_2.relics_rnd_rewards_list
      L3_3 = L3_3[1]
      L3_3 = L3_3.reward_id
      L2_3.id = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = A0_2.relic_rnd_reward_popup
      L3_3 = L2_3
      L2_3 = L2_3.update_info
      L4_3 = L1_3
      L2_3(L3_3, L4_3)
      L2_3 = A0_2.relic_rnd_reward_popup
      L2_3 = L2_3.root
      L3_3 = L2_3
      L2_3 = L2_3.show_on_widget
      L4_3 = A0_3
      L2_3(L3_3, L4_3)
    end
    
    L10_2(L11_2, L12_2)
  end
  L6_2 = A0_2.relic_socket_coins
  L6_2 = L6_2[1]
  if L6_2 then
    L6_2 = {}
    L6_2.reward_amount = 0
    L7_2 = L3_1.reward_type
    L7_2 = L7_2.relic_socket_coins
    L6_2.reward_type = L7_2
    L7_2 = ipairs
    L8_2 = A0_2.relic_socket_coins
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L6_2.reward_amount
      L13_2 = L11_2.reward_amount
      L12_2 = L12_2 + L13_2
      L6_2.reward_amount = L12_2
    end
    L8_2 = L1_2
    L7_2 = L1_2.createWidget
    L9_2 = "Widget"
    L10_2 = "PanelEmpty"
    L11_2 = MyGUI
    L11_2 = L11_2.IntCoord
    L12_2 = 0
    L13_2 = 0
    L14_2 = 52
    L15_2 = 52
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = MyGUI
    L12_2 = L12_2.Align
    L13_2 = "Center"
    L12_2 = L12_2(L13_2)
    L13_2 = ""
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L8_2 = L5_1.fill_guild_bp_reward
    L9_2 = L7_2
    L10_2 = L6_2
    L11_2 = {}
    L8_2(L9_2, L10_2, L11_2)
    L7_2.inheritsPick = false
    L8_2 = L6_1.setup_button_click
    L9_2 = L7_2
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2.reward_popup
      L1_3 = L0_3
      L0_3 = L0_3.show
      L2_3 = L7_2
      L3_3 = {}
      L4_3 = L6_2
      L3_3.def = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L3_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L4_2[4] = L7_2
    L5_2[4] = -6
  end
  L6_2 = 5
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L3_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.width
    L13_2 = L7_2 + L13_2
    L7_2 = L13_2 + L6_2
  end
  L7_2 = L7_2 - L6_2
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = L1_2.width
  L9_2 = L9_2 - L7_2
  L9_2 = L9_2 * 0.5
  L8_2 = L8_2(L9_2)
  if L8_2 < 0 then
    L8_2 = 0
  end
  L9_2 = 0
  L10_2 = 4
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L4_2[L12_2]
    if L13_2 then
      L14_2 = L5_2[L12_2]
      if not L14_2 then
        L14_2 = 0
      end
      L15_2 = MyGUI
      L15_2 = L15_2.IntPoint
      L16_2 = L8_2 + L14_2
      L17_2 = L13_2.top
      L15_2 = L15_2(L16_2, L17_2)
      L13_2.position = L15_2
      L15_2 = L13_2.width
      L15_2 = L8_2 + L15_2
      L8_2 = L15_2 + L6_2
    end
  end
end

L14_1.fill_pass_rewards = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.extra_reward_type
  L2_2 = L2_2.season_battle_progress
  if A1_2 == L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2.icon_season_progress
    return L2_2
  end
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.get_reward_icon
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L14_1.get_reward_icon = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass
  L2_2 = L1_2
  L1_2 = L1_2.get_next_pass_level
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._pass_level
  if not L2_2 or not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._pass_level
  if L1_2 ~= L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L14_1.is_buy_available = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.skin_rnd_reward_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.relic_rnd_reward_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L15_1
return L14_1
