# 🚇 Metro Sheba

Metro Sheba is a web-based metro rail ticket booking system built with **PHP, MySQL, HTML, CSS and JavaScript**. Passengers can search stations, book tickets and pay online, while authorized sellers can sell tickets over the counter and admins can manage the whole system.

---

## ✨ Features

### 👤 Passenger
- Register, login and forgot-password
- Choose from and to stations, journey date and time
- Book tickets with automatic fare calculation
- Pay with **bKash, Nagad, Rocket, Upay or Card**
- View ticket summary and booking history
- View and update profile and password, with photo upload

### 🧾 Seller
- Seller dashboard
- Sell tickets to walk-in passengers with **cash payment**
- View sales records
- Update profile and password

### 🛠️ Admin
- Admin dashboard
- View and manage passengers and sellers
- Update profile and password

### Other
- Contact us and Terms pages
- Role-based login redirect (admin, seller, passenger)
- Passwords stored as hashes (`password_hash`)

---

## 🧰 Tech Stack

| Layer | Technology |
|-------|------------|
| Backend | PHP (MVC-style structure) |
| Database | MySQL / MariaDB (`mysqli`) |
| Frontend | HTML, CSS, JavaScript |
| Local server | XAMPP (Apache + MySQL) |

---

## 📁 Project Structure

```
metroSheba_project/
├── controller/   # Request handling (login, booking, payment, profile updates, admin)
├── model/        # Database logic (user, booking, payment, seller, admin)
├── view/         # Pages and partials (headers, footer, dashboards)
├── core/         # Database connection (db.php)
├── public/       # CSS, JavaScript, images, uploads
└── hash.php      # Helper script to generate a password hash
```

---

## 🗄️ Database

Database name: **`metrosheba`**

Main tables and views:

- `users` – passengers, sellers and admins (distinguished by `role`)
- `stations` – station names, order and price per station
- `bookings` – from/to station, journey date and time, quantity, total price, status
- `payments` – payment method, account, transaction id, status
- `seller_sales` – tickets sold by sellers
- `v_total_sales` – view for total sales

---

## 🚀 Getting Started

### Prerequisites
- [XAMPP](https://www.apachefriends.org/) (or any PHP 7.4+ and MySQL setup)
- A web browser

### Installation

1. **Clone the repository** into the XAMPP `htdocs` folder:
   ```bash
   cd C:/xampp/htdocs
   git clone https://github.com/hoquenabila/metro-sheba-project.git
   ```

2. **Start Apache and MySQL** from the XAMPP Control Panel.

3. **Create the database:**
   - Open [phpMyAdmin](http://localhost/phpmyadmin)
   - Create a new database named `metrosheba`
   - Import the project's `.sql` file (if included) or create the tables listed above

4. **Check the database settings** in `core/db.php`:
   ```php
   $host = "localhost";
   $user = "root";
   $pass = "";
   $db   = "metrosheba";
   ```

5. **Open the project** in your browser:
   ```
   http://localhost/metro-sheba-project/view/home.php
   ```

### Creating an admin account

Generate a password hash by running `hash.php` (edit the password inside first), then insert the hash into the `users` table with `role = 'admin'`.

---

## 🔐 Roles

| Role | After login goes to |
|------|---------------------|
| Admin | `view/admin_dashboard.php` |
| Seller | `view/seller_dashboard.php` |
| Passenger | `view/passenger_dashboard.php` |

---

## 🔮 Future Improvements

- Real payment gateway integration
- Email or SMS ticket confirmation
- QR code ticket verification
- Better input validation and CSRF protection

---

## 👩‍💻 Author

**Nabila Hoque**
GitHub: [@hoquenabila](https://github.com/hoquenabila)

---

## 📄 License

This project is for educational purposes.
