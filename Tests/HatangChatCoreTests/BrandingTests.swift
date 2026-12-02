import XCTest
@testable import HatangChatCore

final class BrandingTests: XCTestCase {
    private func config(_ text: String) throws -> SiteConfig {
        SiteConfig(json: try XCTUnwrap(JSONValue.parse(text)?.objectValue))
    }

    func testBrandingShowsUnlessTheGatewaySaysFalse() throws {
        XCTAssertTrue(try config(#"{"site_id":"s"}"#).showsBranding)
        XCTAssertTrue(try config(#"{"site_id":"s","branding":true}"#).showsBranding)
        XCTAssertFalse(try config(#"{"site_id":"s","branding":false}"#).showsBranding)
        XCTAssertTrue(SiteConfig().showsBranding)
    }

    func testBrandingLineText() {
        XCTAssertEqual(HatangChatStrings.vi.poweredBy, "Free chat by hatang.dev")
        XCTAssertEqual(HatangChatStrings.en.poweredBy, "Free chat by hatang.dev")
    }
}
