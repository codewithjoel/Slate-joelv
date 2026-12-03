// File purpose: Implements pure current-Space tab matching for the sidebar quick search.

#include "platform/macos/sidebar_tab_search.h"

#include <algorithm>
#include <cctype>
#include <string>

namespace slate {
namespace {

std::string ToLowerAscii(std::string_view input) {
  std::string out;
  out.reserve(input.size());
  for (unsigned char ch : input) {
    out.push_back(static_cast<char>(std::tolower(ch)));
  }
  return out;
}

bool ContainsAscii(std::string_view haystack_lower, std::string_view needle_lower) {
  return !needle_lower.empty() && haystack_lower.find(needle_lower) != std::string_view::npos;
}

}  // namespace

bool TabMatchesSidebarQuery(const Tab& tab, std::string_view group_name, std::string_view query) {
  const std::string query_lower = ToLowerAscii(query);
  const std::string title_lower = ToLowerAscii(tab.title.empty() ? "New Tab" : tab.title);
  const std::string url_lower = ToLowerAscii(tab.url == "about:blank" ? "" : tab.url);
  const std::string group_lower = ToLowerAscii(group_name);

  size_t pos = 0;
  bool has_term = false;
  while (pos < query_lower.size()) {
    while (pos < query_lower.size() && std::isspace(static_cast<unsigned char>(query_lower[pos]))) {
      ++pos;
    }
    if (pos >= query_lower.size()) break;
    size_t end = pos;
    while (end < query_lower.size() && !std::isspace(static_cast<unsigned char>(query_lower[end]))) {
      ++end;
    }
    has_term = true;
    const std::string_view term(query_lower.data() + pos, end - pos);
    if (!ContainsAscii(title_lower, term) &&
        !ContainsAscii(url_lower, term) &&
        !ContainsAscii(group_lower, term)) {
      return false;
    }
    pos = end;
  }
  return !has_term || true;
}

}  // namespace slate
