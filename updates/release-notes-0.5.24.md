# Slate 0.5.24

## Sidebar Quick Tab Search
- **Pinned Sidebar Search Bar**: Added a `Search tabs…` bar at the top of the vertical sidebar (below the window traffic lights and above pinned tabs/groups) so you can quickly find already-open tabs in the current Space without scrolling or opening duplicates.
- **Live Title, URL & Group Filtering**: Filters open tabs in real time across page titles, URLs/hosts, and tab group names—including pinned tabs and tabs inside collapsed groups—with multi-word case-insensitive matching (for example, `word 365` or `docs.google.com`).
- **Keyboard & Click Navigation**: Use `Cmd+Shift+A` (**Navigate → Search Open Tabs…**) to focus the search bar, `Up`/`Down` to step through matches, `Enter` or click to switch to the selected tab and automatically clear the filter, and `Esc` (or `×`) to clear and return to the page.

## Integration Summary
- Implemented pure current-Space tab matching in `platform/macos/sidebar_tab_search.{h,cc}` (`slate::TabMatchesSidebarQuery`) and unit-tested it via `tests/sidebar_tab_search_tests.cc` (`sidebar_tab_search` CTest target).
- Integrated the search bar layout, light/dark chrome styling, Space-switch reset, drag-reorder guard during filtering, and `NSTextFieldDelegate` keyboard handling into `platform/macos/main.mm` (`buildSidebarRows`, `updateSidebarSearchChrome`, `focusSidebarSearch:`).
- Added full feature and integration documentation in `docs/SIDEBAR_TAB_SEARCH.md`.
