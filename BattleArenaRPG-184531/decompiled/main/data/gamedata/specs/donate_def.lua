field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "subscription",
  type = "boolean",
  default = false
})
field({
  name = "type",
  type = "enum",
  enum = "donate_type",
  ismultikey = true
})
field({name = "gems", type = "number"})
field({name = "bonus", type = "number"})
field({name = "energy", type = "number"})
field({name = "quantums", type = "number"})
field({name = "variants", type = "number"})
field({name = "price", type = "number"})
field({name = "length", type = "number"})
field({
  name = "ios_product_id",
  type = "string",
  iskey = true
})
field({
  name = "ios_product_id_alpha",
  type = "string",
  iskey = true
})
field({
  name = "ios_product_id_prod",
  type = "string",
  iskey = true
})
field({
  name = "android_product_id",
  type = "string",
  iskey = true
})
field({
  name = "android_product_id_alpha",
  type = "string",
  iskey = true
})
field({
  name = "android_product_id_prod",
  type = "string",
  iskey = true
})
field({
  name = "fx_product_id",
  type = "string",
  iskey = true
})
field({
  name = "fb_product_id",
  type = "string",
  iskey = true
})
field({
  name = "mailru_product_id",
  type = "string",
  iskey = true
})
field({
  name = "vk_product_id",
  type = "string",
  iskey = true
})
field({
  name = "od_product_id",
  type = "string",
  iskey = true
})
field({
  name = "winrt_product_id",
  type = "string",
  iskey = true
})
field({
  name = "amazon_product_id",
  type = "string",
  iskey = true
})
field({
  name = "amazon_product_id_prod",
  type = "string",
  iskey = true
})
field({
  name = "huawei_product_id",
  type = "string",
  iskey = true
})
field({
  name = "huawei_product_id_prod",
  type = "string",
  iskey = true
})
field({
  name = "yandex_product_id",
  type = "string",
  iskey = true
})
field({
  name = "esprit_product_id",
  type = "string",
  iskey = true
})
field({
  name = "credit_product_id",
  type = "string",
  iskey = true
})
field({
  name = "rustore_product_id",
  type = "string",
  iskey = true
})
field({
  name = "samsung_product_id",
  type = "string",
  iskey = true
})
field({name = "sale", type = "integer"})
field({name = "icon", type = "string"})
field({
  name = "req_to_open",
  type = "number"
})
field({name = "disabled", type = "boolean"})
field({name = "vip_points", type = "number"})
field({name = "window", type = "string"})
field({
  name = "donate_bonus_stages",
  type = "key",
  link = "donate_bonus_stages_def",
  table = "donate_bonuses",
  key = "id",
  optional = true
})
