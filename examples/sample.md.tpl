# Daily Note Template

## Metadata
- **Date**: <% tp.date.now("YYYY-MM-DD") %>
- **Day of Week**: <% tp.date.now("dddd") %>
- **Created**: <% tp.date.now("HH:mm") %>

<%*- if (tp.file.folder === "Daily Notes") { -%>
## Weather & Mood
- Weather:
- Mood: <%+ tp.system.prompt("How are you feeling today?") %>
<%* } -%>

## Goals for Today
<%*-
const goals = ["Review yesterday's notes", "Plan key tasks", "Reflect on progress"];
for (let i = 0; i < goals.length; i++) {
-%>
- [ ] <% goals[i] %>
<%* } -%>

<%*- if (tp.date.now("dddd") === "Monday") { -%>
## Weekly Planning
- [ ] Review last week's accomplishments
- [ ] Set priorities for this week
- [ ] Schedule important meetings
<%* } -%>

## Tasks
- [ ] <%+ tp.system.prompt("What's your main focus today?") %>

## Notes
<% tp.file.cursor() %>

## Reflection
<%*- if (tp.date.now("HH") >= "18") { -%>
### End of Day Review
- What went well today?
- What could be improved?
- Key learnings:
<%* } else { -%>
*Complete this section at the end of the day*
<%* } -%>

---
**Links**: [[<% tp.date.now("YYYY-MM-DD", -1) %>]] | [[<% tp.date.now("YYYY-MM-DD", 1) %>]]

<%*-
// Auto-tag based on folder
if (tp.file.folder) {
    const folderTag = tp.file.folder.toLowerCase().replace(/\s+/g, '-');
    await tp.file.rename(tp.file.title + ' #' + folderTag);
}
-%>
