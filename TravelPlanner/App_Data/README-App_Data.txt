App_Data folder
===============
TravelPlannerDB.mdf holds tables and rows; TravelPlannerDB_log.ldf is its log.

Before starting the updated website, run Database\CreateDatabase.bat.
The new setup preserves existing rows and adds the itinerary schema.
SQL Server LocalDB must be installed. Web.config uses |DataDirectory|
to locate this folder, so no machine-specific database path is needed.

If another project copy has newer data, keep and back up that copy's
App_Data folder. The packaged files come from the ZIP originally supplied.
Do not replace newer data with an older archive database.

ASP.NET protects App_Data from ordinary web downloads.
