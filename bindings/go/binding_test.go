package tree_sitter_rusty_engine_test

import (
	"testing"

	tree_sitter "github.com/tree-sitter/go-tree-sitter"
	tree_sitter_rusty_engine "github.com/bregor/rusty_engine/bindings/go"
)

func TestCanLoadGrammar(t *testing.T) {
	language := tree_sitter.NewLanguage(tree_sitter_rusty_engine.Language())
	if language == nil {
		t.Errorf("Error loading RustyEngine grammar")
	}
}
