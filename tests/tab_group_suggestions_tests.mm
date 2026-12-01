#include "platform/macos/tab_group_suggestions.h"
#import <Foundation/Foundation.h>
#include <cassert>
#include <iostream>
int main() { @autoreleasepool {
 using namespace slate;
 TabModel model;
 auto a=model.add("https://github.com/one");
 auto b=model.add("https://GITHUB.com/two?token=do-not-name");
 auto c=model.add("https://docs.google.com/document/one");
 auto d=model.add("https://docs.google.com/document/two");
 auto privateTab=model.add("https://github.com/private",true);
 auto pinned=model.add("https://github.com/pinned"); model.pin(pinned,true);
 auto named=model.add("https://github.com/named");
 auto manual=model.add_group("My work"); model.set_tab_group(named,manual);
 model.add("https://github.com.evil.example/one");
 model.add("about:blank"); model.add("file:///tmp/example");
 auto plan=suggest_website_groups(model);
 assert(plan.size()==2 && plan[0].title=="GitHub" && plan[1].title=="Google Docs");
 assert((plan[0].tabs==std::vector<TabId>{a,b}));
 assert((plan[1].tabs==std::vector<TabId>{c,d}));
 assert(suggested_group_title({*model.find(privateTab)})=="Private Tabs");
 assert(suggested_group_title({*model.find(a),*model.find(c)})=="Mixed Sites");
 assert(suggested_group_title({Tab{99,"about:blank",""}})=="New Group");
 assert(suggested_group_title({Tab{99,"https://www.example.org/path?q=secret",""}})=="example.org");
 assert(suggest_website_groups(model,{a}).size()==1);
 model.begin_close(a,CloseReason::Remove);
 assert(suggest_website_groups(model).size()==1);
 model.cancel_close(a);
 auto selected=model.selected();
 for(const auto& group:plan) {
  auto id=model.add_group(group.title);
  for(auto tab:group.tabs) assert(model.set_tab_group(tab,id));
 }
 assert(model.selected()==selected && model.tabs().size()==10);
 assert(model.find(named)->group_id==manual && model.find_group(manual)->title=="My work");
 assert(model.find(privateTab)->group_id.empty() && model.find(pinned)->group_id.empty());
 assert(suggest_website_groups(model).empty());
 TabModel restored(model.tabs(),model.groups());
 assert(restored.find(a)->group_id==restored.find(b)->group_id);
 assert(restored.find_group(restored.find(a)->group_id)->title=="GitHub");
 std::cout << "Tab group suggestions passed\n";
}}
