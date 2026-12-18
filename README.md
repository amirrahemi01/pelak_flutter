# پلاک‌یاب · Pelak-Yab

An offline directory of Iranian vehicle plate codes. Type the two-digit code
from a plate and instantly see its province and city. No account, no
backend, no internet.

کد پلاک رو بزن، شهر و استان رو ببین. همه‌چیز روی گوشی خودته و به اینترنت نیاز نداره.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/lookup-light.jpg" width="190" alt="Quick lookup, light"><br><sub>Quick lookup</sub></td>
    <td align="center"><img src="docs/screenshots/detail-light.jpg" width="190" alt="Code detail, light"><br><sub>Code detail</sub></td>
    <td align="center"><img src="docs/screenshots/provinces-light.jpg" width="190" alt="Provinces, light"><br><sub>Provinces</sub></td>
    <td align="center"><img src="docs/screenshots/search-light.jpg" width="190" alt="Search, light"><br><sub>Search</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/lookup-dark.jpg" width="190" alt="Quick lookup, dark"></td>
    <td align="center"><img src="docs/screenshots/detail-dark.jpg" width="190" alt="Code detail, dark"></td>
    <td align="center"><img src="docs/screenshots/provinces-dark.jpg" width="190" alt="Provinces, dark"></td>
    <td align="center"><img src="docs/screenshots/search-dark.jpg" width="190" alt="Search, dark"></td>
  </tr>
</table>

## Features

- **Quick lookup:** an Iranian plate and a number pad. Tap the code (and the
  letter for exact city) and the result appears at once.
- **Search** by plate code, city or province, with Persian/Arabic/Latin digits.
- **Browse** all provinces, sorted in Persian alphabetical order.
- Persian UI with full RTL support, light and dark theme (remembered).
- Runs on Android, iOS and the web (responsive).
- 100% offline: the data ships inside the app.

## Download

Get the latest APK from the [Releases](../../releases) page and install it on
your Android phone (Android 7.0 or newer).

**Play Protect warning:** because the app isn't on Google Play, Android may
show a "Play Protect" warning. The app is fully offline and requests no
permissions. Tap **More details → Install anyway** (if it says blocked, tap
**Scan app** first, then **Install anyway**). Each release lists the APK's
SHA-256 so you can verify your download.

## Build from source

Requires [Flutter](https://docs.flutter.dev/get-started/install) (stable).

```bash
flutter pub get
flutter test
flutter run -d chrome        # or any connected device / emulator
flutter build apk --release  # Android
flutter build web            # Web
```

### Signed release builds (optional)

Without a keystore the release build falls back to the debug key. To sign
with your own key, create `android/key.properties` (it is git-ignored):

```properties
storePassword=...
keyPassword=...
keyAlias=upload
storeFile=upload-keystore.jks
```

and place the keystore at `android/app/upload-keystore.jks`.

## Plate data

All data lives in [`assets/data/plates.json`](assets/data/plates.json):

```json
{
  "46": {
    "province": "گیلان",
    "cities": { "ب": "رشت", "ج": "رشت" }
  }
}
```

- Key: the two-digit plate code.
- `cities`: plate letter → city.
- Optional `note`: shown on the detail screen (for example when a code is
  shared between provinces).

Some letters map to different cities depending on the plate's serial number
range; the data keeps one primary city per letter. A few codes (16, 35, 51, 55,
58, 60, 66, 69, 77, 88, 99) are not included yet because their letter tables
are not verified. Missing codes and
corrections are very welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Please
cite a source with every data change.

## Project layout

```
lib/
  core/    theme, Persian helpers, theme storage
  data/    models and the asset-backed repository
  search/  search logic
  ui/      screens and widgets
assets/data/plates.json
test/
```

## Credits and licenses

- Code: [MIT](LICENSE) © Amir Rahemi — [amirrahemi.com](https://amirrahemi.com)
- Font: [Vazirmatn](https://github.com/rastikerdar/vazirmatn), SIL Open Font
  License 1.1 (`assets/fonts/OFL.txt`).
- Plate data was compiled from public sources, including the English
  Wikipedia article "Vehicle registration plates of Iran" (CC BY-SA 4.0).
  This is not an official source; verify against official sources when it
  matters.
