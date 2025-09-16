import XCTest
import SwiftTreeSitter
import TreeSitterRustyEngine

final class TreeSitterRustyEngineTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_rusty_engine())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading RustyEngine grammar")
    }
}
