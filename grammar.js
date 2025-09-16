// Tree-sitter grammar for the rusty_engine templating language (used by Obsidian Templater)
// Sources & semantics:
// - Tags: `<%` ... `%>`
// - Execution command: `<%*` ... `%>`
// - Dynamic command utility: `<%+` (works with both kinds)
// - Whitespace control utilities: `<%_` / `<%-` at open; `_%>` / `-%>` at close
// - Body is JavaScript (sync or async) for execution, or a JavaScript expression for interpolation.

module.exports = grammar({
  name: "rusty_engine_tpl",

  extras: ($) => [],

  rules: {
    // A document alternates between plain text and commands.
    source_file: ($) => repeat(choice($.text, $.command)),

    // Plain text: anything that's not a command start
    text: ($) => token(prec(-1, /([^<]|<[^%])+/)),

    // Generic command wrapper.
    command: ($) =>
      seq(
        field("open", $.open_tag),
        field("body", optional($.command_body)),
        field("close", $.close_tag),
      ),

    // Opening tag - use tokens to avoid conflicts
    open_tag: ($) =>
      choice(
        token("<%"), // Basic interpolation
        token("<%*"), // Execution
        token("<%+"), // Dynamic
        token("<%-"), // Leading trim -
        token("<%_"), // Leading trim _
        token("<%*-"), // Execution + leading trim -
        token("<%*_"), // Execution + leading trim _
        token("<%+-"), // Dynamic + leading trim -
        token("<%+_"), // Dynamic + leading trim _
        token("<%*+"), // Execution + dynamic
        token("<%+*"), // Dynamic + execution
        token("<%*+-"), // Execution + dynamic + leading trim -
        token("<%*+_"), // Execution + dynamic + leading trim _
        token("<%+*-"), // Dynamic + execution + leading trim -
        token("<%+*_"), // Dynamic + execution + leading trim _
        token("<%*-+"), // Execution + leading trim - + dynamic
        token("<%*_+"), // Execution + leading trim _ + dynamic
        token("<%+-*"), // Dynamic + leading trim - + execution
        token("<%+_*"), // Dynamic + leading trim _ + execution
        token("<%-*"), // Leading trim - + execution
        token("<%_*"), // Leading trim _ + execution
        token("<%-+"), // Leading trim - + dynamic
        token("<%_+"), // Leading trim _ + dynamic
        token("<%-*+"), // Leading trim - + execution + dynamic
        token("<%_*+"), // Leading trim _ + execution + dynamic
        token("<%-+*"), // Leading trim - + dynamic + execution
        token("<%_+*"), // Leading trim _ + dynamic + execution
      ),

    // Closing tag patterns
    close_tag: ($) =>
      choice(
        token("%>"), // Basic close
        token("-%>"), // Trailing trim -
        token("_%>"), // Trailing trim _
      ),

    // Command body: everything between tags that's not the closing sequence
    command_body: ($) => token(prec(1, /([^%]|%[^>])*/)),
  },
});
