/**
 * @file A Javascript templating engine in WASM. Used in Templater for Obsidian 
 * @author Maxim Filatov <pipopolam@gmail.com>
 * @license MIT
 */

/// <reference types="tree-sitter-cli/dsl" />
// @ts-check

module.exports = grammar({
  name: "rusty_engine",

  rules: {
    // TODO: add the actual grammar rules
    source_file: $ => "hello"
  }
});
