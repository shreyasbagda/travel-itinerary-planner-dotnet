using System;
using System.Collections.Generic;
using TravelPlanner;
class ItineraryTests
{
    static int passed;
    static void Check(bool ok, string name) { if (!ok) throw new Exception("FAIL: " + name); passed++; Console.WriteLine("PASS: " + name); }
    static void Reject(Action action, string name)
    {
        bool rejected = false;
        try { action(); } catch (ArgumentException) { rejected = true; }
        Check(rejected, name);
    }
    static void Main()
    {
        var start = new DateTime(2026, 10, 14);
        Check(Itinerary.GetStatus(start, 3, "Upcoming", start.AddDays(-1)) == "Upcoming", "Before start");
        Check(Itinerary.GetStatus(start, 3, "Upcoming", start) == "Ongoing", "Start day inclusive");
        Check(Itinerary.GetStatus(start, 3, "Upcoming", start.AddDays(2)) == "Ongoing", "Last day inclusive");
        Check(Itinerary.GetStatus(start, 3, "Upcoming", start.AddDays(3)) == "Completed", "After final day");
        Check(Itinerary.GetStatus(start, 3, "Cancelled", start.AddDays(3)) == "Cancelled", "Cancelled stays cancelled");
        Check(Itinerary.GetStatus(start, 0, "Upcoming", start) == "Ongoing", "Legacy trip lasts one day");
        Check(Itinerary.GetStatus(start, 0, "Upcoming", start.AddDays(1)) == "Completed", "Legacy completion");
        Check(Itinerary.GetStatus(start, 3, "Completed", start.AddDays(-1)) == "Upcoming", "Dates correct a stale seeded status");
        Check(Itinerary.GetStatus(new DateTime(2026, 12, 31), 3, "Upcoming", new DateTime(2027, 1, 2)) == "Ongoing", "Year crossing");

        var q = Itinerary.CreateQuote("Goa", 3, 2, 20000);
        Check(q.BudgetLevel == "Budget" && q.MinimumTotal == 15000 && q.Total == 15000, "Goa fixed budget estimate");
        Check(q.Days[0].EstimatedCost == 3000 && q.Days[1].EstimatedCost == 3000 && q.Days[2].EstimatedCost == 1500, "Daily costs include two nights only");
        Check(q.Days[2].StayCost == 0 && q.Days[2].FoodCost == 600, "Last day no hotel charge");
        Check(q.Days[0].Morning == "Calangute Beach" && q.Days[2].Evening == "Vagator Beach", "Fixed Goa route");
        Check(Itinerary.CreateQuote("Goa",3,2,22499.99m).BudgetLevel == "Budget", "Below Standard threshold");
        Check(Itinerary.CreateQuote("Goa",3,2,22500m).Total == 22500m, "Standard threshold inclusive");
        Check(Itinerary.CreateQuote("Goa",3,2,24000m).BudgetLevel == "Standard", "Standard selected within budget");
        Check(Itinerary.CreateQuote("Goa",3,2,29999.99m).BudgetLevel == "Standard", "Below Comfort threshold");
        Check(Itinerary.CreateQuote("Goa",3,2,30000m).BudgetLevel == "Comfort", "Comfort threshold inclusive");
        Check(Itinerary.CreateQuote("Goa",3,2,100000m).Total == 30000m, "Large budget does not inflate price indefinitely");
        var low = Itinerary.CreateQuote("Goa",3,2,14999.99m);
        Check(low.Total == 15000m, "Low budget does not invent cheaper rates");
        Check(Itinerary.Validate(DateTime.Today,2,14999.99m,low.Days) != "", "Cannot save below minimum");
        Check(Itinerary.Validate(DateTime.Today,2,15000m,q.Days) == "", "Can save at exact minimum");
        var one = Itinerary.CreateQuote("Goa",1,1,1500m);
        Check(one.Total == 1500m && one.Days[0].StayCost == 0, "One-day trip has no hotel night");
        var again = Itinerary.CreateQuote("Goa",3,2,20000m);
        q.Days[0].Morning = "Changed locally"; q.Days[0].EstimatedCost = 1;
        Check(again.Days[0].Morning == "Calangute Beach" && again.Total == 15000, "Independent regenerated quotes");

        foreach (string city in new[] { "Goa", "Manali", "Jaipur", "Udaipur", "Mumbai", "Ahmedabad" })
        {
            var seven = Itinerary.CreateQuote(city,7,6,10000000);
            Check(seven.Days.Count == 7 && seven.Days[6].DayNumber == 7, city + " full seven-day route");
            bool valid = true; decimal sum = 0;
            foreach (var day in seven.Days)
            {
                valid = valid && !string.IsNullOrWhiteSpace(day.Morning) && !string.IsNullOrWhiteSpace(day.Afternoon)
                    && !string.IsNullOrWhiteSpace(day.Evening) && day.EstimatedCost > 0
                    && day.EstimatedCost == day.StayCost + day.FoodCost + day.TransportCost + day.SightseeingCost;
                sum += day.EstimatedCost;
            }
            Check(valid && seven.Total == sum * 6, city + " places and cost breakdown");
            Check(seven.Total <= 10000000 && Itinerary.Validate(DateTime.Today,6,10000000,seven.Days) == "", city + " saved-plan validity");
            Check(seven.Days[6].StayCost == 0, city + " final day has no stay charge");
        }
        Reject(() => Itinerary.CreateQuote("Goa",0,2,20000), "Zero days rejected");
        Reject(() => Itinerary.CreateQuote("Goa",8,2,20000), "Eight days rejected");
        Reject(() => Itinerary.CreateQuote("Goa",3,0,20000), "Zero travelers rejected");
        Reject(() => Itinerary.CreateQuote("Goa",3,7,20000), "Seven travelers rejected");
        Reject(() => Itinerary.CreateQuote("Goa",3,2,0), "Zero budget rejected");
        Reject(() => Itinerary.CreateQuote("Goa",3,2,-1), "Negative budget rejected");
        Reject(() => Itinerary.CreateQuote("Goa",3,2,10000001), "Budget cap");
        Reject(() => Itinerary.CreateQuote("Goa",3,2,1.001m), "Budget precision");
        Reject(() => Itinerary.CreateQuote("Unknown",3,2,20000), "Unsupported city rejected");
        Check(Itinerary.Validate(DateTime.Today.AddDays(-1),2,20000,again.Days) != "", "Past date rejected");
        Check(Itinerary.Validate(DateTime.Today.AddYears(1).AddDays(1),2,20000,again.Days) != "", "Distant date rejected");
        Check(Itinerary.Validate(DateTime.Today,2,20000,new List<ItineraryDay>()) != "", "Empty plan rejected");
        Console.WriteLine("Passed " + passed + " checks.");
    }
}
