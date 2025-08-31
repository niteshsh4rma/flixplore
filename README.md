# Movies App

This is a comprehensive mobile application built with Flutter that allows users to discover, search for, and bookmark movies. The app fetches data from the TMDB (The Movie Database) API and is designed with an offline-first approach, ensuring a seamless user experience even without an internet connection.

### Features

* **Home Screen:** View a curated list of **trending** and **now playing** movies.

* **Offline Support:** All movie data is cached in a local SQLite database, allowing the app to function and display content offline.

* **Movie Details:** Tap on any movie to see detailed information, including its poster, synopsis, and release date.

* **Bookmark Functionality:** Save your favorite movies to a dedicated **Saved** list for quick access.

* **Search:** Find any movie using the search tab. The results update in real-time as you type, thanks to a debounced search feature.

* **Sharing:** Share movie details with others using a "deep link" that can be opened directly in the app.

### Architecture and Technology

The application is built with a clean and scalable **MVVM (Model-View-ViewModel)** architecture, which separates the UI logic from the business logic.

* **Flutter:** The UI framework for building beautiful, natively compiled applications for mobile.

* **Retrofit:** A type-safe HTTP client for making REST API calls to TMDB.

* **SQFlite:** A SQLite plugin for Flutter to handle the local database, enabling the offline-first functionality.

* **Provider:** A state management solution to handle the application's state and pass data efficiently between widgets.

* **GetIt:** A simple service locator for easy dependency injection.

* **RxDart:** Used to implement the debounced search feature for a better user experience.

* **Cached Network Image:** A library for loading and caching images from the internet.

### Getting Started

Follow these steps to set up and run the project on your local machine.

#### 1. Prerequisites

* Install [Flutter](https://flutter.dev/docs/get-started/install).

* Obtain an API key from [The Movie Database (TMDB)](https://www.themoviedb.org/documentation/api).

#### 2. Setup

1.  Clone the repository:

    ```
    git clone [your-repo-link]
    cd movies_app
    ```

2.  Open the `lib/constants.dart` file and replace the placeholder with your TMDB API key:

    ```
    static const String tmdbApiKey = 'YOUR_TMDB_API_KEY_HERE';
    ```

3.  Install the required packages:

    ```
    flutter pub get
    ```

4.  Generate the necessary files for Retrofit and JSON serialization:

    ```
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

5.  Run the application on a connected device or emulator:

    ```
    flutter run
    ```

### Project Structure