# How to Open and Run this Project in Visual Studio

---

## Step 0 — What you need installed

**Visual Studio 2022** (the free *Community* edition is fine) with this workload ticked:

> **ASP.NET and web development**

**How to check / add it:**

1. Press the Windows key, type **Visual Studio Installer**, open it.
2. Next to Visual Studio 2022, click **Modify**.
3. Tick **ASP.NET and web development** if it is not already ticked.
4. Click **Modify** and wait for it to finish.

This workload gives you Web Forms (`.aspx`), IIS Express and the SQL Server LocalDB engine.

---

## Step 1 — Put the folder somewhere simple

Extract / copy the `TravelPlanner` folder to a short path, for example:

```
C:\Projects\TravelPlanner
```

Avoid long paths like Downloads with many sub-folders — it can cause build errors.

Your folder should look like this:

```
TravelPlanner\
├── TravelPlanner.sln          <-- this is the file you open
├── Docs\
└── TravelPlanner\
    ├── TravelPlanner.csproj
    ├── Site.Master            (navbar + footer)
    ├── Default.aspx           (Home)
    ├── Login.aspx
    ├── ... (12 pages in total)
    ├── Content\site.css
    ├── App_Data\                        (TravelPlannerDB.mdf goes here)
    └── Database\
        ├── CreateDatabase.bat           <-- double-click this to build the database
        └── TravelPlannerDB-Tables.sql
```

---

## Step 2 — Open the project

**Easiest way:** double-click **`TravelPlanner.sln`**.

**Or from inside Visual Studio:**

1. Open Visual Studio 2022.
2. Click **Open a project or solution**.
3. Go to your folder and select **`TravelPlanner.sln`** → **Open**.

> If Visual Studio shows a security warning about the project, click **OK / Trust**.

---

## Step 3 — Where the code is (Solution Explorer)

On the right side you will see the **Solution Explorer** panel.
If you cannot see it: menu **View → Solution Explorer** (or `Ctrl + Alt + L`).

Click the small **arrow** next to `TravelPlanner` to expand it. You will see every file.

**Each page has 2 parts.** Click the arrow next to a page to see them:

```
Default.aspx              <-- the design (HTML)
   └── Default.aspx.cs    <-- the C# code (code-behind)
```

| To see this | Do this |
|---|---|
| The HTML / layout of a page | Double-click `Default.aspx` |
| The C# code of a page | Click the arrow next to `Default.aspx`, double-click `Default.aspx.cs` |
| Quick switch to the C# code | Open the `.aspx`, then press **F7** |
| Quick switch back to the HTML | Press **Shift + F7** |
| The navbar and footer | Double-click `Site.Master` |
| All the colours and styling | `Content` folder → `site.css` |
| The database script | `Database` folder → `TravelPlannerDB-Tables.sql` |
| The database file itself | `App_Data` folder → `TravelPlannerDB.mdf` |

**Design view vs Source view:** at the bottom-left of an open `.aspx` file there are three small tabs — **Design**, **Split**, **Source**. Use **Source** to see and edit the HTML (this is the one you will use most).

---

## Step 4 — Run the website

1. At the top of Visual Studio, find the green ▶ **play** button. It should say **IIS Express**.
2. Click it (or just press **F5**).
3. Visual Studio builds the project and opens your browser at something like `http://localhost:44301/`.
4. The **Home** page opens first.

**To stop the website:** press the red ■ **Stop** button in Visual Studio, or press `Shift + F5`.

> **Tip:** Press `Ctrl + F5` instead of `F5` to run without the debugger. It starts faster and you can refresh the browser after each change.

---

## Step 5 — Check that all pages are connected

Click through this path to show your faculty that the layouts are linked:

```
Home → Destinations → View Details → Plan This Trip
     → Confirm Trip → Booking Confirmed → View My Trips
```

Also check the navbar: **Home, Destinations, My Trips, Favorites, About, Contact**, plus the **Login** and **Register** buttons. The link of the page you are on turns **blue** — that is done in `Site.Master.cs`.

---

## Step 6 — Create the database (.mdf file)

Your database is a file called **`TravelPlannerDB.mdf`** that lives inside the
project's **App_Data** folder, together with its log file `TravelPlannerDB_log.ldf`.

> **Why App_Data?** The database file then travels with the project — copy the
> folder to a pen drive, open it on a lab PC, and the data is still there. Also,
> IIS never serves files from App_Data, so nobody can download your database
> through the browser. That is why it is the correct place to keep it.

---

### The easy way — double-click one file

1. Open the folder `TravelPlanner\TravelPlanner\Database`
2. Double-click **`CreateDatabase.bat`**
3. A black window opens and does everything for you:
   - creates the `App_Data` folder if it is missing
   - creates `TravelPlannerDB.mdf` and `TravelPlannerDB_log.ldf` inside it
   - creates all 7 tables with their keys and relationships
   - inserts the sample data
4. When it prints **"DONE - Database created successfully"** and lists the
   7 table names, press any key to close it.

**Then show the file inside Visual Studio:**

1. In **Solution Explorer**, click the **Show All Files** button
   (the small icon with dotted lines at the top of the Solution Explorer panel).
2. The `App_Data` folder now appears with `TravelPlannerDB.mdf` in it.
3. Right-click **`TravelPlannerDB.mdf`** → **Include In Project**.

That is it. Double-click the `.mdf` to browse the tables.

> **If the black window says LocalDB is not installed:** open **Visual Studio
> Installer** → **Modify** → **Individual components** tab → search `LocalDB`
> → tick **SQL Server Express 2019 LocalDB** → **Modify**. Then run the
> `.bat` file again. (This is also why the "Service-based Database" template
> was missing from Add New Item.)

---

### The manual way — if you prefer doing it yourself

Useful to know for the viva, because it shows you understand what the script does.

1. In Visual Studio: **View → SQL Server Object Explorer**
2. Expand **SQL Server → (localdb)\MSSQLLocalDB**
3. Right-click **Databases** → **New Query**
4. Paste the following, **changing the two paths** to your own project folder:

```sql
CREATE DATABASE TravelPlannerDB
ON PRIMARY
(
    NAME = 'TravelPlannerDB',
    FILENAME = 'C:\Users\shrey\Desktop\TravelPlanner\TravelPlanner\App_Data\TravelPlannerDB.mdf'
)
LOG ON
(
    NAME = 'TravelPlannerDB_log',
    FILENAME = 'C:\Users\shrey\Desktop\TravelPlanner\TravelPlanner\App_Data\TravelPlannerDB_log.ldf'
);
```

   *(The `App_Data` folder must already exist. If it does not: in Solution
   Explorer right-click the project → **Add → New Folder** → name it `App_Data`.)*

5. Press **Execute** (`Ctrl + Shift + E`). The `.mdf` file is now created.
6. Right-click the new **TravelPlannerDB** in SQL Server Object Explorer → **New Query**
7. Open `Database\TravelPlannerDB-Tables.sql`, copy everything (`Ctrl + A`, `Ctrl + C`),
   paste it into the query window and press **Execute**.
8. You should see **"Command(s) completed successfully."**

> Use **`TravelPlannerDB-Tables.sql`**, not the ServerVersion file. The Tables
> file has no `CREATE DATABASE` line in it, because the `.mdf` file you just
> made *is* the database.

---

### Check that it worked

In **SQL Server Object Explorer**, expand **TravelPlannerDB → Tables**. All 7 should be listed:

```
Bookings, BookingStatus, Categories, ContactMessages,
Destinations, Favorites, Users
```

Right-click any table → **View Data** to see the sample rows.
This is exactly what to show your faculty if they ask to see your database.

---

### Where the connection string is

Open **Web.config**. The database is already wired up:

```xml
<add name="TravelPlannerDB"
     connectionString="Data Source=(LocalDB)\MSSQLLocalDB;
                       AttachDbFilename=|DataDirectory|\TravelPlannerDB.mdf;
                       Integrated Security=True"
     providerName="System.Data.SqlClient" />
```

`|DataDirectory|` is a shortcut that automatically means the **App_Data** folder,
which is why this line never has to change on a different computer.

---

## Common problems and fixes

| Problem | Fix |
|---|---|
| "The project type is not supported" | The ASP.NET workload is missing — go back to Step 0. |
| Build error about `System.Web` | Right-click the project → **Properties** → set **Target Framework** to **.NET Framework 4.8**. |
| Page opens but has no colours | `Content/site.css` was not copied. Check it exists in Solution Explorer. |
| Icons do not appear | The icon font loads from the internet. Connect to Wi-Fi once, or ignore — the layout still works. |
| Port already in use | Close the old browser tab, stop debugging, and press F5 again. |
| Changes do not show in browser | Press `Ctrl + F5` in the browser to hard-refresh. |
| "Service-based Database" / "SQL Server Database" adds nothing | LocalDB is not installed. Use `CreateDatabase.bat` in Step 6 — it tells you exactly what to install. |
| `CREATE DATABASE permission denied` when running the SQL | You ran `TravelPlannerDB-ServerVersion.sql` against the App_Data `.mdf`. Use `TravelPlannerDB-Tables.sql` instead. |
| The `.mdf` exists on disk but not in Solution Explorer | Click **Show All Files** at the top of Solution Explorer, then right-click the file → **Include In Project**. |
| `CreateDatabase.bat` closes instantly | Right-click it → **Run as administrator**, or open PowerShell in that folder and run `.\\CreateDatabase.ps1` to read the error. |
| `Database 'TravelPlannerDB' already exists. Cannot attach` | The same `.mdf` name is already attached to LocalDB from an older copy. In **SQL Server Object Explorer**, right-click the old `TravelPlannerDB` → **Delete** (tick *Close existing connections*), then run the project again. |
| `Cannot open user default database` / `.mdf` is in use | Stop debugging, close the query window, then in SQL Server Object Explorer right-click the database → **Detach** or **Close Connection**. |
| You copied the project and the data is gone | You copied only the `.aspx` files. The `.mdf` and `.ldf` inside **App_Data** must be copied too. |
