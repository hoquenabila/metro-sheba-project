-- MetroSheba database (project code theke milano schema)
CREATE DATABASE IF NOT EXISTS metrosheba CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE metrosheba;

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS seller_sales;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS stations;
DROP TABLE IF EXISTS users;

-- users: role = customer / seller / admin
CREATE TABLE users (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  role        VARCHAR(20)  NOT NULL DEFAULT 'customer',
  full_name   VARCHAR(100) NOT NULL,
  email       VARCHAR(100) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  nid         VARCHAR(20)  DEFAULT NULL,
  dob         DATE         DEFAULT NULL,
  gender      VARCHAR(10)  DEFAULT NULL,
  mobile      VARCHAR(20)  DEFAULT NULL,
  alt_mobile  VARCHAR(20)  DEFAULT NULL,
  photo       VARCHAR(255) DEFAULT NULL,
  created_at  DATETIME     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- stations: station_order diye fare hisab hoy (|order difference| x 10 x quantity)
CREATE TABLE stations (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  station_name  VARCHAR(100) NOT NULL,
  station_order INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE bookings (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  user_id         INT NOT NULL,
  from_station_id INT NOT NULL,
  to_station_id   INT NOT NULL,
  ticket_quantity INT NOT NULL,
  total_price     INT NOT NULL,
  journey_date    DATE NOT NULL,
  journey_time    TIME DEFAULT NULL,
  booking_status  VARCHAR(20) NOT NULL DEFAULT 'pending',
  payment_method  VARCHAR(30) DEFAULT NULL,
  confirmed_at    DATETIME DEFAULT NULL,
  created_at      DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE payments (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  booking_id     INT NOT NULL,
  payment_method VARCHAR(30) DEFAULT NULL,
  transaction_id VARCHAR(80) DEFAULT NULL,
  paid_amount    INT NOT NULL,
  payment_status VARCHAR(20) DEFAULT 'success',
  created_at     DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- seller_sales: code e created_at (Seller.php) ar sold_at (admin.php) duitai ache
CREATE TABLE seller_sales (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  seller_id       INT NOT NULL,
  from_station_id INT NOT NULL,
  to_station_id   INT NOT NULL,
  ticket_quantity INT NOT NULL,
  journey_date    DATE NOT NULL,
  total_price     INT NOT NULL,
  paid_amount     INT NOT NULL,
  payment_status  VARCHAR(20) NOT NULL DEFAULT 'paid',
  sold_at         DATETIME DEFAULT CURRENT_TIMESTAMP,
  created_at      DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Dhaka MRT Line-6 (home.php er 16 ti station, sothik line order e)
INSERT INTO stations (station_name, station_order) VALUES
('Uttara North',1),
('Uttara Center',2),
('Uttara South',3),
('Pallabi',4),
('Mirpur 11',5),
('Mirpur 10',6),
('Kazipara',7),
('Shewrapara',8),
('Agargaon',9),
('Bijoy Sarani',10),
('Farmgate',11),
('Karwan Bazar',12),
('Shahbag',13),
('Dhaka University',14),
('Bangabandhu National Stadium',15),
('Motijheel',16);

-- Test account (duitar password: admin1234)
INSERT INTO users (role, full_name, email, password, nid, dob, gender, mobile, created_at) VALUES
('admin',  'Admin',  'admin@metrosheba.com',  '$2y$10$b7CZF1MgAhueSLou3efTUeHPiPwLaxW5f6PY3tQurwwEKj93NR7D6', '1234567890', '1990-01-01', 'Male', '01700000001', NOW()),
('seller', 'Seller', 'seller@metrosheba.com', '$2y$10$b7CZF1MgAhueSLou3efTUeHPiPwLaxW5f6PY3tQurwwEKj93NR7D6', '1234567891', '1990-01-01', 'Male', '01700000002', NOW());
