# trips-viewer

A trips list and a trip detail screen, built in Flutter. Each trip has a cover image, a status, a date range, its participants and a count of unfinished tasks. You can filter the list by status and open a trip to see the rest.

Live: https://ghon4.github.io/trips-viewer/

The data comes from a bundled JSON file. There is no backend and nothing is saved.

## What it does

- Seven trips, one column on a phone and a grid from 768 px up.
- A card carries the cover image, the title, the date range as "Jan 16 - Jan 20, 2024", a status badge, the participants' avatars with an overflow count, and the unfinished tasks.
- Filter by status from the button beside the page title: All, Proposal Sent, Pending Approval, Ready for travel. The options are built from the statuses in the data, so a new one appears on its own.
- The detail screen shows the duration, the participants, the tasks and the trip's information rows.
- Loading, error and empty states, and a retry on the error state.

## What it does not do

- Add, edit, share and delete are menu items with nothing behind them. The Add button opens a dialog that says the feature comes later.
- There is no API and no persistence. `assets/trips_mock.json` is the whole data layer, and the app reads it on every launch.
- There are no tests.

## How it is put together

| Layer | Files | What lives there |
| --- | --- | --- |
| Domain | `lib/features/trips/domain/` | `Trip` and `Participant` entities, the `TripRepository` interface, and the `GetAllTrips` and `FilterTrips` use cases |
| Data | `lib/features/trips/data/` | `TripModel` and `ParticipantModel` with their JSON mapping, `TripLocalDataSource` reading the asset, and `TripRepositoryImpl` |
| Presentation | `lib/features/trips/presentation/` | The list and detail screens, the card, grid, status badge, avatar row and app bar widgets, and `TripsViewModel` |
| Core | `lib/core/` | Colours, dimensions, text styles, the date formatter and `ResponsiveBuilder` |

State is Riverpod. `lib/features/trips/presentation/providers/trips_provider.dart` wires the data source, repository, use cases and a `StateNotifier` viewmodel together; the screens read `tripsViewModelProvider` and never touch the repository. The viewmodel holds the list, the loading and error flags and the selected filter in one `TripsState`.

There is no code generation and no dependency injection package: the providers are the wiring.

Layout is decided in one place. `ResponsiveBuilder` switches at 768 px (tablet) and 1024 px (desktop), and the grid asks it for a list or a grid, so the breakpoints are not repeated in the widgets.

## Run it

```bash
flutter pub get
flutter run -d chrome      # or a device
```

To build for the web:

```bash
flutter build web --release --base-href /trips-viewer/
```

`firebase.json` points hosting at `build/web` with a single-page rewrite, for when this is deployed somewhere other than GitHub Pages.

## Notes

- Dates are stored as `16-01-2024` strings in the data and formatted for display in `lib/core/utils/date_formatter.dart`.
- The mock data is the shape the repository returns, so swapping the local data source for a remote one does not change the layers above it.
