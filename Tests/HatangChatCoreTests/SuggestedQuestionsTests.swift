import XCTest
@testable import HatangChatCore

final class SuggestedQuestionsTests: XCTestCase {
    private func config(_ text: String) throws -> SiteConfig {
        SiteConfig(json: try XCTUnwrap(JSONValue.parse(text)?.objectValue))
    }

    func testStarterQuestionsDecodeLeniently() throws {
        let c = try config(#"{"site_id":"s","starter_questions":[{"vi":"Giá bao nhiêu?","en":"How much is it?"},"junk",{"ko":"얼마예요?","vi":7}]}"#)
        XCTAssertEqual(c.starterQuestions, [["vi": "Giá bao nhiêu?", "en": "How much is it?"], ["ko": "얼마예요?"]])
        // Absent (older gateways) or malformed: none.
        XCTAssertEqual(try config(#"{"site_id":"s"}"#).starterQuestions, [])
        XCTAssertEqual(try config(#"{"site_id":"s","starter_questions":"nope"}"#).starterQuestions, [])
        XCTAssertEqual(SiteConfig().starterQuestions, [])
    }

    func testStarterQuestionsRoundTrip() throws {
        let c = try config(#"{"site_id":"s","starter_questions":[{"vi":"Giá bao nhiêu?","en":"How much is it?"}]}"#)
        XCTAssertEqual(SiteConfig(json: c.toJSON()).starterQuestions, c.starterQuestions)
        // An older payload stays without the key.
        XCTAssertNil(try config(#"{"site_id":"s"}"#).toJSON()["starter_questions"])
        var cleared = c
        cleared.starterQuestions = []
        XCTAssertEqual(cleared.toJSON()["starter_questions"], .array([]))
    }

    func testStarterQuestionsForLocaleFallBackTrimAndCap() throws {
        let c = try config(#"""
        {"site_id":"s","starter_questions":[
          {"vi":"Giá bao nhiêu?","en":"  How much is it?  "},
          {"vi":"Chỉ tiếng Việt"},
          {"ko":"얼마예요?"},
          {"en":"   ","vi":"Giao hàng?"},
          {"en":"Opening hours?"},
          {"en":"Fifth"}
        ]}
        """#)
        XCTAssertEqual(c.starterQuestionsFor(.en), ["How much is it?", "Chỉ tiếng Việt", "Giao hàng?", "Opening hours?"])
        XCTAssertEqual(c.starterQuestionsFor(.vi), ["Giá bao nhiêu?", "Chỉ tiếng Việt", "Giao hàng?", "Opening hours?"])
        XCTAssertEqual(SiteConfig().starterQuestionsFor(.vi), [])
    }

    func testSuggestionsFromMetadata() {
        func m(_ meta: JSONObject?) -> MessageDto {
            MessageDto(id: "m", conversationId: "c", seq: 1, senderType: .bot, content: "hi", createdAt: Date(), metadata: meta)
        }
        XCTAssertEqual(m(["suggestions": .array([.string(" Ship to Hanoi? "), .string(""), .number(3), .string("  "), .string("Colours?"), .string("Sizes?"), .string("Fourth")])]).suggestions,
                       ["Ship to Hanoi?", "Colours?", "Sizes?"])
        XCTAssertEqual(m(["suggestions": .string("nope")]).suggestions, [])
        XCTAssertEqual(m([:]).suggestions, [])
        XCTAssertEqual(m(nil).suggestions, [])
    }
}
