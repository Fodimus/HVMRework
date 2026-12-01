local L0_283148, L9_283157 = require, "utils.common"
L0_283148 = L0_283148(L9_283157)
L9_283157 = require
local L9_283157, L2_283150 = L9_283157("model.defs"), "model.defs"
L2_283150 = require
local L2_283150, L3_283151 = L2_283150("model.constants"), "model.constants"
L3_283151 = require
local L3_283151, L4_283152 = L3_283151("client.context"), "client.context"
L4_283152 = require
local L4_283152, L5_283153 = L4_283152("ui.rewards_fill"), "ui.rewards_fill"
L5_283153 = require
local L5_283153, L6_283154 = L5_283153("client.utils"), "client.utils"
L6_283154 = require
local L6_283154, L7_283155 = L6_283154("window.season_battle.perk_item"), "window.season_battle.perk_item"
L7_283155 = require
L7_283155 = L7_283155("ui.utils")
local L8_283156 = L0_283148.class()

function L8_283156._init(A0_283158, A1_283159, A2_283160)
  A0_283158.window = A1_283159
  A0_283158.info = A2_283160
  A0_283158.layout = "ui/season_battle/rewards_list_item.layout"
end

function L8_283156.createWidget(A0_283161, A1_283162)
  local L5_283166 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_283161.layout, "", A1_283162
  local L5_283166, L6_283167 = L5_283166(MyGUI.LayoutManager.getInstancePtr(), A0_283161.layout, "", A1_283162), MyGUI.LayoutManager.getInstancePtr()
  L5_283166 = L5_283166[1]
  A0_283161.widget = L5_283166
  L5_283166 = A0_283161.widget
  L6_283167 = L5_283166
  L5_283166 = L5_283166.findWidget
  L5_283166 = L5_283166(L6_283167, "cell_area")
  L6_283167 = L7_283155.setup_button_click
  local L4_283165 = L5_283166, function()
    local L0_283168, L1_283169 = A0_283161.window.reward_popup.show, A0_283161.window.reward_popup, A0_283161.widget
    local L3_283171 = A0_283161.widget.findWidget, A0_283161.widget, "reward_container"
    local L3_283171, L4_283172 = L3_283171(A0_283161.widget, "reward_container"), A0_283161.widget
    L4_283172 = A0_283161.info
    L0_283168(L1_283169, L3_283171, L4_283172)
  end
  L6_283167(L4_283165, function()
    local L0_283168, L1_283169 = A0_283161.window.reward_popup.show, A0_283161.window.reward_popup, A0_283161.widget
    local L3_283171 = A0_283161.widget.findWidget, A0_283161.widget, "reward_container"
    local L3_283171, L4_283172 = L3_283171(A0_283161.widget, "reward_container"), A0_283161.widget
    L4_283172 = A0_283161.info
    L0_283168(L1_283169, L3_283171, L4_283172)
  end)
  L6_283167 = A0_283161.widget
  return L6_283167
end

function L8_283156.get_pass_image(A0_283173, A1_283174)
  local L2_283175, L3_283176
  L2_283175 = A1_283174.level_name
  L3_283176 = images
  L3_283176 = L3_283176.icons
  L3_283176 = L3_283176.season_battle
  local L4_283177 = L2_283175, "_pass"
  local L4_283177, L5_283178 = L4_283177 .. "_pass", "_pass"
  L3_283176 = L3_283176[L4_283177]
  return L3_283176
end

function L8_283156.updateWidget(A0_283179, A1_283180)
  local L2_283181 = A1_283180.findWidget, A1_283180, "title"
  L2_283181 = L2_283181(A1_283180, "title")
  local L3_283182 = A1_283180.findWidget, A1_283180, "reward_container"
  L3_283182 = L3_283182(A1_283180, "reward_container")
  local L4_283183, L5_283184 = A1_283180.findWidget, A1_283180, "pass"
  L4_283183 = L4_283183(L5_283184, "pass")
  L5_283184 = {}
  L5_283184.template = "medium"
  L5_283184.amount = A0_283179.info.amount or 1
  L4_283183.image = A0_283179:get_pass_image(A0_283179.info)
  local L6_283185 = math.floor, L4_283183.width
  L6_283185 = L6_283185(L4_283183.width * (1 + L4_283183.width / L4_283183.image.Width))
  L6_283185 = L6_283185 + 3
  L4_283183.position = {
    L6_283185,
    L4_283183.position.top
  }
  if A0_283179.info.reward_type == L2_283150.reward_type.avatar then
    L2_283181.caption = TRSTR["season_battle.unique_avatar"]
    L5_283184.multistate = 1
  elseif A0_283179.info.reward_type == L2_283150.reward_type.item then
    L2_283181.caption = L5_283153.get_item_name(A0_283179.info.reward_id)
  elseif A0_283179.info.reward_type == L2_283150.reward_type.relic_socket_coins then
    L2_283181.caption = TRSTR["relic_socket_coins.name"]
  elseif A0_283179.info.reward_type == L2_283150.reward_type.energy or A0_283179.info.reward_type == L2_283150.reward_type.relic_coins or A0_283179.info.reward_type == L2_283150.reward_type.elixir or A0_283179.info.reward_type == L2_283150.reward_type.sign_chaos or A0_283179.info.reward_type == L2_283150.reward_type.sign_order or A0_283179.info.reward_type == L2_283150.reward_type.sign_nature or A0_283179.info.reward_type == L2_283150.reward_type.sign_darkness or A0_283179.info.reward_type == L2_283150.reward_type.sign_soul or A0_283179.info.reward_type == L2_283150.reward_type.pet_coins or A0_283179.info.reward_type == L2_283150.reward_type.pet_fragments then
    L2_283181.caption = TRSTR[L2_283150.reward_type._tostring[A0_283179.info.reward_type]]
  elseif A0_283179.info.reward_type == L2_283150.extra_reward_type.skin then
    L2_283181.caption = TRSTR["hero_skin." .. L2_283150.skin_types._tostring[L1_283149.skins.by_id[A0_283179.info.reward_id].type] .. "_skin"]
  elseif A0_283179.info.reward_type == L2_283150.extra_reward_type.perk then
    L2_283181.caption = TRSTR["perks." .. L1_283149.perks.by_id[A0_283179.info.reward_id].name .. ".title"]
    if L1_283149.perks.by_id[A0_283179.info.reward_id].name == "bank_capacity" then
      goto lbl_278
    end
    local L11_283190 = L1_283149.perks.by_id[A0_283179.info.reward_id], L3_283151.instance.model.perks:get_max_level(L1_283149.perks.by_id[A0_283179.info.reward_id].name), L6_283154.format_modifier, L1_283149.perks.by_id[A0_283179.info.reward_id], math.min, L3_283151.instance.model.perks:get_max_level(L1_283149.perks.by_id[A0_283179.info.reward_id].name)
    local L12_283191 = L3_283151.instance.model.perks:get_max_level(L1_283149.perks.by_id[A0_283179.info.reward_id].name), L6_283154.format_modifier, L1_283149.perks.by_id[A0_283179.info.reward_id], math.min, L3_283151.instance.model.perks:get_max_level(L1_283149.perks.by_id[A0_283179.info.reward_id].name), A0_283179.info
    local L13_283192 = L6_283154.format_modifier
    repeat
      L13_283192 = L13_283192(L1_283149.perks.by_id[A0_283179.info.reward_id], math.min(L3_283151.instance.model.perks:get_max_level(L1_283149.perks.by_id[A0_283179.info.reward_id].name), A0_283179.info.level))
      L5_283184.modifier = L13_283192
      do break end -- pseudo-goto
      L11_283190 = A0_283179.info
      L11_283190 = L11_283190.reward_type
      L12_283191 = L2_283150.extra_reward_type
      L12_283191 = L12_283191.pair_chest
      if L11_283190 == L12_283191 then
        L11_283190 = TRSTR
        L11_283190 = L11_283190.pair_chest
        L2_283181.caption = L11_283190
      else
        L11_283190 = A0_283179.info
        L11_283190 = L11_283190.reward_type
        L12_283191 = L2_283150.extra_reward_type
        L12_283191 = L12_283191.skin_chest
        if L11_283190 == L12_283191 then
          L11_283190 = TRSTR
          L12_283191 = "chest."
          L13_283192 = A0_283179.info
          L13_283192 = L13_283192.reward_tag
          L12_283191 = L12_283191 .. L13_283192 .. ".name"
          L11_283190 = L11_283190[L12_283191]
          L2_283181.caption = L11_283190
        else
          L11_283190 = A0_283179.info
          L11_283190 = L11_283190.reward_type
          L12_283191 = L2_283150.extra_reward_type
          L12_283191 = L12_283191.relic
          if L11_283190 == L12_283191 then
            L11_283190 = L5_283153.get_relic_name
            L12_283191 = A0_283179.info
            L12_283191 = L12_283191.reward_id
            L11_283190 = L11_283190(L12_283191)
            L2_283181.caption = L11_283190
          else
            L11_283190 = A0_283179.info
            L11_283190 = L11_283190.reward_type
            L12_283191 = L2_283150.extra_reward_type
            L12_283191 = L12_283191.battle_pass_unlock
            if L11_283190 == L12_283191 then
              L11_283190 = TRSTR
              L12_283191 = "season_battle."
              L13_283192 = A0_283179.info
              L13_283192 = L13_283192.reward_tag
              L12_283191 = L12_283191 .. L13_283192
              L11_283190 = L11_283190[L12_283191]
              L2_283181.caption = L11_283190
            else
              L11_283190 = A0_283179.info
              L11_283190 = L11_283190.reward_type
              if not L11_283190 then
                L11_283190 = A0_283179.info
                L11_283190 = L11_283190.is_fake
                if L11_283190 then
                  L11_283190 = TRSTR
                  L12_283191 = "perks."
                  L13_283192 = A0_283179.info
                  L13_283192 = L13_283192.name
                  L12_283191 = L12_283191 .. L13_283192 .. ".title"
                  L11_283190 = L11_283190[L12_283191]
                  L2_283181.caption = L11_283190
              end
              else
                L11_283190 = A0_283179.info
                L11_283190 = L11_283190.reward_type
                L12_283191 = L2_283150.extra_reward_type
                L12_283191 = L12_283191.rune_rnd
                if L11_283190 == L12_283191 then
                  L11_283190 = TRSTR
                  L11_283190 = L11_283190["rnd_rune.name"]
                  L2_283181.caption = L11_283190
                end
              end
            end
          end
        end
      end
    until true
  end
  ::lbl_278::
  L12_283191 = L3_283182
  L11_283190 = L3_283182.destroyAllChilds
  L11_283190(L12_283191)
  L11_283190 = L4_283152.fill_season_reward
  L12_283191 = L3_283182
  L13_283192 = A0_283179.info
  local L11_283190, L10_283189 = L11_283190(L12_283191, L13_283192, L5_283184), L5_283184
  if L11_283190 then
    L12_283191 = A0_283179.info
    L12_283191 = L12_283191.reward_type
    L13_283192 = L2_283150.extra_reward_type
    L13_283192 = L13_283192.rune_rnd
    if L12_283191 == L13_283192 then
      L12_283191 = L11_283190.position
      L12_283191.top = 3
      L11_283190.position = L12_283191
    end
  end
end

return L8_283156
