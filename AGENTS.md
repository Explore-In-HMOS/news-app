# News App

Smart wearable (HarmonyOS watch) news reader with bundled mock data. The home screen is an arc list of eight categories (Business, Entertainment, General, Health, Politics, Science, Sports, Technology) plus Bookmarks; a category opens an article list, an article opens a scrollable detail page with image, author, date, source and a Bookmark/Unbookmark button, and Bookmarks lists the saved articles. No network calls: every article comes from the mock files in `service/mock/`. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single `@Entry` page with `Navigation` + `NavPathStack` and a `navDestination` builder |
| SDK | `compatibleSdkVersion` 6.0.1(21), no `targetSdkVersion` (`build-profile.json5`); hvigor `modelVersion` 5.1.0 |
| Kits | ArkUI (`ArcButton`, `@ohos.arkui.ArcList`, `@ohos.arkui.ArcScrollBar`), Ability Kit, Performance Analysis Kit (`hilog`), Core File Kit (template backup ability only) |
| Permissions | None |
| Third-party packages | None |
| Tested on | Huawei Watch 5 (README) |

## Layout

Sources are under `entry/src/main/ets/`.

| Path | Role |
|---|---|
| `pages/Index.ets` | Home arc list of categories and Bookmarks; owns the `NavPathStack` and the `PageMap` builder (`NewsPage`, `ArticlePage`, `BookmarksPage`) |
| `pages/NewsPage.ets` | Article list for one category, loading and empty states, `ArcButton` back |
| `pages/ArticlePage.ets` | Article detail and bookmark toggle; receives the article as a JSON string |
| `pages/BookmarksPage.ets` | Saved articles list |
| `service/NewsService.ets` | Abstract service; `getArticlesByCategory()` switches on the category name |
| `service/MockNewsService.ets`, `service/mock/*Mock.ets` | Mock implementation, one file per category; `MockNewsFactory.ets` wraps articles in a `NewsResponse` |
| `service/BookmarkService.ets` | Bookmarks as a JSON string under the `bookmarks` key in `AppStorage`, matched by title |
| `model/` | `Article`, `NewsResponse`, `NewsSource`, `CategoryResource` |
| `common/constants/StyleConstants.ets` | Colors, font sizes, spacing |
| `entry/src/main/resources/base/media/` | Category icons and article images (`<category>1.png` to `<category>6.png`; Politics reuses the General images) |

## How data flows

- Pages pass data through `pushPathByName(name, param)`: the category name for `NewsPage`, `JSON.stringify(article)` for `ArticlePage`. `urlToImage` is a `Resource` from `$r('app.media.*')` and survives the JSON round trip.
- To add a category: add a mock file, an abstract getter in `NewsService`, a `case` in `getArticlesByCategory()`, the implementation in `MockNewsService`, and an entry with an icon in `Index.ets`.
- `AppStorage` is in memory only: bookmarks are lost when the app process ends. Use `PersistentStorage` or Preferences if they must survive a restart.

## Build and run

1. Open the repository root in DevEco Studio 6.0.1 or later (the SDK is API 21); the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default`.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first.
- Mock article text is marked "AI-generated"; keep it clearly fictional.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
