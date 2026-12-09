# Жасанды интеллект негізіндегі автокөлік жалдау қосымшасы

Жасанды интеллект технологияларын қолдану арқылы автокөліктерді қысқа мерзімді жалға алу және броньдау мобильді қосымшасы. Қосымша клиентке бірнеше минут ішінде өз қажеттілігіне сай көлікті тауып, броньдап, онлайн төлеуге мүмкіндік береді, ал ЖИ модулі клиенттің тарихы мен сұранысқа қарай көліктерді ұсынып, жалға алу бағасын динамикалық түрде есептейді. Жоба көлікті бірнеше сағатқа немесе күнге жалдағысы келетін қала тұрғындары мен туристерге, сондай-ақ автопаркті басқаратын жалға беру компанияларына арналған.

## Мақсаты
Жасанды интеллект көмегімен көлікті іздеу, таңдау және броньдау үдерісін жылдам, ыңғайлы әрі ашық ететін мобильді қосымша әзірлеу.

## Пайдаланушылар
- Клиент (көлікті жалға алушы)
- Автопарк менеджері
- Жүйе әкімшісі

Сыртқы жүйе: **Төлем шлюзі** (банк) — клиенттің картасынан онлайн төлемді өңдейді.

## Талаптар
1. Клиент телефон нөмірі арқылы тіркеліп, жүйеге кіреді және жүргізуші куәлігінің суретін жүктейді.
2. Клиент жалға алу күні, уақыты және орны бойынша бос көліктерді іздейді.
3. ЖИ модулі клиенттің бұрынғы броньдары мен таңдауларын талдап, оған ең қолайлы көліктерді ұсынады.
4. Жүйе сұраныс, маусым және көліктің бос болуына қарай жалға алу бағасын динамикалық түрде есептейді.
5. Клиент таңдаған көлікті броньдап, банк картасы арқылы онлайн төлейді.
6. Жүйе броньды растап, клиентке электрондық келісімшарт пен push-хабарлама жібереді.
7. Автопарк менеджері көліктерді қосады, өңдейді және олардың бос/бос емес күйін басқарады.
8. Жүйе әкімшісі пайдаланушыларды, броньдарды және төлемдер бойынша есептерді қарайды.

## Құжаттама
- [Activity: автокөлікті броньдау](docs/analysis/activity-book-car.png) ([.drawio](docs/analysis/activity-book-car.drawio))
- [Sequence: автокөлікті броньдау](docs/analysis/sequence-book-car.png) ([.drawio](docs/analysis/sequence-book-car.drawio))
- [DFD: контекстік диаграмма](docs/analysis/dfd-context.png) ([.drawio](docs/analysis/dfd-context.drawio))
- [DFD: 0-деңгей](docs/analysis/dfd-level0.png) ([.drawio](docs/analysis/dfd-level0.drawio))
- [DFD: 1-деңгей, 2.0 «Көлікті броньдау»](docs/analysis/dfd-level1.png) ([.drawio](docs/analysis/dfd-level1.drawio))
- [ERD: деректер моделі](docs/database/erd.png) ([.drawio](docs/database/erd.drawio))
- [SQL: кестелер, тестілік деректер және сұраныстар](docs/database/schema.sql)
- [SQL сұраныстарының нәтижесі (db-fiddle, PostgreSQL 16)](docs/database/query-results.png)
- [UI: навигация диаграммасы](docs/ui/navigation.png) ([.drawio](docs/ui/navigation.drawio))
- [UI: экран макеттері](docs/ui/screens/)
- [UI: қолданушылық бағалау](docs/ui/evaluation.md)

## Деректер моделі
DFD сыртқы объектілері README-дегі пайдаланушылармен (Клиент, Автопарк менеджері, Жүйе әкімшісі) және сыртқы жүйемен (Төлем шлюзі) сәйкес келеді. 1-деңгейде Sequence диаграммасындағы броньдау сценарийі (2.0 процесі) толық ашылған.

| DFD деректер қоймасы | ERD мәні / SQL кестесі |
|---|---|
| D1 Клиенттер | `clients` |
| D2 Төлемдер | `payments` |
| D3 Броньдар | `bookings` |
| D4 Көліктер | `cars` |

Қосымша кестелер: `locations` (жалға беру орындары, 1:N `cars`), `features` (көлік жабдықтары) және `car_features` — `cars` пен `features` арасындағы M:N байланыстың аралық кестесі.

## Интерфейс
Мобильді қосымшаның 7 экраны және 1 қате күйі UI макет түрінде жасалған (телефон жақтауы, тақырып, негізгі батырмалар, артқа/басты бетке жол). Макеттердің оң жағында әр өріс қай кестенің қай бағанына сәйкес келетіні көрсетілген. Тізімдер 13-аптадағы `schema.sql` INSERT деректерімен толтырылған.

- [Навигация диаграммасы](docs/ui/navigation.png) ([.drawio](docs/ui/navigation.drawio)) — әр көрсеткіде оны тудыратын әрекет, әр экранда талап нөмірі
- [01 Тіркелу / Кіру](docs/ui/screens/01-login.png) ([.drawio](docs/ui/screens/01-login.drawio))
- [02 Көлік іздеу (басты бет)](docs/ui/screens/02-home.png) ([.drawio](docs/ui/screens/02-home.drawio))
- [03 Бос көліктер тізімі](docs/ui/screens/03-cars.png) ([.drawio](docs/ui/screens/03-cars.drawio))
- [04 Броньдау және төлем — Sequence сценарийінің формасы](docs/ui/screens/04-booking.png) ([.drawio](docs/ui/screens/04-booking.drawio))
- [04-error Төлем өтпеді — Sequence alt тармағы](docs/ui/screens/04-booking-error.png) ([.drawio](docs/ui/screens/04-booking-error.drawio))
- [05 Бронь расталды](docs/ui/screens/05-confirmation.png) ([.drawio](docs/ui/screens/05-confirmation.drawio))
- [06 Менің броньдарым](docs/ui/screens/06-my-bookings.png) ([.drawio](docs/ui/screens/06-my-bookings.drawio))
- [07 Автопаркті басқару (менеджер)](docs/ui/screens/07-fleet.png) ([.drawio](docs/ui/screens/07-fleet.drawio))
- [Қолданушылық бағалау](docs/ui/evaluation.md)

### Навигация диаграммасы
<a href="docs/ui/navigation.png"><img src="docs/ui/navigation.png" alt="Навигация диаграммасы" width="100%"></a>

### Экрандар
<table>
<tr>
<td align="center" width="50%"><b>01 Тіркелу / Кіру · Т1</b><br><a href="docs/ui/screens/01-login.png"><img src="docs/ui/screens/01-login.png" width="400" alt="01 Тіркелу / Кіру · Т1"></a></td>
<td align="center" width="50%"><b>02 Көлік іздеу · Т2, Т3</b><br><a href="docs/ui/screens/02-home.png"><img src="docs/ui/screens/02-home.png" width="400" alt="02 Көлік іздеу · Т2, Т3"></a></td>
</tr>
<tr>
<td align="center" width="50%"><b>03 Бос көліктер · Т2, Т3, Т4</b><br><a href="docs/ui/screens/03-cars.png"><img src="docs/ui/screens/03-cars.png" width="400" alt="03 Бос көліктер · Т2, Т3, Т4"></a></td>
<td align="center" width="50%"><b>04 Броньдау және төлем · Т4, Т5</b><br><a href="docs/ui/screens/04-booking.png"><img src="docs/ui/screens/04-booking.png" width="400" alt="04 Броньдау және төлем · Т4, Т5"></a></td>
</tr>
<tr>
<td align="center" width="50%"><b>04-error Төлем өтпеді · Т5</b><br><a href="docs/ui/screens/04-booking-error.png"><img src="docs/ui/screens/04-booking-error.png" width="400" alt="04-error Төлем өтпеді · Т5"></a></td>
<td align="center" width="50%"><b>05 Бронь расталды · Т6</b><br><a href="docs/ui/screens/05-confirmation.png"><img src="docs/ui/screens/05-confirmation.png" width="400" alt="05 Бронь расталды · Т6"></a></td>
</tr>
<tr>
<td align="center" width="50%"><b>06 Менің броньдарым · Т6</b><br><a href="docs/ui/screens/06-my-bookings.png"><img src="docs/ui/screens/06-my-bookings.png" width="400" alt="06 Менің броньдарым · Т6"></a></td>
<td align="center" width="50%"><b>07 Автопаркті басқару · Т7</b><br><a href="docs/ui/screens/07-fleet.png"><img src="docs/ui/screens/07-fleet.png" width="400" alt="07 Автопаркті басқару · Т7"></a></td>
</tr>
</table>

### Түстер
Барлығы 5 түс (ақ фоннан басқа). `schema.sql` ішіндегі әр күй мәнінің өз түсі бар:

| Түс | Код | Қолданылуы | Күй мәндері (`schema.sql`) |
|---|---|---|---|
| Көк | `#1565C0` | Тақырып жолағы, негізгі батырмалар, сілтемелер | — |
| Жасыл | `#2E7D32` | Сәтті / қолжетімді | `cars.status = available`, `bookings.status = confirmed`, `payments.status = success` |
| Сары | `#F9A825` | Күтілуде / бос емес | `cars.status = rented`, `bookings.status = pending` |
| Қызыл | `#C62828` | Қате, тоқтатылған | `cars.status = maintenance`, `bookings.status = cancelled`, `payments.status = failed`, өріс қателері |
| Сұр | `#455A64` | Негізгі мәтін, аяқталған | `bookings.status = completed` |

### Экрандар, талаптар және деректер
| Экран | Талап | Кесте | Бағандар |
|---|---|---|---|
| 01 Тіркелу / Кіру | Т1 | `clients` | `full_name`, `phone`, `license_number`, `license_photo_url` |
| 02 Көлік іздеу | Т2, Т3 | `locations`, `bookings`, `cars` | `locations.name`, `bookings.start_at`, `bookings.end_at`; ЖИ ұсынысы: `bookings.client_id` тарихы бойынша `cars` |
| 03 Бос көліктер | Т2, Т3, Т4 | `cars`, `locations`, `car_features`, `features` | `brand`, `model`, `release_year`, `plate_number`, `transmission`, `seats`, `price_per_day`, `status`; `locations.name`; `features.name` |
| 04 Броньдау және төлем | Т4, Т5 | `bookings`, `payments` | `car_id`, `client_id`, `start_at`, `end_at`, `total_price`, `status`; `payments.amount`, `payments.card_last4` |
| 04-error Төлем өтпеді | Т5 | `payments`, `bookings` | `payments.status = failed`, `payments.amount`, `card_last4`; `bookings.status` |
| 05 Бронь расталды | Т6 | `bookings`, `payments`, `cars`, `locations` | `booking_id`, `start_at`, `end_at`, `status`, `created_at`; `payments.amount`, `card_last4`, `status` |
| 06 Менің броньдарым | Т6 | `bookings`, `cars`, `locations`, `payments` | `booking_id`, `start_at`, `end_at`, `total_price`, `status`; `cars.brand`, `model`, `plate_number`; `payments.card_last4` |
| 07 Автопаркті басқару | Т7 | `cars`, `locations`, `bookings`, `clients` | `cars.*`, `cars.status`; `locations.city`; `bookings.total_price`, `bookings.status`; `clients.full_name` |
