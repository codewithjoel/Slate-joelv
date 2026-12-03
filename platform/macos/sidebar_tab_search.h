// File purpose: Declares pure current-Space tab matching helpers for the sidebar quick search.

#pragma once

#include "core/resource_controller.h"
#include <string_view>

namespace slate {

// Returns true when every whitespace-separated term in `query` matches
// `tab.title`, `tab.url`, or `group_name` (case-insensitive ASCII).
// Empty/whitespace-only queries match every tab.
bool TabMatchesSidebarQuery(const Tab& tab, std::string_view group_name, std::string_view query);

}  // namespace slate
