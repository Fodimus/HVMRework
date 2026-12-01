local L0_259577, L3_259580, L4_259581 = require, "utils.common", nil
L0_259577 = L0_259577(L3_259580)
L3_259580 = require
L4_259581 = "client.context"
L3_259580 = L3_259580(L4_259581)
L4_259581 = L0_259577.class
L4_259581 = L4_259581()

function L4_259581._init(A0_259582, A1_259583, A2_259584)
  A0_259582.window = A1_259583
  A0_259582.guild_id = A2_259584
  A0_259582.view = nil
  local L3_259585, L4_259586 = L1_259578.instance.guild.set_event_delegate, L1_259578.instance.guild, A0_259582
  L3_259585(L4_259586, A0_259582)
  local L5_259587 = A0_259582
end

function L4_259581.setup_tab(A0_259588, A1_259589)
  A0_259588.view = A1_259589
end

function L4_259581.is_my_guild(A0_259590)
  local L2_259591 = L1_259578.instance.guild.is_my_guild, L1_259578.instance.guild, A0_259590.guild_id
  do return L2_259591(L1_259578.instance.guild, A0_259590.guild_id) end
  local L3_259592 = L1_259578.instance.guild
end

function L4_259581.update_window(A0_259593)
  A0_259593.entered = A0_259593:is_my_guild()
  if not A0_259593.entered then
    L1_259578.instance.guild:remove_event_delegate()
    local L1_259594 = L1_259578.instance.guild.remove_event_delegate
  end
end

function L4_259581.on_guild_chest_souls_changed(A0_259595, A1_259596)
  if A0_259595.view then
    local L3_259597 = A0_259595.view.on_guild_chest_souls_changed, A0_259595.view, A1_259596
    L3_259597(A0_259595.view, A1_259596)
    local L4_259598 = A0_259595.view
  end
end

function L4_259581.on_guild_boss_souls_changed(A0_259599, A1_259600)
  if A0_259599.view then
    local L3_259601 = A0_259599.view.on_guild_boss_souls_changed, A0_259599.view, A1_259600
    L3_259601(A0_259599.view, A1_259600)
    local L4_259602 = A0_259599.view
  end
end

function L4_259581.on_close(A0_259603)
  if A0_259603.entered then
    L1_259578.instance.guild:remove_event_delegate()
    local L1_259604, L2_259605 = L1_259578.instance.guild.remove_event_delegate, L1_259578.instance.guild
  end
end

return L4_259581
