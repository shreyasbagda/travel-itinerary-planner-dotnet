# Show GitHub in the final exam

Repository: https://github.com/shreyasbagda/travel-itinerary-planner-dotnet

The repository is private. Show it while signed in; the link alone does not grant access. Add a collaborator only if faculty asks, using the correct GitHub username.

1. Show the README and source folders.
2. Open the commits list on `main`.
3. Open **Describe saved itineraries consistently on Home and About** to show the actual changed lines.
4. Explain: a commit saves a local version; push uploads commits to GitHub.
5. Explain `.gitignore`: local databases, build output and Visual Studio settings are excluded. SQL scripts make a fresh clone runnable.

Git tracking began on 29 November 2026. The initial commit imports the already-developed project. Later commits are real final-preparation changes, not records of earlier development.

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
