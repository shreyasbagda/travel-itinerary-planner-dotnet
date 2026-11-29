using System;
using System.Collections.Generic;

namespace TravelPlanner
{
    public class ItineraryDay
    {
        public int DayNumber { get; set; }
        public string Morning { get; set; }
        public string Afternoon { get; set; }
        public string Evening { get; set; }
        public decimal EstimatedCost { get; set; }
        public decimal StayCost { get; set; }
        public decimal FoodCost { get; set; }
        public decimal TransportCost { get; set; }
        public decimal SightseeingCost { get; set; }
    }

    public class ItineraryPlan
    {
        public Booking Trip { get; set; }
        public decimal? PlannedBudget { get; set; }
        public List<ItineraryDay> Days { get; set; }
    }

    public class ItineraryQuote
    {
        public List<ItineraryDay> Days { get; set; }
        public string BudgetLevel { get; set; }
        public decimal MinimumTotal { get; set; }
        public decimal Total { get; set; }
    }

    // Small, ordinary C# methods: no API, AI service or paid booking system.
    public static class Itinerary
    {
        // Fixed planning allowances in rupees, not live hotel or ticket quotations.
        // Array order: stay per night, food per day, local travel per day, sightseeing per day.
        private static decimal[] GetBudgetRates(string destination)
        {
            switch (destination)
            {
                case "Goa": return new decimal[] { 1500, 600, 600, 300 };
                case "Manali": return new decimal[] { 1200, 500, 800, 300 };
                case "Jaipur": return new decimal[] { 1200, 500, 500, 600 };
                case "Udaipur": return new decimal[] { 1400, 500, 500, 700 };
                case "Mumbai": return new decimal[] { 1800, 600, 400, 500 };
                case "Ahmedabad": return new decimal[] { 1000, 450, 450, 300 };
                default: throw new ArgumentException("A fixed itinerary is not available for this destination yet.");
            }
        }

        public static ItineraryQuote CreateQuote(string destination, int count, int travelers, decimal budget)
        {
            if (count < 1 || count > 7) throw new ArgumentException("Choose between 1 and 7 days.");
            if (travelers < 1 || travelers > 6) throw new ArgumentException("Choose between 1 and 6 travelers.");
            if (budget <= 0 || budget > 10000000 || decimal.Round(budget, 2) != budget)
                throw new ArgumentException("Enter a valid total budget with at most two decimal places.");

            decimal[] rates = GetBudgetRates(destination);
            string[,] places = GetPlaces(destination);
            // A three-day trip has two nights; a one-day visit has no overnight stay.
            decimal minimum = ((count - 1) * rates[0] + count * (rates[1] + rates[2] + rates[3])) * travelers;
            decimal multiplier = 1m;
            string level = "Budget";
            if (budget >= minimum * 2m) { multiplier = 2m; level = "Comfort"; }
            else if (budget >= minimum * 1.5m) { multiplier = 1.5m; level = "Standard"; }

            List<ItineraryDay> days = new List<ItineraryDay>();
            for (int i = 0; i < count; i++)
            {
                ItineraryDay day = new ItineraryDay {
                    DayNumber = i + 1, Morning = places[i, 0], Afternoon = places[i, 1], Evening = places[i, 2],
                    StayCost = i < count - 1 ? rates[0] * multiplier : 0,
                    FoodCost = rates[1] * multiplier, TransportCost = rates[2] * multiplier,
                    SightseeingCost = rates[3] * multiplier
                };
                day.EstimatedCost = day.StayCost + day.FoodCost + day.TransportCost + day.SightseeingCost;
                days.Add(day);
            }
            return new ItineraryQuote { Days = days, BudgetLevel = level, MinimumTotal = minimum,
                Total = CalculateTotal(days, travelers) };
        }

        // Each row is one fixed day: morning, afternoon, evening.
        private static string[,] GetPlaces(string destination)
        {
            switch (destination)
            {
                case "Goa": return new string[,] {
                    { "Calangute Beach", "Fort Aguada", "Candolim Beach" },
                    { "Basilica of Bom Jesus", "Se Cathedral", "Fontainhas" },
                    { "Anjuna Beach", "Chapora Fort", "Vagator Beach" },
                    { "Miramar Beach", "Dona Paula viewpoint", "Mandovi riverside" },
                    { "Colva Beach", "Benaulim Beach", "Margao Municipal Garden" },
                    { "Reis Magos Fort", "Mapusa Market", "Baga Beach" },
                    { "Shantadurga Temple", "Mangueshi Temple", "Panaji Municipal Market" } };
                case "Manali": return new string[,] {
                    { "Hadimba Temple", "Museum of Himachal Culture and Folk Art", "Mall Road" },
                    { "Solang Valley", "Solang village", "Beas riverside at Manali" },
                    { "Vashisht Temple", "Jogini waterfall trail", "Vashisht village" },
                    { "Naggar Castle", "Nicholas Roerich Art Gallery", "Naggar village" },
                    { "Manu Temple", "Old Manali", "Manali Nature Park" },
                    { "Gadhan Thekchhokling Gompa", "Himalayan Nyingmapa Gompa", "Tibetan Market" },
                    { "Van Vihar", "Dhungri Forest", "Mall Road Market" } };
                case "Jaipur": return new string[,] {
                    { "Amber Fort", "Panna Meena ka Kund", "Jal Mahal viewpoint" },
                    { "City Palace", "Jantar Mantar", "Hawa Mahal" },
                    { "Albert Hall Museum", "Ram Niwas Garden", "Bapu Bazaar" },
                    { "Jaigarh Fort", "Nahargarh Fort", "Johari Bazaar" },
                    { "Galtaji Temple", "Sisodia Rani Garden", "Vidyadhar Garden" },
                    { "Birla Mandir", "Jawahar Circle", "World Trade Park" },
                    { "Patrika Gate", "Central Park", "Tripolia Bazaar" } };
                case "Udaipur": return new string[,] {
                    { "City Palace", "Jagdish Temple", "Gangaur Ghat" },
                    { "Saheliyon ki Bari", "Fateh Sagar Lake", "Sukhadia Circle" },
                    { "Sajjangarh Palace", "Sajjangarh Biological Park", "Ambrai Ghat" },
                    { "Bagore ki Haveli", "Lake Pichola", "Doodh Talai" },
                    { "Ahar Cenotaphs", "Ahar Museum", "Bapu Bazaar" },
                    { "Shilpgram", "Badi Lake", "Fateh Sagar promenade" },
                    { "Bharatiya Lok Kala Mandal", "Gulab Bagh", "Hathi Pol Bazaar" } };
                case "Mumbai": return new string[,] {
                    { "Gateway of India", "Colaba Causeway", "Marine Drive" },
                    { "Chhatrapati Shivaji Maharaj Vastu Sangrahalaya", "Kala Ghoda", "Girgaon Chowpatty" },
                    { "Sanjay Gandhi National Park", "Kanheri Caves", "Gorai Beach" },
                    { "Mount Mary Basilica", "Bandstand Promenade", "Carter Road" },
                    { "Siddhivinayak Temple", "Dadar Flower Market", "Shivaji Park" },
                    { "Hanging Gardens", "Mani Bhavan", "Kamala Nehru Park" },
                    { "Juhu Beach", "ISKCON Juhu", "Prithvi Theatre precinct" } };
                case "Ahmedabad": return new string[,] {
                    { "Sabarmati Ashram", "Sabarmati Riverfront", "Atal Bridge" },
                    { "Adalaj Stepwell", "Hutheesing Jain Temple", "Law Garden Market" },
                    { "Jama Masjid", "Bhadra Fort", "Manek Chowk" },
                    { "Kankaria Lake", "Kamla Nehru Zoo", "Kankaria promenade" },
                    { "Science City", "Vastrapur Lake", "Ahmedabad One Mall" },
                    { "Sidi Saiyyed Mosque", "Sarkhej Roza", "Victoria Garden" },
                    { "Swaminarayan Temple Kalupur", "Dada Harir Stepwell", "Parimal Garden" } };
                default: throw new ArgumentException("A fixed itinerary is not available for this destination yet.");
            }
        }

        public static decimal CalculateTotal(List<ItineraryDay> days, int travelers)
        {
            decimal perPerson = 0;
            foreach (ItineraryDay day in days) perPerson += day.EstimatedCost;
            return perPerson * travelers;
        }

        public static string Validate(DateTime date, int travelers, decimal budget, List<ItineraryDay> days)
        {
            if (date.Date < DateTime.Today || date.Date > DateTime.Today.AddYears(1))
                return "Choose a start date from today to one year from today.";
            if (travelers < 1 || travelers > 6) return "Choose between 1 and 6 travelers.";
            if (budget <= 0 || budget > 10000000 || decimal.Round(budget, 2) != budget)
                return "Enter a total budget from Rs. 0.01 to Rs. 1,00,00,000 with at most two decimal places.";
            if (days == null || days.Count < 1 || days.Count > 7) return "Choose between 1 and 7 days.";
            for (int i = 0; i < days.Count; i++)
            {
                ItineraryDay day = days[i];
                if (day == null || day.DayNumber != i + 1) return "Please generate your itinerary again.";
                if (!ValidActivity(day.Morning) || !ValidActivity(day.Afternoon) || !ValidActivity(day.Evening))
                    return "Day " + day.DayNumber + ": enter each activity using 1 to 200 characters.";
                if (day.EstimatedCost < 0 || day.EstimatedCost > 100000 || decimal.Round(day.EstimatedCost, 2) != day.EstimatedCost)
                    return "Day " + day.DayNumber + ": enter a cost from Rs. 0 to Rs. 1,00,000 with at most two decimal places.";
            }
            if (CalculateTotal(days, travelers) > budget)
                return "Your budget is below this itinerary's minimum estimate. Increase it, reduce the days or choose fewer travelers.";
            return "";
        }

        private static bool ValidActivity(string activity)
        {
            return !string.IsNullOrWhiteSpace(activity) && activity.Trim().Length <= 200;
        }

        // Completion describes the scheduled dates, not proof of an actual visit.
        public static string GetStatus(DateTime startDate, int dayCount, string storedStatus, DateTime today)
        {
            if (storedStatus == "Cancelled") return "Cancelled";
            DateTime endDate = startDate.Date.AddDays(Math.Max(1, dayCount) - 1);
            if (today.Date < startDate.Date) return "Upcoming";
            if (today.Date <= endDate) return "Ongoing";
            return "Completed";
        }
    }
}
