# Tab groups in Joel's build

- Right-click any tab → Move to Group → New Group. Slate suggests a name from that tab's website. Keep it or type your own.
- Right-click a tab → Move to Group → an existing group. The clicked tab moves, even if another tab is selected. Moving a pinned tab into a group unpins it so it is visible in the group.
- File → Group Tabs by Website organizes two or more ungrouped tabs with the same exact HTTP(S) host. It uses only the current space, skips pinned, private, closing, and detached tabs, and leaves existing groups alone.
- Right-click a group → Name from Tabs regenerates its name. A group spanning different websites is named Mixed Sites. Custom names otherwise stay unchanged.
- Click the group heading to collapse or expand it. Delete Group keeps its tabs.

Names are generated locally, without an AI service, API key, or network request. Subdomains remain separate. Groups use the existing session persistence format.

Validation: release app build, signature verification, and seven focused CTest checks (group suggestions, tab lifecycle, bookmark/group model, session persistence, split workspace, tab geometry, sidebar geometry).

This is a local custom build until its first signed release is published to `codewithjoel/Slate-joelv`. After the configured build is installed, Slate checks that fork's Sparkle feed for updates.
