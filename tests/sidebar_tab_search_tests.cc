// File purpose: Verifies current-Space sidebar quick-search matching across titles, URLs, and groups.

#include "platform/macos/sidebar_tab_search.h"
#include <cassert>

int main() {
  slate::Tab word{1, "https://onedrive.live.com/edit.aspx?doc=report", "Word for the Web - Microsoft 365"};
  slate::Tab docs{2, "https://docs.google.com/document/d/123", "Assignment 4"};
  slate::Tab blank{3, "about:blank", ""};
  slate::Tab youtube{4, "https://www.youtube.com/watch?v=abc", "(902) Rain Sound On Window"};

  // Empty / whitespace queries match everything.
  assert(slate::TabMatchesSidebarQuery(word, "", ""));
  assert(slate::TabMatchesSidebarQuery(word, "", "   \t  "));

  // Case-insensitive title matching and multi-term matching.
  assert(slate::TabMatchesSidebarQuery(word, "", "word"));
  assert(slate::TabMatchesSidebarQuery(word, "", "WORD 365"));
  assert(slate::TabMatchesSidebarQuery(word, "", "word onedrive"));
  assert(!slate::TabMatchesSidebarQuery(word, "", "word gmail"));

  // URL/host matching even when title does not contain the domain.
  assert(slate::TabMatchesSidebarQuery(docs, "", "docs.google.com"));
  assert(slate::TabMatchesSidebarQuery(docs, "", "assignment"));
  assert(!slate::TabMatchesSidebarQuery(docs, "", "onedrive"));

  // Group name matching surfaces tabs inside that group.
  assert(slate::TabMatchesSidebarQuery(youtube, "Group test", "group"));
  assert(slate::TabMatchesSidebarQuery(youtube, "Group test", "group rain"));
  assert(!slate::TabMatchesSidebarQuery(youtube, "Group test", "group word"));

  // Blank tabs match "new tab" but not "blank" URL noise.
  assert(slate::TabMatchesSidebarQuery(blank, "", "new"));
  assert(slate::TabMatchesSidebarQuery(blank, "", "new tab"));
  assert(!slate::TabMatchesSidebarQuery(blank, "", "about:blank"));

  return 0;
}
