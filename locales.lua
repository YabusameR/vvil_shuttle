-- Text shown to players. Pick the language with Config.Locale ('ja' or 'en'). Add a table to support another language.
Locales = {
    ja = {
        menu_title = '送迎バス - 行き先を選ぶ',
        target = '送迎を頼む（行き先を選ぶ）',
        free = 'ここへ送ってもらう（無料）',
        fare = 'ここへ送ってもらう（運賃 $%d）',
        in_vehicle = '車から降りてから話しかけてください',
        no_money = 'お金が足りません（運賃 $%d）',
        paid_cash = '運賃 $%d を現金で払いました',
        paid_bank = '運賃 $%d を銀行から払いました',
        arrived = '%s に着きました',
        blip = '送迎バス',
    },
    en = {
        menu_title = 'Shuttle - Choose a destination',
        target = 'Ask for a ride',
        free = 'Ride here (free)',
        fare = 'Ride here (fare $%d)',
        in_vehicle = 'Get out of the vehicle first',
        no_money = 'Not enough money (fare $%d)',
        paid_cash = 'Paid the $%d fare in cash',
        paid_bank = 'Paid the $%d fare from the bank',
        arrived = 'Arrived at %s',
        blip = 'Shuttle Bus',
    },
}

function T(key, ...)
    local lang = Locales[Config.Locale] or Locales.en
    local text = lang[key] or Locales.en[key] or key
    if select('#', ...) > 0 then return text:format(...) end
    return text
end
