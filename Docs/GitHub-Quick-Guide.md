# Show GitHub in the final exam

Repository: https://github.com/shreyasbagda/travel-itinerary-planner-dotnet

The repository is private. Show it while signed in; the link alone does not grant access. Add a collaborator only if faculty asks, using the correct GitHub username.

1. Show the README and source folders.
2. Open the commits list on `main`.
3. Open **Describe saved itineraries consistently on Home and About** to show the actual changed lines.
4. Explain: a commit saves a local version; push uploads commits to GitHub.
5. Explain `.gitignore`: local databases, build output and Visual Studio settings are excluded. SQL scripts make a fresh clone runnable.

## Original version and actual import dates

- **8 October 2026:** the original version's date, supplied by the project owner. Its recovered source is on [original-snapshot-2026-10-08](https://github.com/shreyasbagda/travel-itinerary-planner-dotnet/tree/original-snapshot-2026-10-08).
- **29 November 2026:** Git tracking, the GitHub upload and the historical snapshot import actually happened. The historical commit retains this actual import date as its committer date.
- Later final-preparation commits keep their real author and committer dates. The website on `main` remains the final itinerary planner.

The recovered snapshot's author date is 8 October. No time was supplied, so 00:00 +05:30 is only a date placeholder. The older source and the current version are connected by a merge that keeps the current website. This does not claim that GitHub was used in October or demonstrate continuous development history.

Simple explanation: "We made the earlier version by 8 October. We imported that source into Git on 29 November and preserved its reported date separately from the import date. The later commits record our final preparation."

## Useful commands

Run in the folder containing `TravelPlanner.sln`:

```text
git status
git log --oneline -5
git diff
```

After checking a real change, stage its named files, commit with a clear message and push. Visual Studio's **Git Changes** panel offers these actions too. Keep passwords, local databases and unrelated personal files out of commits.

## Fresh clone

Open `TravelPlanner.sln`; run `TravelPlanner/Database/CreateDatabase.bat`; rebuild; start with Ctrl+F5. GitHub stores the source; it does not run this ASP.NET application.
