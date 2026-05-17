RickandMortyBook is a UIKit iOS app that lists Rick and Morty characters and shows character details on a second screen.

The project was originally built with static local character objects. This update replaces the static data with live API data from [The Rick and Morty API](https://rickandmortyapi.com/).

## Features

- UIKit and Storyboard based iOS app
- Table view character list
- Detail screen for the selected character
- Live API data with `URLSession`
- `Codable` model parsing
- Remote character image loading

## Updated Classes

- `rickandmorty` was replaced with `CharactherModel`
- `secondVC` was replaced with `CharactherDetailViewController`
- Static character objects were replaced with Rick and Morty API data

## API

The app loads characters from:

```text
https://rickandmortyapi.com/api/character
```

The response is decoded into `CharacterResponse` and `CharactherModel`.

## Project Structure

```text
RickandMortyBook/
  RickandMortyBook.xcodeproj
  RickandMortyBook/
    AppDelegate.swift
    SceneDelegate.swift
    ViewController.swift
    CharactherModel.swift
    CharactherDetailViewController.swift
    Base.lproj/
      Main.storyboard
```

## Requirements

- macOS
- Xcode 12.1 or newer
- Swift 5
- iOS 14.1 or newer

## How to Run

1. Open `RickandMortyBook.xcodeproj` in Xcode.
2. Select the `RickandMortyBook` scheme.
3. Choose an iPhone simulator or physical device.
4. Build and run.

## Notes

Because the app uses HTTPS API data, no custom App Transport Security exception is required.

If you rename files manually in Xcode:

- Rename `Rickandmortyclass.swift` to `CharactherModel.swift`
- Rename `secondVC.swift` to `CharactherDetailViewController.swift`
- Update the detail scene custom class in `Main.storyboard`
- Update the segue identifier from `secondVC` to `CharactherDetailViewController`

## License

No license file is currently included.
