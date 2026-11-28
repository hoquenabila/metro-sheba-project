# Metro Sheba 🚇

Metro Sheba is a web-based metro rail ticket booking system for the Dhaka MRT Line-6, built with PHP, MySQL, HTML, CSS and JavaScript. Passengers can book and pay for tickets online, sellers can sell tickets over the counter, and admins can monitor sales and revenue.

<!-- Add screenshots here after uploading them to the repo, e.g.:
![Home page](screenshots/home.png)
-->

## Features

### Passenger
- Register, login and forgot-password
- Choose from/to stations, journey date and ticket quantity (max 10 per booking)
- Automatic fare calculation based on the number of stations travelled
- Payment summary with VAT (15%) and service charge
- Pay with bKash, Nagad, Rocket, Upay or Card
- E-ticket, ticket summary and purchase history
- View and update profile and password, with photo upload

### Seller
- Seller dashboard
- Sell tickets to walk-in passengers with cash payment
- Printable ticket for each sale
- Update profile and password

### Admin
- Admin dashboard
- View all confirmed passenger bookings and seller sales, with full details
- Delete bookings and seller sales
- Route-wise ticket and revenue report, plus total revenue
- Update profile and password

### Other
- Contact us and Terms pages
- Role-based login redirect (admin, seller, passenger)
- Passwords stored as hashes (`password_hash`)

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | PHP (MVC-style structure) |
| Database | MySQL / MariaDB (mysqli) |
| Frontend | HTML, CSS, JavaScript |
| Local server | XAMPP (Apache + MySQL) |

## Project Structure

```
metro-sheba-project/
├── controller/      # Request handling (login, booking, payment, profile, admin)
├── model/           # Database logic (user, booking, payment, seller, admin)
├── view/            # Pages and partials (headers, footer, dashboards)
├── core/            # Database connection (db.php)
├── public/          # CSS, JavaScript, images, uploads
├── metrosheba.sql   # Database schema, stations and test accounts
└── hash.php         # Helper script to generate a password hash
```

## Database

Database name: `metrosheba` (import `metrosheba.sql`).

| Table | Purpose |
|---|---|
| `users` | Passengers, sellers and admins (distinguished by `role`) |
| `stations` | 16 MRT-6 stations with their order along the line |
| `bookings` | Passenger bookings: stations, date, quantity, total price, status |
| `payments` | Payment method, transaction id, amount and status |
| `seller_sales` | Cash tickets sold by sellers |

**Fare:** `|station order difference| × ৳10 × quantity`

## Getting Started

### Prerequisites
- [XAMPP](https://www.apachefriends.org/) (or any PHP 7.4+ and MySQL setup)
- A web browser

### Installation

1. Clone the repository into the XAMPP `htdocs` folder:
   ```bash
   cd C:/xampp/htdocs
   git clone https://github.com/hoquenabila/metro-sheba-project.git
   ```

2. Start **Apache** and **MySQL** from the XAMPP Control Panel.

3. Import the database:
   - Open [phpMyAdmin](http://localhost/phpmyadmin)
   - Click the **Import** tab, choose `metrosheba.sql` from the project folder, and click **Import**
   - This creates the `metrosheba` database, all tables, the 16 stations and two test accounts

4. Check the database settings in `core/db.php`:
   ```php
   $host = "localhost";
   $user = "root";
   $pass = "";
   $db   = "metrosheba";
   ```

5. Make sure the `public/uploads/` folder exists and is writable (profile photos are saved there).

6. Open the project in your browser:
   ```
   http://localhost/metro-sheba-project/view/home.php
   ```

### Test accounts

| Role | Email | Password |
|---|---|---|
| Admin | admin@metrosheba.com | admin1234 |
| Seller | seller@metrosheba.com | admin1234 |
| Passenger | Register a new account from the register page | |

> These accounts are for local testing only. Change the passwords before using the project anywhere public. To create another admin, generate a hash with `hash.php` and insert it into the `users` table with `role = 'admin'`.

## Roles

| Role | After login goes to |
|---|---|
| Admin | `view/admin_dashboard.php` |
| Seller | `view/seller_dashboard.php` |
| Passenger | `view/passenger_dashboard.php` |

## Future Improvements
- Real payment gateway integration
- Email or SMS ticket confirmation
- QR code ticket verification
- Better input validation and CSRF protection
- Prepared statements everywhere (some model queries still use escaped strings)
