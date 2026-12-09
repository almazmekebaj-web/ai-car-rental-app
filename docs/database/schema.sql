-- =====================================================================
-- ЖИ негізіндегі автокөлікті қысқа мерзімді жалға алу және броньдау
-- мобильді қосымшасының деректер қоры (PostgreSQL)
--
-- ERD:  docs/database/erd.png
-- DFD деректер қоймалары мен кестелердің сәйкестігі:
--   D1 Клиенттер -> clients
--   D2 Төлемдер  -> payments
--   D3 Броньдар  -> bookings
--   D4 Көліктер  -> cars
-- Қосымша кестелер: locations (жалға беру орындары),
--   features (көлік жабдықтары), car_features (cars <-> features M:N аралық кестесі)
-- =====================================================================

DROP TABLE IF EXISTS payments, bookings, car_features, features, cars, clients, locations CASCADE;

-- ---------------------------------------------------------------------
-- 1. КЕСТЕЛЕР
-- ---------------------------------------------------------------------

-- Жалға беру орындары (филиалдар, әуежай пункттері)
CREATE TABLE locations (
    location_id SERIAL       PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    city        VARCHAR(50)  NOT NULL,
    address     VARCHAR(150) NOT NULL
);

-- D1 Клиенттер
CREATE TABLE clients (
    client_id         SERIAL       PRIMARY KEY,
    full_name         VARCHAR(100) NOT NULL,
    phone             VARCHAR(20)  NOT NULL UNIQUE,
    license_number    VARCHAR(20)  NOT NULL UNIQUE,
    license_photo_url VARCHAR(255) NOT NULL,
    registered_at     TIMESTAMP    NOT NULL DEFAULT now()
);

-- D4 Көліктер (locations 1:N cars)
CREATE TABLE cars (
    car_id        SERIAL        PRIMARY KEY,
    location_id   INT           NOT NULL REFERENCES locations (location_id),
    brand         VARCHAR(50)   NOT NULL,
    model         VARCHAR(50)   NOT NULL,
    release_year  SMALLINT      NOT NULL CHECK (release_year >= 2000),
    plate_number  VARCHAR(15)   NOT NULL UNIQUE,
    transmission  VARCHAR(10)   NOT NULL CHECK (transmission IN ('automatic', 'manual')),
    seats         SMALLINT      NOT NULL CHECK (seats > 0),
    price_per_day NUMERIC(10,2) NOT NULL CHECK (price_per_day > 0),
    status        VARCHAR(15)   NOT NULL DEFAULT 'available'
                  CHECK (status IN ('available', 'rented', 'maintenance'))
);

-- Көлік жабдықтары (кондиционер, GPS, ...)
CREATE TABLE features (
    feature_id SERIAL      PRIMARY KEY,
    name       VARCHAR(50) NOT NULL UNIQUE
);

-- cars <-> features M:N байланысының аралық кестесі
CREATE TABLE car_features (
    car_id     INT NOT NULL REFERENCES cars (car_id) ON DELETE CASCADE,
    feature_id INT NOT NULL REFERENCES features (feature_id) ON DELETE CASCADE,
    PRIMARY KEY (car_id, feature_id)
);

-- D3 Броньдар (clients 1:N bookings, cars 1:N bookings)
-- total_price - ЖИ модулі динамикалық түрде есептеген баға (броньдау сәтінде бекітіледі)
CREATE TABLE bookings (
    booking_id  SERIAL        PRIMARY KEY,
    client_id   INT           NOT NULL REFERENCES clients (client_id),
    car_id      INT           NOT NULL REFERENCES cars (car_id),
    start_at    TIMESTAMP     NOT NULL,
    end_at      TIMESTAMP     NOT NULL,
    total_price NUMERIC(10,2) NOT NULL CHECK (total_price > 0),
    status      VARCHAR(15)   NOT NULL DEFAULT 'pending'
                CHECK (status IN ('pending', 'confirmed', 'cancelled', 'completed')),
    created_at  TIMESTAMP     NOT NULL DEFAULT now(),
    CHECK (end_at > start_at)
);

-- D2 Төлемдер (bookings 1:N payments: сәтсіз әрекеттер де сақталады)
CREATE TABLE payments (
    payment_id SERIAL        PRIMARY KEY,
    booking_id INT           NOT NULL REFERENCES bookings (booking_id),
    amount     NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    card_last4 CHAR(4)       NOT NULL,
    status     VARCHAR(10)   NOT NULL CHECK (status IN ('success', 'failed')),
    paid_at    TIMESTAMP     NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------
-- 2. ТЕСТІЛІК ДЕРЕКТЕР
-- ---------------------------------------------------------------------

INSERT INTO locations (name, city, address) VALUES
    ('Алматы - Орталық',      'Алматы',  'Абай даңғылы, 52'),
    ('Алматы - Әуежай',       'Алматы',  'Алматы халықаралық әуежайы'),
    ('Астана - Сол жағалау',  'Астана',  'Қабанбай батыр даңғылы, 21'),
    ('Шымкент - Орталық',     'Шымкент', 'Тәуке хан даңғылы, 5');

INSERT INTO clients (full_name, phone, license_number, license_photo_url, registered_at) VALUES
    ('Айгерім Сейітова',   '+77011234567', 'KZ0123456', 'https://storage.example.com/licenses/1.jpg', '2026-10-01 12:30'),
    ('Нұрлан Жақсыбеков',  '+77027654321', 'KZ0234567', 'https://storage.example.com/licenses/2.jpg', '2026-10-05 09:15'),
    ('Дана Омарова',       '+77071112233', 'KZ0345678', 'https://storage.example.com/licenses/3.jpg', '2026-10-12 18:40'),
    ('Ерлан Тұрсынов',     '+77753334455', 'KZ0456789', 'https://storage.example.com/licenses/4.jpg', '2026-11-02 14:05'),
    ('Мадина Әбілқасым',   '+77085556677', 'KZ0567890', 'https://storage.example.com/licenses/5.jpg', '2026-11-20 20:10');

INSERT INTO cars (location_id, brand, model, release_year, plate_number, transmission, seats, price_per_day, status) VALUES
    (1, 'Toyota',    'Camry',  2022, '123ABC02', 'automatic', 5, 25000, 'available'),
    (2, 'Hyundai',   'Tucson', 2023, '456BCD02', 'automatic', 5, 30000, 'rented'),
    (3, 'Kia',       'Rio',    2021, '789CDE01', 'automatic', 5, 15000, 'available'),
    (4, 'Chevrolet', 'Cobalt', 2022, '321DEF17', 'manual',    5, 12000, 'available'),
    (3, 'Toyota',    'RAV4',   2023, '654EFG01', 'automatic', 5, 35000, 'maintenance');

INSERT INTO features (name) VALUES
    ('Кондиционер'),
    ('GPS-навигатор'),
    ('Bluetooth'),
    ('Балалар орындығы'),
    ('Артқы камера');

INSERT INTO car_features (car_id, feature_id) VALUES
    (1, 1),
    (1, 2),
    (2, 1),
    (2, 4),
    (3, 3);

INSERT INTO bookings (client_id, car_id, start_at, end_at, total_price, status, created_at) VALUES
    (1, 1, '2026-11-10 09:00', '2026-11-12 09:00', 52500, 'completed', '2026-11-08 10:20'),
    (2, 2, '2026-11-15 10:00', '2026-11-16 10:00', 31500, 'completed', '2026-11-14 16:45'),
    (1, 3, '2026-11-20 08:00', '2026-11-23 08:00', 43200, 'confirmed', '2026-11-18 11:00'),
    (3, 2, '2026-11-25 12:00', '2026-11-27 12:00', 63000, 'confirmed', '2026-11-22 09:30'),
    (4, 4, '2026-11-28 09:00', '2026-11-29 09:00', 12000, 'cancelled', '2026-11-27 21:15');

INSERT INTO payments (booking_id, amount, card_last4, status, paid_at) VALUES
    (1, 52500, '4421', 'success', '2026-11-08 10:22'),
    (2, 31500, '9034', 'success', '2026-11-14 16:47'),
    (3, 43200, '4421', 'success', '2026-11-18 11:02'),
    (4, 63000, '7781', 'success', '2026-11-22 09:31'),
    (5, 12000, '5560', 'failed',  '2026-11-27 21:16');

-- ---------------------------------------------------------------------
-- 3. СҰРАНЫСТАР
-- ---------------------------------------------------------------------

-- Сұраныс 1 (4 кестені JOIN): броньдар туралы толық ақпарат
SELECT b.booking_id,
       c.full_name                    AS client,
       ca.brand || ' ' || ca.model    AS car,
       l.name                         AS location,
       b.start_at,
       b.end_at,
       b.total_price,
       b.status
FROM bookings b
JOIN clients   c  ON c.client_id    = b.client_id
JOIN cars      ca ON ca.car_id      = b.car_id
JOIN locations l  ON l.location_id  = ca.location_id
ORDER BY b.start_at;

-- Сұраныс 2 (GROUP BY): әр қала бойынша броньдар саны және табыс
SELECT l.city,
       COUNT(DISTINCT b.booking_id)                            AS bookings_count,
       COALESCE(SUM(p.amount) FILTER (WHERE p.status = 'success'), 0) AS revenue_kzt
FROM locations l
JOIN cars      ca ON ca.location_id = l.location_id
JOIN bookings  b  ON b.car_id       = ca.car_id
LEFT JOIN payments p ON p.booking_id = b.booking_id
GROUP BY l.city
ORDER BY revenue_kzt DESC;

-- Сұраныс 3 (M:N, GROUP BY): әр көліктің жабдықтары
SELECT ca.brand || ' ' || ca.model                 AS car,
       COUNT(f.feature_id)                         AS features_count,
       STRING_AGG(f.name, ', ' ORDER BY f.name)    AS features
FROM cars ca
JOIN car_features cf ON cf.car_id     = ca.car_id
JOIN features     f  ON f.feature_id  = cf.feature_id
GROUP BY ca.car_id, ca.brand, ca.model
ORDER BY ca.car_id;
