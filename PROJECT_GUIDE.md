# Pulse Fitness Project Guide

## App startup

- `lib/main.dart` registers `FitnessController` with GetX and starts `FitnessApp`.
- `lib/app.dart` creates the `GetMaterialApp`, applies light/dark themes, and opens `MainScreen`.
- `lib/core/theme/app_theme.dart` contains the app colors and both theme definitions.

## Main navigation

### `MainScreen`

File: `lib/screens/main_screen.dart`

This is the app shell. It:

- Holds the four main pages in an `IndexedStack`.
- Reads `selectedIndex` from the controller to choose the visible page.
- Shows the bottom navigation bar.
- Sends taps to `FitnessController.changePage()`.

The `IndexedStack` keeps the pages alive while the user changes tabs.

## Pages

### Home page

File: `lib/screens/home_screen.dart`

Shows a daily fitness summary:

- Greeting and current date.
- Activity rings for steps, active minutes, calories, and distance.
- Four statistic cards.
- A seven-day activity chart.
- Two recent activity items.

The date is created by `_today(
    selectedColor: Color(alpha: 1.0000, red: 0.3294, green: 0.4706, blue: 1.0000, colorSpace: ColorSpace.sRGB)
    contentPadding: EdgeInsets.zero
    onTap: Closure: () => void
DecoratedBox: DecoratedBox
    bg: BoxDecoration(color: Color(alpha: 1.0000, red: 0.1059, green: 0.1255, blue: 0.1882, colorSpace: ColorSpace.sRGB), borderRadius: BorderRadius.circular(17.0))
        color: Color(alpha: 1.0000, red: 0.1059, green: 0.1255, blue: 0.1882, colorSpace: ColorSpace.sRGB)
        borderRadius: BorderRadius.circular(17.0)
════════════════════════════════════════════════════════════════════════════════
I/Choreographer(23164): Skipped 389 frames!  The application may be doing too much work on its main thread.
D/IMGGralloc(23164): Gralloc Register  w:540, h:1148, f:0x101, usage:0xb00, ui64Stamp:149243, sSize:2506752, line = 2451
D/IMGGralloc(23164): Gralloc Register  w:540, h:1208, f:0x101, usage:0xb00, ui64Stamp:149246, sSize:2646016, line = 2451
D/os.LiceInfo(23164): instance successfully. com.transsion.message.bank.v1.MessageBankLice@24c099f from com.transsion.message.bank.IMessageBankLice
D/IMGGralloc(23164): Gralloc Register  w:540, h:1148, f:0x101, usage:0xb00, ui64Stamp:149301, sSize:2506752, line = 2451)`. The rings use `ActivityRingsPainter`, while the cards and activity rows use reusable widgets.

### Activity page

File: `lib/screens/activity_screen.dart`

Provides a closer look at today’s progress:

- Current step count and progress bar.
- Distance, calories, and active-minute cards.
- Weekly activity chart.

It uses the same controller values as the Home page, so both pages show the same fitness data.

### Workouts page

File: `lib/screens/workouts_screen.dart`

Lists workout options:

- A “Ready to move?” introduction card.
- Walking, running, strength training, and cycling categories.
- Recent workouts.

The “Start workout” button currently only displays a “Coming soon” snackbar. Workout tracking is not implemented yet.

### Profile page

File: `lib/screens/profile_screen.dart`

Shows profile and preferences:

- Basic profile information.
- Weight, height, and daily step goal rows.
- Dark-mode switch.
- Notification and About rows.

Most profile values are placeholders. The dark-mode switch calls `FitnessController.toggleTheme()`.

## Controller

File: `lib/controllers/fitness_controller.dart`

`FitnessController` stores shared app state:

- `selectedIndex`: current navigation tab.
- `isDark`: current theme preference.
- Steps, goals, calories, active minutes, and distance values.
- `changePage()`: changes the selected tab.
- `toggleTheme()`: changes the theme state and asks GetX to change the theme mode.

The fitness values are currently hardcoded; there is no database, sensor, or saved-user-data connection yet.

## Reusable widgets

File: `lib/widgets/common_widgets.dart`

- `PageHeading`: title and subtitle used by inner pages.
- `SectionTitle`: section heading with an optional action label.
- `RingLegend`: label and color marker for activity rings.
- `StatCard`: metric card with an icon, value, unit, and progress bar.
- `ActivityTile`: row for a recent activity.
- `WorkoutCategory`: row for a workout type.
- `ProfileTile`: row for profile and settings items.

## Charts and drawing

- `lib/widgets/activity_rings_painter.dart` draws the four circular progress rings with a `CustomPainter`.
- `lib/widgets/weekly_activity_chart.dart` builds the seven-day bar chart using `fl_chart`.

## Current limitations

- Fitness values are sample data.
- Workout tracking, notifications, profile editing, and history are placeholders.
- Theme state is held in memory only and resets when the app restarts.
