# vvil_shuttle

送迎バスの停留所を置く FiveM リソースです。停留所の送迎係に話しかけて行き先を選ぶと、画面が暗転してほかの停留所へ移動します。

[English](#english)

## できること

- 停留所ごとに送迎係（NPC）とバス停の屋根を置きます。近づいたときだけ出すので、離れた場所の負荷はありません
- 送迎係に話しかけると（ox_target）、ほかのすべての停留所が行き先として出ます
- 行き先ごとに無料か有料かを決められます。運賃は現金から、足りなければ銀行から払います
- 停留所ごとに地図のアイコンを出せます
- 送迎係とバス停は真下の地面に合わせて置くので、高さが少しずれていても浮いたり埋まったりしません
- 画面の文言は日本語と英語を切り替えられます

## 必要なもの

- [ox_lib](https://github.com/overextended/ox_lib)
- [ox_target](https://github.com/overextended/ox_target)
- 有料の行き先を使うときだけ: qbx_core / qb-core / es_extended のどれか（自動で見分けます）

## 入れ方

1. `vvil_shuttle` フォルダを `resources` に入れます
2. `server.cfg` に `ensure vvil_shuttle` を足します（ox_lib と ox_target より後）
3. `config.lua` で言語（`Config.Locale = 'ja'`）、運賃、停留所を設定します

## 停留所の設定

`config.lua` の `Config.Places` に停留所を並べます。

```lua
{ label = 'ダイヤモンドカジノ', icon = 'dice', free = true,
  ped = vec4(912.76, 72.30, 78.15, 248.7),     -- 送迎係（z は足元の地面。プレイヤーの z - 1.0）
  land = vec4(911.72, 71.22, 79.15, 316.1),    -- 着いたときに立つ場所（プレイヤーの座標そのまま）
  shelter = vec4(913.73, 73.37, 78.16, 46.1) }, -- バス停の屋根（なくてもよい）
```

| 項目 | 意味 |
| --- | --- |
| `label` | メニューに出る名前 |
| `icon` | メニューのアイコン（Font Awesome の名前、`fa-` は付けない） |
| `free` | `true` にすると、ここへ行くのは無料 |
| `blip` | `true` にすると、地図にアイコンを出す |
| `ped` | 送迎係の位置と向き |
| `land` | ここへ着いたときに立つ位置と向き |
| `shelter` | バス停の屋根の位置と向き（省略できる） |

座標はゲーム内の座標ツール（dolu_tool など）で、立った場所の値を取るのが簡単です。着く場所は送迎係から1〜2m 離すと、送迎係に重なりません。

`config.lua` に入っている停留所は、Virtual Village サーバーで使っている例です。

## ライセンス

MIT

---

## English

A FiveM resource for shuttle bus stops. Talk to the driver at a stop, pick a destination, and the screen fades while you are moved to that stop.

### Features

- A driver ped and a bus shelter at each stop, spawned only while a player is nearby
- The driver (ox_target) offers rides to every other stop
- Free or paid per destination. The fare is taken from cash first, then bank
- Optional map blip per stop
- Driver and shelter are snapped to the ground, so a slightly wrong z does not float or sink
- Japanese and English text (`Config.Locale`)

### Requirements

- [ox_lib](https://github.com/overextended/ox_lib)
- [ox_target](https://github.com/overextended/ox_target)
- For paid rides only: qbx_core, qb-core or es_extended (detected automatically)

### Installation

1. Put the `vvil_shuttle` folder in `resources`
2. Add `ensure vvil_shuttle` to `server.cfg` after ox_lib and ox_target
3. Set the language, fare and stops in `config.lua`

### Stops

Each entry in `Config.Places`:

| Field | Meaning |
| --- | --- |
| `label` | Name shown in the menu |
| `icon` | Font Awesome icon name for the menu, without `fa-` |
| `free` | `true` makes rides to this stop free |
| `blip` | `true` shows a map blip |
| `ped` | Driver position and heading (z is the ground: player z - 1.0) |
| `land` | Where riders arrive (player coordinates as-is) |
| `shelter` | Bus shelter position and heading (optional) |

The stops in `config.lua` are an example from the Virtual Village server.

### License

MIT
