# PetShop

Mobile application built in Flutter for exploring pet products, managing local favorites with SQLite, and managing a shopping cart.

## Access Credentials

- **Student:** Luis Daniel Granda Ibarra
- **Email:** `u20241e401@upc.edu.pe`
- **Password:** `lgranda`

## Features

- **Login:** Authenticates against `POST /api/users/login` and stores the session JWT token.
- **Home:** Tabbed navigation (`Products`, `Favorites`, `Cart`).
- **Products:** Fetches `GET /api/products` and displays each item's image, name, and price.
- **Product Detail:** Displays image, name, price, description, stock, quantity selector (`+/-`), **Add to Favorites**, and **Add to Cart**.
- **Favorites:** Persisted locally using `sqflite` (`petshop.db`), allowing users to view and remove saved items.
- **Cart:** Syncs with `GET /api/cart` and `POST /api/cart`, supporting quantity updates (`+/-`) and displaying the cart total.

## Running the Project

```bash
flutter pub get
flutter run
```
