# Fixed cost assumptions

Updated 12 October 2026. These are project-owned per-person planning allowances,
not live rates, guaranteed vendor prices or calculated quotations from a booking API.

| Destination | Stay per night | Food per day | Local travel per day | Sightseeing per day |
| --- | ---: | ---: | ---: | ---: |
| Goa | 1500 | 600 | 600 | 300 |
| Manali | 1200 | 500 | 800 | 300 |
| Jaipur | 1200 | 500 | 500 | 600 |
| Udaipur | 1400 | 500 | 500 | 700 |
| Mumbai | 1800 | 600 | 400 | 500 |
| Ahmedabad | 1000 | 450 | 450 | 300 |

Amounts are rupees per person. Accommodation is a simple per-person allowance;
the project does not select rooms or optimize room occupancy. Nights = days - 1.
Food, local travel and sightseeing apply on every day. Sightseeing is a pooled
daily allowance, not an itemized admission-price total. Optional activities,
shopping and transport from home to the destination are excluded. High-season
surcharges are not modeled. Check opening hours and seasonal access before travel.

Budget level uses 1x these allowances; Standard uses 1.5x; Comfort uses 2x.
Choose the highest level whose entire group total fits the budget. Below the
base minimum, show the base costs and disable/reject saving. Do not stretch a
tiny budget into an unrealistic estimate. Fixed routes do not change by level.

## Context consulted

Official tourism pages provide context for destinations and accommodation;
none of these sources supplies this application's complete cost table.

- GTDC downloads lists a 16 June to 22 December 2026 accommodation tariff card:
  https://goa-tourism.com/download/
- Gujarat Tourism destination information:
  https://gujarattourism.com/central-zone/ahmedabad.html
- Ahmedabad district accommodation information:
  https://ahmedabad.nic.in/accommodation/

No website calls these sources at runtime. Change rates only in
Code/Itinerary.cs -> GetBudgetRates, and explain the assumptions in the viva.
Saved trips keep their original stored daily estimates; this update does not
rewrite past records. The saved view deliberately uses stored totals rather
than calculating historical prices from today's presets.
