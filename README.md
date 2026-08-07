# Cassette Beasts Українізатор
![Логотип перекдаду](screenshots/CB.png)
## Інформація
Це github сторінка українізатор до гри Cassette Beasts від спілки «Перекладацька Братва».

**Особливості перекладу:**
- Повна підтримка кириличних символів, стилізованих під піксельну естетику та аналогову атмосферу гри.
- Змішаний підхід перекладу. Використовувалась як і адаптація, так і транслітерація термінів.

**Відомі проблеми та обмеження:**
- Через особливості ігрового рушія та структуру діалогів можливі поодинокі випадки неправильного узгодження родів.
- У мережевій грі, якщо ім'я персонажа написано кирилицею, то для інших воно буде відображатися або знаками питаннями (???), або ніяк не відображатись.

## Команда
- **Temonchik** - керівник, перекладач, редактор, художник;
- **Марта** - перекладачка, редакторка;
- **Inter360** - тестувальник. 

## Встановлення мода
### Спосіб 1: Через Steam Workshop
[Посилання на мод в стімі](https://steamcommunity.com/sharedfiles/filedetails/?id=3750947342)
### Спосіб 2: Через LBK Launcher
[Посилання на переклад](https://lbklauncher.com/open/cassette_beasts/perekladatska-bratva)
### Спосіб 3: Через GitHub (ручний спосіб)
### 3.1 Для Steam
1. Завантажте останню версію мода з [Releases](https://github.com/Temonchik01/TranslationCassetteBeasts/releases/latest).

2. Відкрийте папку з грою *(Находите гру, правою кнопкою миші -> «Управління» -> «Переглянути локальні файли»)*.

![Скріншот з Steam](screenshots/screenshot_steam.png)

3. В папці «Cassette Beasts» створіть папку «mods» (якщо її ще немає).

![Скріншот з папки](screenshots/screenshot_explorer.png)

4. Розпакуйте файл «ukranian_mod_vXX.XX.XX.pck» в папку «mods».

![Скріншот з модом в папці](screenshots/screenshot_mod.png)

5. Запустіть гру в режимі «Грати в Cassette Beasts With Mods» *(якщо у вас немає такої кнопки, то находите гру, правою кнопкою миші -> «Властивості» -> «Вибрана опція запуску")*.

![Скріншот з опціями запуску](screenshots/screenshot_launchopt.png)

6. **Насолоджуйтесь українським перекладом!!!**

> [!WARNING]
> Якщо ви одночасно завантажили переклад через Steam та GitHub, то в пріоритеті буде версія з GitHub.

### 3.2 Для Epic Games
1. Завантажте останню версію мода з [Releases](https://github.com/Temonchik01/TranslationCassetteBeasts/releases/latest).

2. Відкрийте папку з грою *(Знаходите її в папці, де її скачали)*

3. В папці «Cassette Beasts» створіть папку «mods» (якщо її ще немає).
   
![Скріншот з Steam](screenshots/screenshot_explorer_epic.png)

4. Розпакуйте файл «ukranian_mod_vXX.XX.XX.pck» в папку «mods».
   
![Скріншот з модом в папці](screenshots/screenshot_mod_epic.png)

5. Перед запуском гри, зайдіть в Epic Games Launcher та натисніть на 3 цятки й виберіть опцію «Керувати».

![Скріншот з опціями](screenshots/screenshot_epic1.png)

6. В параметрах запуску впишить **-load-mods**.
   
![Скріншот з опціями Epic Games](screenshots/screenshot_epic2.png)

7. **Насолоджуйтесь українським перекладом!!!**

### 3.3 Для Microsoft Store
TODO: розібратися з цим

---

## 4. Українізація досягнень (Тільки для Steam)
Для того, щоб досягнення у Steam відображалися українською мовою, вам потрібно завантажити та помістити спеціальний файл схеми у системну директорію Steam.

### 4.1 Встановлення (Windows та Linux)
1. Завантажте файл `UserGameStatsSchema_1321440.bin` з розділу [Releases](https://github.com/Temonchik01/TranslationCassetteBeasts/releases/latest).
2. Скопіюйте цей файл та вставте його у відповідну папку Steam залежно від вашої операційної системи:
   - **Для Windows:** `C:\Program Files (x86)\Steam\appcache\stats` (якщо Steam встановлено на інший диск, шукайте там).
   - **Для Linux / Steam Deck:** `~/.steam/steam/appcache/stats`
3. Обов'язково **повністю перезавантажте Steam**, щоб клієнт оновив кеш і зміни набули чинності. Після цього досягнення у бібліотеці відображатимуться українською мовою!

---
## Подяка
Окрема подяка за створення чудового інструменту [SteamAchievementLocalizer](https://github.com/PanVena/SteamAchievementLocalizer), за допомогою якого стала можливою локалізація досягнень у Steam!
