# EverGreen Construction Management System

![PHP](https://img.shields.io/badge/PHP-8.0%2B-777BB4?logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8-4479A1?logo=mysql&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white)
![CSS](https://img.shields.io/badge/CSS-1572B6)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black)
![Year](https://img.shields.io/badge/Built%20in-2020-2E8B57)
![SLIIT](https://img.shields.io/badge/SLIIT-Year%201%20Semester%202-orange)
![Status](https://img.shields.io/badge/status-coursework-lightgrey)

> **Built in 2020** | SLIIT Year 1 Semester 2 group project | Archived university work, tidied up and fixed for PHP 8 in 2026

A website for a fictional construction company, built as the group project for
**IT1100 Internet & Web Technologies** (Year 1, Semester 2, 2020) at SLIIT.

Visitors can browse the company's services, projects, awards, news and offers.
Clients can register a construction project and manage their profile, and admins
can answer and publish FAQ entries.

![EverGreen Constructions home page](docs/screenshots/home.jpg)

## Features

- Public pages: home, services, projects, awards, news, offers, about and contact
- Client registration (with project details), login, profile and profile editing
- Admin registration, login and profile
- FAQ: visitors ask questions; admins answer, publish, hide or delete them

## Screenshots

| Services | Projects |
|:---:|:---:|
| ![Services page](docs/screenshots/services.jpg) | ![Projects page](docs/screenshots/projects.jpg) |
| **Client registration** | **FAQ** |
| ![Client registration form](docs/screenshots/register.jpg) | ![FAQ page](docs/screenshots/faq.jpg) |

**FAQ admin:** answer, publish, hide or delete questions

![FAQ admin page](docs/screenshots/faq-admin.jpg)

All names and contact details shown are sample data.

## Tech stack

- HTML, CSS and JavaScript
- PHP 8 with `mysqli`
- MySQL or MariaDB

## How to run

You need PHP 8 and MySQL/MariaDB. WAMP and XAMPP both include them, along with
phpMyAdmin.

1. Go to your web root (`C:\wamp64\www` for WAMP, `C:\xampp\htdocs` for XAMPP)
   and clone the repository:

   ```bash
   git clone https://github.com/PulasthiTharaka/Construction_Management_System.git
   ```

2. Start Apache and MySQL, then open <http://localhost/phpmyadmin>.
3. Create a database named `cms`, select it, open the **Import** tab and import
   `Database/cms.sql`.
4. Copy `config.example.php` to `config.php` and enter your database details.
   A default local install usually has the username `root` and an empty password.
5. Open <http://localhost/Construction_Management_System/Homepage.html>.

### Demo accounts

| Role   | Login page    | Email                | Password    |
|--------|---------------|----------------------|-------------|
| Client | `Login.php`   | `client@example.com` | `client123` |
| Admin  | `adlogin.php` | `admin@example.com`  | `admin123`  |

All people and contact details in the sample data are made up.

## Known limitations

This is a first-year student project. **Do not use it in production.**

- Passwords are stored as plain text.
- SQL queries are built from user input, so they are open to SQL injection.
- There are no sessions: profile, edit and admin pages do not check who is logged in.
- Editing a profile matches records by their old values, not by client ID.
- The layout is not responsive; zoom in or out to suit your screen.

## Repository layout

```
*.html, *.php         Pages and form handlers
css/, js/, img/       Styles, scripts and images
Database/cms.sql      Database schema and sample data
config.example.php    Template for your database settings
docs/screenshots/     Images used in this README
```

## Team

Group MLB_PG.04.01_02:

- Perera P.L.D.N.
- Fernando M.I.N.
- Gunasekara P.T.E.W.
- Dilthara H.T.T.
- Serasingha K.A.E.Y.D.

## Credits

Images were collected for coursework and belong to their respective owners.
