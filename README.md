# Tree-sitter Grammar for Rusty Engine Templates

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for parsing [rusty_engine](https://github.com/SilentVoid13/rusty_engine) templating language, used by [Obsidian Templater](https://github.com/SilentVoid13/Templater).

## Overview

This grammar parses rusty_engine template files that mix plain text with embedded JavaScript commands. The templating syntax uses `<%` and `%>` delimiters with various flags for different behaviors.

## Template Syntax

### Basic Structure

Templates consist of:
- **Plain text**: Any content outside of command tags
- **Commands**: JavaScript code wrapped in `<%` ... `%>` tags

### Command Types

#### Interpolation Commands
```
<% expression %>
```
Evaluates a JavaScript expression and outputs the result.

#### Execution Commands
```
<%* statement %>
```
Executes JavaScript statements (loops, conditionals, etc.) without output.

#### Dynamic Commands
```
<%+ utility %>
```
Special utility commands for dynamic content generation.

### Whitespace Control

#### Leading Trim
- `<%-` : Trim whitespace before the command
- `<%_` : Alternative trim syntax

#### Trailing Trim
- `-%>` : Trim whitespace after the command
- `_%>` : Alternative trim syntax

### Flag Combinations

Flags can be combined in any order:
```
<%*- execution with leading trim -%>
<%+_ dynamic with leading trim _%>
<%*+- execution + dynamic + both trims -%>
<%+*_ dynamic + execution + both trims _%>
```

## Grammar Structure

The grammar produces the following node types:

### Root Node
- `source_file`: The entire document

### Content Nodes
- `text`: Plain text content between commands
- `command`: A complete command with open tag, optional body, and close tag

### Command Parts
- `open_tag`: Opening delimiter with flags (e.g., `<%*-`)
- `command_body`: JavaScript content between tags
- `close_tag`: Closing delimiter with optional trim (e.g., `-%>`)

## Usage

### Installation

1. Clone this repository
2. Install dependencies: `npm install`
3. Generate the parser: `tree-sitter generate`
4. Test the grammar: `tree-sitter test`

### Integration

#### With Neovim

Add to your Tree-sitter configuration:

```lua
local parser_config = require "nvim-treesitter.parsers".get_parser_configs()
parser_config.rusty_engine_tpl = {
  install_info = {
    url = "path/to/this/repo",
    files = {"src/parser.c"},
    branch = "main",
  },
  filetype = "rusty_engine_tpl",
}
```

#### JavaScript Injection

The grammar includes injection queries to parse command bodies as JavaScript:

```scheme
((command_body) @injection.content
 (#set! injection.language "javascript"))
```

This enables syntax highlighting and language features within template commands.

### File Extensions

Commonly used with:
- `.md.tpl` - Markdown templates
- `.tpl` - Generic templates
- Any file using rusty_engine syntax

## Examples

### Basic Interpolation
```
Hello <% tp.user.name %>!
Today is <% tp.date.now() %>.
```

### Conditional Execution
```
<%*- if (tp.file.folder === "Daily") { -%>
This is a daily note for <% tp.date.now("YYYY-MM-DD") %>.
<%* } -%>
```

### Dynamic Content
```
Title: <%+ tp.file.title %>

<%*- for (let i = 1; i <= 5; i++) { -%>
- Item <% i %>
<%* } -%>
```

### Complex Template
```
# <% tp.file.title %>

<%*- 
const tags = tp.file.tags;
if (tags && tags.length > 0) { 
-%>
Tags: <% tags.join(", ") %>
<%* } -%>

<%*- if (tp.file.folder) { -%>
Folder: <% tp.file.folder %>
<%* } -%>

Created: <% tp.date.now("YYYY-MM-DD HH:mm") %>

## Content

<%+ tp.file.cursor() %>
```

## Testing

Run the test suite:

```bash
tree-sitter test
```

Parse a specific file:

```bash
tree-sitter parse examples/template.md.tpl
```

Test against corpus:

```bash
tree-sitter test corpus/
```

## Contributing

1. Add test cases to `corpus/` directory
2. Update grammar rules in `grammar.js`
3. Regenerate parser: `tree-sitter generate`
4. Run tests: `tree-sitter test`
5. Update queries in `queries/` as needed

## License

This project follows the same license as the original rusty_engine project.

## Related Projects

- [rusty_engine](https://github.com/SilentVoid13/rusty_engine) - The original template engine
- [Templater](https://github.com/SilentVoid13/Templater) - Obsidian plugin using rusty_engine
- [Tree-sitter](https://tree-sitter.github.io/) - Parser generator and incremental parsing library