# Sidebar Quick Tab Search

## Overview
Sidebar Quick Tab Search adds an always-accessible search bar at the top of Slate's vertical sidebar (directly below the window traffic lights and above pinned tabs and tab groups). It lets users filter open tabs in the **current Space** in real time so they can jump back to an existing tab instead of scrolling or opening duplicates.

## User-Facing Functionality
- **Top-of-sidebar placement:** Sits in a compact pill bar (`Search tabs…`) pinned above the scrollable tab list (`sidebarDrag` → `sidebarSearchWrap` → `pinnedGrid` → `sidebarScrollView`), remaining visible regardless of scroll position.
- **Current-Space live filtering:** Typing filters open tabs in the active Space across:
  - Page title (or `"New Tab"` for blank tabs)
  - URL / host
  - Tab group name
- **Multi-term matching:** Whitespace-separated terms are matched case-insensitively (e.g., `"word 365"` matches `"Word for the Web - Microsoft 365"`).
- **Collapsed groups & pinned tabs:** While a search query is active, matching pinned tabs and matching tabs inside collapsed groups are included in the filtered list (with their group header shown) so no matching tab is hidden.
- **Empty state & clear button:** Displays `"No matching tabs"` when nothing matches and reveals a `×` clear button whenever the search field has text.
- **Keyboard & mouse workflow:**
  - `Cmd+Shift+A` (**Navigate → Search Open Tabs…**): Focuses the sidebar search bar (expanding/revealing the vertical sidebar if collapsed or hidden).
  - `Up` / `Down`: Steps through matching tab rows without leaving the search field.
  - `Enter`: Switches to the highlighted (or first) matching tab, clears the search query, and returns focus to the page.
  - `Esc`: Clears the search query and returns focus to the page.
  - **Clicking a match:** Activates the tab and automatically clears the search filter so the full sidebar list returns.
- **Space isolation & icon-rail adaptation:** Switching Spaces resets any active search query, and collapsing the sidebar to the narrow icon rail hides the search bar cleanly (`height = 0`).

## Integration Architecture
- **Pure matching helper:** [platform/macos/sidebar_tab_search.h](file:///Users/joel/Downloads/Slate-joelv-main/platform/macos/sidebar_tab_search.h) and [platform/macos/sidebar_tab_search.cc](file:///Users/joel/Downloads/Slate-joelv-main/platform/macos/sidebar_tab_search.cc) implement `slate::TabMatchesSidebarQuery(tab, group_name, query)` using `slate::Tab` from `core/resource_controller.h` with zero AppKit dependencies.
- **Sidebar UI & filtering:** [platform/macos/main.mm](file:///Users/joel/Downloads/Slate-joelv-main/platform/macos/main.mm) wires `sidebarSearchWrap`, `sidebarSearchBox`, `sidebarSearchField`, `sidebarSearchClear`, and `sidebarSearchEmpty` into `SlateDelegate`:
  - `buildSidebarRows` applies `TabMatchesSidebarQuery` to the active `model` (`TabModel` for the current Space) when `sidebarSearchQuery` is non-empty.
  - `updateSidebarSearchChrome` syncs visibility, height (`34.0` vs `0.0`), and light/dark accent colors in `refreshChrome`.
  - `tableView:pasteboardWriterForRow:` disables drag-reordering while a filter is active so filtered indices cannot corrupt tab order.
  - `controlTextDidChange:` and `control:textView:doCommandBySelector:` drive live filtering and keyboard navigation.
- **Unit tests:** [tests/sidebar_tab_search_tests.cc](file:///Users/joel/Downloads/Slate-joelv-main/tests/sidebar_tab_search_tests.cc) is registered in [CMakeLists.txt](file:///Users/joel/Downloads/Slate-joelv-main/CMakeLists.txt) as `sidebar_tab_search`.
