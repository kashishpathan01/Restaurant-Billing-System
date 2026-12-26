# Restaurant Billing System (Offline — Windows Forms)

Simple, fast **offline restaurant billing software** built with **C# Windows Forms** for **Visual Studio Community**.
**No database. No internet required.** All food menu items and generated bills are saved as local files right beside the application.

---

## Included Features (Sirf Required Features)

1. **Food Items & Prices List** — Stored in local `menu.json` (with built-in search & **Edit Menu** button).
2. **Select Item** — Click any row in the menu list (double-click adds quickly).
3. **Enter Quantity** — Numeric quantity box (1–999, press `Enter` to add).
4. **Add to Bill** — Adds item to the bill (automatically merges duplicate items).
5. **Remove Item** — Select a row and click **Remove Selected Item** (or press `Delete`). Also includes **Clear All**.
6. **Automatic Subtotal** — Updates immediately as items are added or removed.
7. **Discount (Optional)** — Enter optional Rs. discount; automatically capped at subtotal.
8. **Grand Total** — Live calculation (`Subtotal - Discount`).
9. **Generate Bill** — Saves a formatted `.txt` receipt and `.json` bill record in the local `Bills\` folder with auto-incrementing bill numbers (`BILL-0001`, `BILL-0002`, ...).
10. **Print Bill / Save as PDF** — Opens Print Preview (choose any printer) or saves straight to PDF via Windows built-in **Microsoft Print to PDF**.

---

## Default Menu Items

Pre-seeded automatically on first launch in `menu.json`:
- **Burger** — Rs. 350
- **Fries** — Rs. 200
- **Cold Drink** — Rs. 100
- Plus Zinger Burger, Beef Smash Burger, Chicken Roll, Club Sandwich, Loaded Cheese Fries, Chicken Nuggets (6 pcs), Chicken Pizza (M), Mint Margarita, Tea / Chai, and Mineral Water.

Click **Edit Menu** in the top header anytime to add, update, or delete food items and prices offline.

---

## Project Structure

```
RestaurantBillingSystem/
├── RestaurantBillingSystem.sln          # Open this in Visual Studio Community
├── Publish-Offline.bat                  # Creates Deploy/ folder for restaurant PC
└── RestaurantBillingSystem/
    ├── RestaurantBillingSystem.csproj   # .NET 10 Windows Forms (zero NuGet packages)
    ├── Program.cs                       # Application entry point
    ├── Models/
    │   └── BillingModels.cs             # MenuItemModel, BillLineItem, SavedBill
    ├── Services/
    │   ├── LocalStorageService.cs       # menu.json + Bills/*.txt & *.json storage
    │   └── ReceiptPrinter.cs            # Print Preview, Printer & Save as PDF
    └── Forms/
        ├── MainForm.cs                  # Main billing screen logic
        ├── MainForm.Designer.cs         # Visual Studio WinForms layout
        └── ManageMenuForm.cs            # Add/edit/delete menu items dialog
```

---

## How to Run in Visual Studio Community

1. Open `RestaurantBillingSystem.sln` in **Visual Studio Community**.
2. Press **F5** (or click **Start**).
3. Select items, enter quantities, click **Add to Bill**, add an optional discount, then click **Generate Bill**, **Print Bill**, or **Save as PDF**.

## How to Deploy Offline on a Restaurant PC

1. Run `Publish-Offline.bat` (or run `dotnet publish` in Release mode).
2. Copy the generated `Deploy\` folder to the restaurant computer (via USB drive — no internet needed).
3. Double-click `RestaurantBillingSystem.exe` to start billing!
   - All saved bills appear inside `Deploy\Bills\`.
   - The menu is stored in `Deploy\menu.json`.
