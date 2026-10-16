> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).

# News App

A HarmonyOS ArkTS news reader app targeting **Huawei Watch 5**. Browse articles across 8 categories, bookmark favourites, and read full content in a scroll-friendly wearable layout. All data is served from a rich mock service — no real backend required.

# Preview

<div>
<img src="screenshots/ss1.png" width="24%">
<img src="screenshots/ss2.png" width="24%">
<img src="screenshots/ss3.png" width="24%">
<img src="screenshots/ss4.png" width="24%">
</div>

# Use Cases

- Browse 8 news categories: Business, Entertainment, General, Health, Politics, Science, Sports, Technology
- Bookmark articles from the article detail page — bookmarks persist via AppStorage
- Read full article content with author, date, source, and image
- Loading and empty-state indicators on the news list
- Back navigation always accessible — fixed footer button on article detail page
- Dark mode colour resources registered for AMOLED wearable screens
- Glance at latest headlines by category on your wrist
- Save interesting articles to Bookmarks for later reading
- Navigate back-and-forth with stack-based animated transitions

# Tech Stack

- **Language:** ArkTS (TypeScript-based)
- **UI Framework:** ArkUI (`@kit.ArkUI`)
- **IDE:** DevEco Studio 5.1.0
- **SDK:** HarmonyOS SDK 5.1.0 (API 18)
- **Navigation:** `NavPathStack` + `Navigation` component
- **Persistence:** `AppStorage` (bookmarks)
- **Libraries:** Built-in HarmonyOS kits only

# Directory Structure

```
entry/src/main/ets/
├── common/constants/
│   └── StyleConstants.ets        — all colours, fonts, spacing
├── component/
│   └── ListItem.ets              — reusable category list item
├── model/
│   ├── Article.ets               — Article data interface
│   ├── CategoryResource.ets      — category + icon resource pair
│   ├── NewsResponse.ets          — API response wrapper
│   └── NewsSource.ets            — article source
├── pages/
│   ├── Index.ets                 — home screen, NavPathStack root
│   ├── NewsPage.ets              — article list for a category
│   ├── ArticlePage.ets           — full article detail + bookmark toggle
│   └── BookmarksPage.ets         — saved articles list
└── service/
    ├── NewsService.ets           — abstract service + getArticlesByCategory()
    ├── MockNewsService.ets       — mock implementation (8 categories)
    ├── BookmarkService.ets       — AppStorage-backed bookmark manager
    └── mock/
        ├── MockNewsFactory.ets   — makeNewsResponse() helper
        ├── BusinessMock.ets
        ├── EntertainmentMock.ets
        ├── GeneralMock.ets
        ├── HealthMock.ets
        ├── PoliticsMock.ets
        ├── ScienceMock.ets
        ├── SportsMock.ets
        └── TechnologyMock.ets
```

Navigation uses `NavPathStack` rooted in `Index.ets`. T
he `PageMap` builder routes path names to page builders. 
Adding a new category only requires a new mock file and a service method — the page layer uses 
`getArticlesByCategory()` and requires no changes.

# Constraints and Restrictions

- All article data is AI-generated mock content. No real HTTP service is wired.
- Article images use bundled PNG assets referenced via the HarmonyOS resource system.
- No tests or linter are currently configured.
- Bookmarks are stored in `AppStorage` (in-process persistent store); they do not survive app uninstall.

## Supported Device

- Huawei Watch 5

# License

**News App** is distributed under the terms of the MIT License. See the [LICENSE](./LICENSE) for more information.
