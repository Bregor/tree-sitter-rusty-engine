; Command structure
(open_tag) @punctuation.bracket
(close_tag) @punctuation.bracket
(command_body) @embedded

; Text content
(text) @none

; Distinguish different command types by their opening tags
; Basic interpolation
((open_tag) @punctuation.special
 (#eq? @punctuation.special "<%"))

; Execution commands
((open_tag) @keyword.control
 (#match? @keyword.control "<%\\*"))

; Dynamic commands
((open_tag) @keyword.function
 (#match? @keyword.function "<%\\+"))

; Commands with leading trim
((open_tag) @operator
 (#match? @operator "<%[-_]"))

; Commands with both execution and trim
((open_tag) @keyword.control.operator
 (#match? @keyword.control.operator "<%\\*[-_]"))

; Commands with both dynamic and trim
((open_tag) @keyword.function.operator
 (#match? @keyword.function.operator "<%\\+[-_]"))

; Closing tags with trailing trim
((close_tag) @operator
 (#match? @operator "[-_]%>"))

; Error highlighting for incomplete commands
(ERROR) @error
