# Arkham Outbreak (Balatro Mod)

**Версія:** `1.0.0` | **Префікс:** `ao` | **Мови:** `en-us`, `uk`, `ru`

**Arkham Outbreak** — системна модифікація для гри *Balatro* (Lua + Steamodded + Lovely Injector), побудована навколо механіки **«Епідемія Божевілля»** (*Push-Your-Luck*). Замість ізольованих карток мод перетворює всю колоду на динамічну систему зараження з 4 фазами, ризик-менеджментом, 8 коміксовими DC-Джокерами та анімованим Бос-блайндом.

## Ключові можливості

* **4-фазна механіка «Епідемія Божевілля»:** рівень зараження (`%` Токсичних карт у `G.playing_cards`) визначає поточну фазу:
  1. **Інкубація (0–24%):** `+25 Chips` (поширення 1/3).
  2. **Психоз (25–54%):** `+40 Chips`, `+4 Mult` (безпечна зона, поширення 1/3).
  3. **Анархія (55–79%):** `+50 Chips`, `+8 Mult`; поширення 1/2, 1 карта в руці сорочкою вгору.
  4. **Невиліковне божевілля (80%+):** `+50 Chips`, `X1.35 Mult`; поширення 100%, `-1 Discard`, 2 карти сорочкою вгору, шанс 1/4 тимчасового дебафу `OVERLOAD!`.
* **4 способи контролю перегріву:** базова механіка «Чиста рука», Таро «Антидот Вейна», Джокери *Serious House* та *Emperor Joker*.
* **8 DC-Джокерів:** *Silver Age Clown*, *Azzarello's Mobster*, *The Tourist*, *The Pale Man*, *Serious House*, *Digital Parasite*, *The Batman Who Laughs*, *Emperor Joker*.
* **2 карти Таро:** *Smilex Flask* (`$3`) та *Wayne's Antidote* (`$3`).
* **Новий режим гри та бос:** колода `Arkham Deck`, челендж `Arkham Outbreak (Demo)` та Бос-блайнд `Infected Batman` із 21-кадровим анімованим спрайтом.
* **Живий HUD-віджет:** відображення поточного `%` Епідемії та 4 піксельних іконок фаз у реальному часі.

## Встановлення

### Вимоги
* Ліцензійна ПК-версія **Balatro**
* **Lovely Injector**
* **Steamodded (`smods`)**

### Кроки встановлення
1. Встановіть [Lovely Injector](https://github.com/ethangreen-dev/lovely-injector) відповідно до інструкції для вашої ОС.
2. Завантажте та розмістіть **Steamodded** у директорії модів Balatro:
   * **Windows:** `%AppData%\Balatro\Mods\`
   * **Linux (Proton/Steam):** `~/.local/share/Steam/steamapps/compatdata/2379780/pfx/drive_c/users/steamuser/AppData/Roaming/Balatro/Mods/`
3. Скопіюйте теку `ArkhamOutbreak` у ту саму директорію `Mods/`.
4. Запустіть *Balatro* та переконайтеся, що `Arkham Outbreak v1.0.0` активовано в меню **Mods**.

## Структура проєкту

```text
ArkhamOutbreak/
├── ArkhamOutbreak.json       # Маніфест моду
├── main.lua                  # Точка входу та реєстрація 6 атласів (1x/2x)
├── core/
│   └── madness.lua           # Рушій 4-фазної Епідемії, HUD-віджет, SMODS.current_mod.calculate
├── content/
│   ├── venom.lua             # Покращення «Токсична карта» (m_ao_venom)
│   ├── jokers.lua            # 8 коміксових DC-Джокерів
│   ├── consumables.lua       # 2 карти Таро (Smilex Flask, Wayne's Antidote)
│   └── deck_boss.lua         # Arkham Deck, Arkham Outbreak (Demo), Infected Batman
├── localization/
│   ├── default.lua
│   ├── en-us.lua             # English
│   ├── uk.lua                # Українська
│   └── ru.lua                # Русский
└── tools/
    └── build_sprites.py      # Автоматична збірка атласів 1x/2x (Python 3 + Pillow)
```

## Локалізація

Мод підтримує повний переклад трьома мовами (`en-us`, `uk`, `ru`). Мова перемикається автоматично відповідно до налаштувань мови в клієнті *Balatro*.

## Ліцензія та відмова від відповідальності

Некомерційний open-source фан-проєкт, розроблений у навчальних цілях. *Balatro* належить LocalThunk; персонажі DC Comics належать DC Entertainment / Warner Bros.