# Custom ESX Legacy FiveM Server (Plug-and-Play Skeleton)

This repository provides a **ready-to-wire** ESX Legacy server layout with MySQL, `ox_lib`, `ox_inventory`, and custom resources. It is designed to be **drop-in** once you add the official dependencies in `resources/[dependencies]`.

## ✅ What’s Included
- **ESX Legacy-ready structure**
- **MySQL (oxmysql) configuration**
- **Custom menu system** (using `ox_lib` context UI)
- **Custom inventory integration layer** (wrapping `ox_inventory`)
- **Starter job framework** (example with player job meta)
- **Admin commands** (`/setgroup`, `/stafftag`)
- **SQL bootstrap** for essential tables

## 📦 Required Dependencies
Place these resources inside `resources/[dependencies]`:
- `es_extended` (ESX Legacy)
- `oxmysql`
- `ox_lib`
- `ox_inventory`

## ⚙️ Installation
1. Place your dependencies in `resources/[dependencies]`.
2. Run the SQL file in `sql/bootstrap.sql`.
3. Update `server.cfg` with your database credentials.
4. Start the server.

## 🗂️ Resource Overview
```
resources/
  [core]/
    custom_core/        -> core helpers + config validation
  [custom]/
    custom_menu/        -> custom ox_lib context menu
    custom_inventory/   -> ox_inventory wrapper + items/shops
    custom_jobs/        -> example job system + exports
    custom_admin/       -> /setgroup and /stafftag commands
```

## 🔧 Quick Start
- Ensure `server.cfg` loads dependencies first.
- Use `/menu` to open the custom context menu.
- Use `/giveitem` to give items from the inventory layer.
- Use `/setgroup [playerId] [group]` to change permission groups.
- Use `/stafftag` to toggle your staff tag state (integrate with HUD/nameplates).

## Notes
This is an **ESX Legacy**-aligned setup meant to be extended with your own cars and additional scripts.
