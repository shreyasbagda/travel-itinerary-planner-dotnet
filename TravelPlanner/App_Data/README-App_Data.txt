App_Data folder
===============

Your database file (TravelPlannerDB.mdf) lives in THIS folder.

If you do not see TravelPlannerDB.mdf here yet, you have not created it
on this computer. Follow "Step 6 - Create the database (.mdf)" in
Docs\How-To-Open-In-Visual-Studio.md.

After you create it, this folder will contain:

    TravelPlannerDB.mdf        <-- the database (tables + data)
    TravelPlannerDB_log.ldf    <-- the transaction log

Why the database is kept here:
  - |DataDirectory| in Web.config points to this folder, so the
    connection string works on any computer without changing it.
  - The .mdf travels with the project, so you can copy the project to
    a pen drive and it still opens with all the data.
  - IIS never serves files from App_Data, so the database cannot be
    downloaded by a visitor. This is why it must be kept here and not
    in a normal folder.
