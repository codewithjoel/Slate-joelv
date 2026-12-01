#pragma once
#include "core/tab_model.h"
#include <set>
namespace slate {
std::string suggested_group_title(const std::vector<Tab>& tabs);
struct SuggestedTabGroup { std::string title; std::vector<TabId> tabs; };
std::vector<SuggestedTabGroup> suggest_website_groups(const TabModel& model, const std::set<TabId>& excluded = {});
}
