# TaskFlow - Modern Task Management App

A modern Flutter task management application with beautiful UI, smooth animations, and enhanced user experience.

## Features Implemented

### Enhanced UI/UX Features ✨
- **Modern Design System**: Beautiful gradients, shadows, and glassmorphism effects
- **Smooth Animations**: Micro-interactions, scale effects, and page transitions
- **Enhanced Task Cards**: Gradient status indicators with animated interactions
- **Beautiful Forms**: Glassmorphism header, animated inputs, and visual hierarchy
- **Gradient Backgrounds**: Modern color transitions throughout the app
- **Enhanced Empty States**: Beautiful illustrations and call-to-action buttons
- **Loading Animations**: Gradient loading indicators with descriptive text
- **Centered FAB**: Floating action button positioned at center bottom

### Core Requirements ✅
- **Task Data Model**: Title, Description, Due Date, Status (To-Do, In Progress, Done), Blocked By
- **Main List View**: Displays all tasks with visual distinction for blocked tasks
- **Task Creation/Edit**: Full CRUD operations with form validation
- **2-Second Delay Simulation**: Loading states and disabled buttons during operations
- **Drafts Feature**: Automatically saves form data when user navigates away
- **Search & Filter**: Real-time search with status filtering

### Stretch Goal ✅
- **Debounced Autocomplete Search**: 300ms debounce with text highlighting in results

## Technical Implementation

### Track Chosen: **B - Mobile Specialist**
- **Frontend**: Flutter & Dart
- **Database**: SQLite for local persistence
- **State Management**: Provider pattern
- **Architecture**: Clean separation of concerns (Models, Providers, Services, UI)

### Key Technical Decisions

1. **Provider for State Management**: Chosen for its simplicity and performance with the built-in consumer widgets
2. **SQLite with Repository Pattern**: Ensures data persistence across app restarts while maintaining clean data access
3. **Draft Service**: Uses SharedPreferences to save form state automatically
4. **Debounced Search**: Custom widget implementing 300ms delay to optimize performance
5. **Material 3 Design**: Modern UI with proper typography and spacing

## Setup Instructions

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone this repository:
```bash
git clone <repository-url>
cd task_management_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── task.dart            # Task data model
├── providers/
│   └── task_provider.dart   # State management
├── services/
│   ├── database_service.dart # SQLite operations
│   └── draft_service.dart   # Draft persistence
├── screens/
│   ├── home_screen.dart     # Main task list
│   └── task_form_screen.dart # Task creation/editing
└── widgets/
    ├── task_card.dart       # Task list item
    └── debounced_search_field.dart # Search with debounce
```

## Usage

1. **Create Tasks**: Tap the + button to create a new task
2. **Edit Tasks**: Tap the menu on any task card and select "Edit"
3. **Delete Tasks**: Tap the menu on any task card and select "Delete"
4. **Search**: Use the search bar to filter tasks by title (with highlighting)
5. **Filter**: Use the status dropdown to filter by task status
6. **Block Tasks**: Select a "Blocked By" task when creating/editing to create dependencies

## AI Usage Report

### Helpful Prompts Used

1. **Database Setup**: "Create a SQLite database service for Flutter with CRUD operations for a task model"
2. **State Management**: "Implement Provider pattern for task management with search and filter functionality"
3. **Debounced Search**: "Create a debounced text field widget with 300ms delay for Flutter"
4. **Draft Persistence**: "Implement auto-save functionality for Flutter forms using SharedPreferences"

### Challenges and Solutions

**Challenge**: Initially tried to use a complex state management solution which caused performance issues with the search functionality.
**Solution**: Switched to Provider pattern which simplified the code and improved performance significantly.

**Challenge**: Implementing the 2-second delay without freezing the UI.
**Solution**: Used Future.delayed with proper loading states and disabled buttons during operations.

## Testing

The app has been tested on:
- Android emulator
- iOS simulator (if available)
- Web browser (Chrome)

Run tests with:
```bash
flutter test
```

## Demo Video

A 60-90 second demo video demonstrating:
- Core CRUD functionality
- Draft feature (navigate away and back)
- Search with highlighting
- Task blocking dependencies
- 2-second loading states

[Link to demo video - to be provided]

## Future Enhancements

- Drag and drop reordering
- Task notifications
- Dark mode support
- Export/import functionality
- Task categories/tags

---

**Time Spent**: ~5 hours
**Track**: B - Mobile Specialist  
**Stretch Goal**: Debounced Autocomplete Search with Text Highlighting
