#include "tab_group_suggestions.h"
#import <Foundation/Foundation.h>
#include <map>
namespace slate {
namespace {
std::string host_for(const Tab& tab) {
 if(tab.incognito) return {};
 NSString* value=[NSString stringWithUTF8String:tab.url.c_str()];
 NSURLComponents* url=[NSURLComponents componentsWithString:value ?: @""];
 NSString* scheme=url.scheme.lowercaseString;
 if(![scheme isEqualToString:@"https"] && ![scheme isEqualToString:@"http"]) return {};
 return url.host.lowercaseString.UTF8String ?: "";
}
std::string display_name(const std::string& host) {
 static const std::map<std::string,std::string> names={
  {"github.com","GitHub"},{"www.github.com","GitHub"},
  {"youtube.com","YouTube"},{"www.youtube.com","YouTube"},
  {"docs.google.com","Google Docs"},{"drive.google.com","Google Drive"},
  {"mail.google.com","Gmail"},{"calendar.google.com","Google Calendar"},
  {"google.com","Google"},{"www.google.com","Google"},
  {"chatgpt.com","ChatGPT"},{"stackoverflow.com","Stack Overflow"},
  {"linkedin.com","LinkedIn"},{"www.linkedin.com","LinkedIn"}};
 if(auto it=names.find(host); it!=names.end()) return it->second;
 std::string result=host.starts_with("www.") ? host.substr(4) : host;
 if(result.size()>100) {
  size_t end=97;
  while(end && (static_cast<unsigned char>(result[end]) & 0xc0)==0x80) --end;
  result=result.substr(0,end)+"...";
 }
 return result.empty() ? "Tabs" : result;
}
}
std::string suggested_group_title(const std::vector<Tab>& tabs) {
 std::set<std::string> hosts;
 bool has_private=false;
 for(const auto& tab:tabs) {
  has_private |= tab.incognito;
  auto host=host_for(tab);
  if(!host.empty()) hosts.insert(host);
 }
 if(hosts.size()==1) return display_name(*hosts.begin());
 if(hosts.empty()) return has_private ? "Private Tabs" : "New Group";
 return "Mixed Sites";
}
std::vector<SuggestedTabGroup> suggest_website_groups(const TabModel& model, const std::set<TabId>& excluded) {
 std::map<std::string,size_t> indices;
 std::vector<SuggestedTabGroup> result;
 for(const auto& tab:model.tabs()) {
  if(tab.incognito || tab.pinned || !tab.group_id.empty() || model.closing(tab.id) || excluded.contains(tab.id)) continue;
  auto host=host_for(tab);
  if(host.empty()) continue;
  auto [it,inserted]=indices.emplace(host,result.size());
  if(inserted) result.push_back({display_name(host),{}});
  result[it->second].tabs.push_back(tab.id);
 }
 std::erase_if(result,[](const auto& group){ return group.tabs.size()<2; });
 return result;
}
}
