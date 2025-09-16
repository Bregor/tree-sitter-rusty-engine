; Inject JavaScript into command bodies
((command_body) @injection.content
 (#set! injection.language "javascript"))

; Alternative approach: inject based on command type
; For execution commands (those with * flag), treat as statements
; For interpolation commands (basic <%...%>), treat as expressions

; Note: This treats all command bodies as JavaScript
; In a more sophisticated setup, you might want to distinguish
; between execution commands and interpolation commands
