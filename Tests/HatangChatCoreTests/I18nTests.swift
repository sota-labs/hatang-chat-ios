import XCTest
@testable import HatangChatCore

final class I18nTests: XCTestCase {
    private let zone = TimeZone(identifier: "Asia/Ho_Chi_Minh")!

    private func at(_ y: Int, _ mo: Int, _ d: Int, _ h: Int = 0, _ mi: Int = 0) -> Date {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = zone
        return c.date(from: DateComponents(year: y, month: mo, day: d, hour: h, minute: mi))!
    }

    func testViAndEnHaveEveryKeyNonEmpty() {
        let vi = HatangChatStrings.vi.map
        let en = HatangChatStrings.en.map
        XCTAssertEqual(vi.count, 85)
        XCTAssertEqual(Set(vi.keys), Set(en.keys))
        XCTAssertEqual(Set(HatangChatStrings.keys), Set(vi.keys))
        XCTAssertEqual(HatangChatStrings.keys.count, 85)
        for (k, v) in vi { XCTAssertFalse(v.trimmingCharacters(in: .whitespaces).isEmpty, "vi.\(k) is empty") }
        for (k, v) in en { XCTAssertFalse(v.trimmingCharacters(in: .whitespaces).isEmpty, "en.\(k) is empty") }
        // The flat map covers every stored property.
        let fields = Mirror(reflecting: HatangChatStrings.vi).children.compactMap { $0.value as? String }
        XCTAssertEqual(fields.count, vi.count)
        XCTAssertEqual(Set(vi.values), Set(fields))
    }

    func testOverridesAndForLocale() {
        var custom = HatangChatStrings.en
        custom.placeholder = "Ask us"
        XCTAssertEqual(custom.placeholder, "Ask us")
        XCTAssertEqual(custom.map["placeholder"], "Ask us")
        XCTAssertEqual(custom.send, HatangChatStrings.en.send)
        XCTAssertEqual(HatangChatStrings.forLocale(.vi), .vi)
        XCTAssertEqual(HatangChatStrings.forLocale(.en), .en)
        XCTAssertEqual(HatangChatStrings.vi.placeholder, "Nhập tin nhắn…")
        XCTAssertEqual(HatangChatStrings.en.unsupportedFile, "This file type can’t be sent")
    }

    func testInterpolateAndPlurals() {
        XCTAssertEqual(interpolate("Hi {name}, {missing}", ["name": "Lan"]), "Hi Lan, {missing}")
        XCTAssertEqual(interpolate("plain"), "plain")
        XCTAssertEqual(HatangChatStrings.en.unread(1, locale: .en), "1 new message")
        XCTAssertEqual(HatangChatStrings.en.unread(2, locale: .en), "2 new messages")
        XCTAssertEqual(HatangChatStrings.vi.unread(1, locale: .vi), "1 tin nhắn mới")
        XCTAssertEqual(HatangChatStrings.en.t("messageFrom", locale: .en, params: ["name": "Lan"]), "Message from Lan")
        XCTAssertEqual(pluralCategory(.en, 1), "one")
        XCTAssertEqual(pluralCategory(.vi, 1), "other")
    }

    func testTranslateFallsBackToTheBareKeyThenTheFallbackThenTheKey() {
        XCTAssertEqual(translate(["a": "A"], locale: .en, key: "a"), "A")
        XCTAssertEqual(translate([:], locale: .en, key: "a", fallback: ["a": "FB"]), "FB")
        XCTAssertEqual(translate([:], locale: .en, key: "nope"), "nope")
        XCTAssertEqual(translate(["n": "N {count}"], locale: .en, key: "n", params: ["count": 3]), "N 3")
    }

    func testPickLocaleMatrix() {
        XCTAssertEqual(pickLocale(preferred: "en", siteDefault: "vi", deviceLanguage: "vi"), .en)
        XCTAssertEqual(pickLocale(preferred: "vi", siteDefault: "en", deviceLanguage: "en-US"), .vi)
        XCTAssertEqual(pickLocale(siteDefault: "en", deviceLanguage: "vi"), .en)
        XCTAssertEqual(pickLocale(siteDefault: "vi", deviceLanguage: "en"), .vi)
        XCTAssertEqual(pickLocale(deviceLanguage: "en-GB"), .en)
        XCTAssertEqual(pickLocale(deviceLanguage: "EN"), .en)
        XCTAssertEqual(pickLocale(deviceLanguage: "fr"), .vi)
        XCTAssertEqual(pickLocale(), .vi)
        XCTAssertEqual(pickLocale(preferred: "de", deviceLanguage: "en"), .en)
    }

    func testNumbersGroupPerLocale() {
        XCTAssertEqual(formatNumber(1234567, locale: .vi), "1.234.567")
        XCTAssertEqual(formatNumber(1234567, locale: .en), "1,234,567")
        XCTAssertEqual(formatNumber(999, locale: .en), "999")
        XCTAssertEqual(formatNumber(-1000, locale: .en), "-1,000")
        XCTAssertEqual(formatNumber(1234.5, locale: .en, decimals: 2), "1,234.50")
        XCTAssertEqual(formatNumber(1234.5, locale: .vi, decimals: 2), "1.234,50")
        XCTAssertEqual(formatNumber(1234.5, locale: .en), "1,235")
        XCTAssertEqual(formatNumber(-0.4, locale: .en), "0")
    }

    func testVndAndMoney() {
        XCTAssertEqual(vnd(150000), "150.000 ₫")
        XCTAssertEqual(vnd(150000, locale: .en), "150,000 ₫")
        XCTAssertEqual(vnd(199000.0), "199.000 ₫")
        XCTAssertEqual(money(12.5, currency: "usd", locale: .en), "12.50 USD")
        XCTAssertEqual(money(5000, currency: "VND", locale: .vi), "5.000 ₫")
    }

    func testTimeAndDayLabels() {
        XCTAssertEqual(timeOf(at(2026, 9, 27, 9, 5), timeZone: zone), "09:05")
        let now = at(2026, 9, 27, 15)
        XCTAssertEqual(dayLabel(at(2026, 9, 27, 8), locale: .en, strings: .en, now: now, timeZone: zone), "Today")
        XCTAssertEqual(dayLabel(at(2026, 9, 26, 23), locale: .vi, strings: .vi, now: now, timeZone: zone), "Hôm qua")
        XCTAssertEqual(dayLabel(at(2026, 9, 1), locale: .vi, strings: .vi, now: now, timeZone: zone), "1/9/2026")
        XCTAssertEqual(dayLabel(at(2026, 9, 1), locale: .en, strings: .en, now: now, timeZone: zone), "9/1/2026")
        XCTAssertEqual(dayOf(at(2026, 9, 27, 23, 59), timeZone: zone), CalendarDay(year: 2026, month: 9, day: 27))
    }

    func testAvailabilityLabel() {
        // Online.
        XCTAssertEqual(availabilityLabel(Availability(online: true), locale: .en, strings: .en, timeZone: zone), "We're online")
        XCTAssertEqual(availabilityLabel(Availability(online: true), locale: .vi, strings: .vi, timeZone: zone), "Chúng tôi đang trực tuyến")
        // Away without office hours: no status line.
        XCTAssertNil(availabilityLabel(.offline, locale: .en, strings: .en, timeZone: zone))
        XCTAssertNil(availabilityLabel(.offline, locale: .vi, strings: .vi, timeZone: zone))
        // Away with the next opening time.
        let monday = at(2026, 9, 28, 9)
        XCTAssertEqual(availabilityLabel(Availability(online: false, nextOpenAt: monday), locale: .en, strings: .en, timeZone: zone), "Replies from Mon 09:00")
        XCTAssertEqual(availabilityLabel(Availability(online: false, nextOpenAt: monday), locale: .vi, strings: .vi, timeZone: zone), "Trả lời từ T2 09:00")
        XCTAssertEqual(weekdayShort(7, locale: .vi), "CN")
    }

    func testNewLocalesHaveEveryKeyNonEmpty() {
        let all: [(HatangLocale, HatangChatStrings)] = [(.ko, .ko), (.ja, .ja), (.zhTW, .zhTW), (.zhCN, .zhCN)]
        for (locale, strings) in all {
            let m = strings.map
            XCTAssertEqual(Set(m.keys), Set(HatangChatStrings.keys), "\(locale.code) keys")
            for (k, v) in m { XCTAssertFalse(v.trimmingCharacters(in: .whitespaces).isEmpty, "\(locale.code).\(k) is empty") }
            XCTAssertEqual(HatangChatStrings.forLocale(locale), strings)
            XCTAssertNotEqual(strings, .en, "\(locale.code) is not English")
            // Placeholders survive translation.
            XCTAssertTrue(strings.unreadOther.contains("{count}"))
            XCTAssertTrue(strings.messageFrom.contains("{name}"))
        }
        XCTAssertEqual(HatangChatStrings.ko.send, "보내기")
        XCTAssertEqual(HatangChatStrings.ja.send, "送信")
        XCTAssertEqual(HatangChatStrings.zhTW.send, "傳送")
        XCTAssertEqual(HatangChatStrings.zhCN.send, "发送")
        XCTAssertEqual(HatangChatStrings.zhCN.unread(3, locale: .zhCN), "3 条新消息")
        XCTAssertEqual(HatangChatStrings.ko.unread(1, locale: .ko), "새 메시지 1개")
        XCTAssertEqual(pluralCategory(.ja, 1), "other")
    }

    func testParsesNewLocaleCodes() {
        XCTAssertEqual(HatangLocale.tryParse("ko"), .ko)
        XCTAssertEqual(HatangLocale.tryParse("ja"), .ja)
        XCTAssertEqual(HatangLocale.tryParse("zh-TW"), .zhTW)
        XCTAssertEqual(HatangLocale.tryParse("zh-CN"), .zhCN)
        XCTAssertEqual(HatangLocale.zhTW.code, "zh-TW")
        XCTAssertEqual(HatangLocale.zhCN.code, "zh-CN")
        // Exact codes only.
        XCTAssertNil(HatangLocale.tryParse("zh"))
        XCTAssertNil(HatangLocale.tryParse("zh-tw"))
        XCTAssertNil(HatangLocale.tryParse("ko-KR"))
        XCTAssertNil(HatangLocale.tryParse("zh_TW"))
        XCTAssertEqual(HatangLocale.parse("zh-CN"), .zhCN)
        XCTAssertEqual(HatangLocale.parse("fr"), .vi)
        XCTAssertEqual(pickLocale(preferred: "zh-TW", siteDefault: "en", deviceLanguage: "ko"), .zhTW)
        XCTAssertEqual(pickLocale(siteDefault: "ja", deviceLanguage: "en"), .ja)
    }

    func testDeviceLanguageMapping() {
        let cases: [(String, HatangLocale)] = [
            ("ko", .ko), ("ko-KR", .ko), ("ja", .ja), ("ja-JP", .ja), ("JA_jp", .ja),
            ("zh-Hant", .zhTW), ("zh-Hant-TW", .zhTW), ("zh-Hant-HK", .zhTW), ("zh-TW", .zhTW), ("zh-HK", .zhTW),
            ("zh-MO", .zhTW), ("zh_TW", .zhTW),
            ("zh-Hans", .zhCN), ("zh-Hans-CN", .zhCN), ("zh", .zhCN), ("zh-CN", .zhCN), ("zh-SG", .zhCN),
            ("zh-Hans-SG", .zhCN),
            ("en-GB", .en), ("vi-VN", .vi), ("fr-FR", .vi), ("", .vi),
        ]
        for (tag, want) in cases {
            XCTAssertEqual(pickLocale(deviceLanguage: tag), want, tag)
        }
        XCTAssertNil(localeForDeviceLanguage("fr"))
        XCTAssertNil(localeForDeviceLanguage(nil))
        XCTAssertNil(localeForDeviceLanguage("kok"))
        // The site default still beats the device.
        XCTAssertEqual(pickLocale(siteDefault: "vi", deviceLanguage: "ja-JP"), .vi)
        XCTAssertEqual(pickLocale(siteDefault: "auto", deviceLanguage: "ja-JP"), .ja)
    }

    func testNewLocaleFormatting() {
        let now = at(2026, 9, 27, 15)
        XCTAssertEqual(dayLabel(at(2026, 9, 27, 8), locale: .ja, strings: .ja, now: now, timeZone: zone), "今日")
        XCTAssertEqual(dayLabel(at(2026, 9, 26, 23), locale: .ko, strings: .ko, now: now, timeZone: zone), "어제")
        XCTAssertEqual(dayLabel(at(2026, 9, 1), locale: .ja, strings: .ja, now: now, timeZone: zone), "2026/9/1")
        XCTAssertEqual(dayLabel(at(2026, 9, 1), locale: .zhTW, strings: .zhTW, now: now, timeZone: zone), "2026/9/1")
        XCTAssertEqual(dayLabel(at(2026, 9, 1), locale: .ko, strings: .ko, now: now, timeZone: zone), "2026. 9. 1.")
        let monday = at(2026, 9, 28, 9)
        XCTAssertEqual(availabilityLabel(Availability(online: false, nextOpenAt: monday), locale: .ja, strings: .ja, timeZone: zone), "対応開始 月 09:00")
        XCTAssertEqual(weekdayShort(1, locale: .zhCN), "周一")
        XCTAssertEqual(weekdayShort(7, locale: .zhTW), "週日")
        XCTAssertEqual(weekdayShort(3, locale: .ko), "수")
        XCTAssertEqual(formatNumber(1234567, locale: .ja), "1,234,567")
        XCTAssertEqual(formatNumber(1234.5, locale: .zhCN, decimals: 2), "1,234.50")
        XCTAssertEqual(money(12.5, currency: "usd", locale: .ko), "12.50 USD")
        XCTAssertEqual(vnd(150000, locale: .zhTW), "150,000 ₫")
        XCTAssertEqual(HatangLocale.ko.foundationLocale.identifier, "ko_KR")
    }

    func testSiteTextFallbackForNewLocales() {
        var c = SiteConfig()
        c.greeting = ["vi": "Xin chào", "en": "Hi", "ja": "こんにちは"]
        XCTAssertEqual(c.greetingFor(.ja), "こんにちは")
        XCTAssertEqual(c.greetingFor(.ko), "Hi")
        c.greeting = ["vi": "Xin chào", "ja": "  "]
        XCTAssertEqual(c.greetingFor(.ja), "Xin chào")
        c.awayMessage = ["vi": "Vắng", "en": "Away"]
        XCTAssertEqual(c.awayMessageFor(.zhCN), "Away")
        XCTAssertEqual(c.awayMessageFor(.vi), "Vắng")
        let h = HeaderConfig(subtitle: ["vi": "Trả lời nhanh", "en": "Quick replies"])
        XCTAssertEqual(h.subtitleFor(.zhTW), "Quick replies")
        XCTAssertEqual(HeaderConfig(subtitle: ["vi": "Trả lời nhanh"]).subtitleFor(.ko), "Trả lời nhanh")
        XCTAssertNil(HeaderConfig(subtitle: ["vi": "Trả lời nhanh"]).subtitleFor(.en))
        let l = LauncherConfig(label: ["en": "Chat", "ko": "채팅"])
        XCTAssertEqual(l.labelFor(.ko), "채팅")
        XCTAssertEqual(l.labelFor(.ja), "Chat")
        XCTAssertNil(l.labelFor(.vi))
    }
}
