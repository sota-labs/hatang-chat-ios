import Foundation

/// Every string the chat UI shows. Override some by changing a copy:
///
/// ```swift
/// var strings = HatangChatStrings.vi
/// strings.placeholder = "Hỏi chúng tôi…"
/// ```
public struct HatangChatStrings: Sendable, Hashable {
    /// Launcher label.
    public var open: String
    /// Close button label.
    public var close: String
    /// Composer placeholder.
    public var placeholder: String
    /// Send button label.
    public var send: String
    /// Header subtitle while online.
    public var online: String
    /// "We're away" text. Kept for API compatibility; the header no longer shows it (away shows `backAt` with the
    /// next opening time, or nothing).
    public var offline: String
    /// Prefix before the next opening time ("Replies from").
    public var backAt: String
    /// Typing indicator label.
    public var typing: String
    /// Name field placeholder.
    public var yourName: String
    /// Email field placeholder.
    public var yourEmail: String
    /// Phone field placeholder.
    public var yourPhone: String
    /// Pre-chat form submit.
    public var start: String
    /// Pre-chat form hint.
    public var leaveEmail: String
    /// Attach button label.
    public var attach: String
    /// File too large.
    public var tooLarge: String
    /// Video too large (over 25 MB).
    public var videoTooLarge: String
    /// Mic button label: start a voice note.
    public var recordVoice: String
    /// Shown while a voice note is being recorded.
    public var recording: String
    /// Label of a voice note (bubble player, accessibility).
    public var voiceNote: String
    /// The microphone is not allowed or not available.
    public var micDenied: String
    /// Placeholder for a message the team recalled.
    public var recalled: String
    /// Small label next to a message the team edited.
    public var edited: String
    /// Attachment menu: camera.
    public var takePhoto: String
    /// Attachment menu: gallery.
    public var photoLibrary: String
    /// Attachment menu: files.
    public var chooseFile: String
    /// Under an attachment still uploading.
    public var uploading: String
    /// The gateway refuses the file type.
    public var unsupportedFile: String
    /// Accessibility label of a file attachment.
    public var openFile: String
    /// Failed bubble label.
    public var failed: String
    /// Retry label.
    public var retry: String
    /// The visitor's own name label.
    public var you: String
    /// Team fallback name.
    public var team: String
    /// Day separator: today.
    public var today: String
    /// Day separator: yesterday.
    public var yesterday: String
    /// Read receipt.
    public var read: String
    /// Sent receipt.
    public var sent: String
    /// Badge suffix.
    public var newMessages: String
    /// Footer.
    public var poweredBy: String
    /// Notice after an email was captured.
    public var emailSaved: String
    /// Inline email form submit.
    public var sendEmail: String
    /// Bot sender suffix.
    public var aiLabel: String
    /// Skip the optional email.
    public var skip: String
    /// Reply button (campaign teaser).
    public var reply: String
    /// CSAT thanks.
    public var rateThanks: String
    /// CSAT comment placeholder.
    public var rateComment: String
    /// CSAT submit.
    public var rateSend: String
    /// Product card: view.
    public var view: String
    /// Product card: buy.
    public var buy: String
    /// Prefilled composer text when buying.
    public var wantBuy: String
    /// Order card: total.
    public var total: String
    /// Payment card: pay.
    public var pay: String
    /// Order card: paid.
    public var paid: String
    /// Order card title.
    public var order: String
    /// Payment card: transfer note.
    public var transferNote: String
    /// Copy button.
    public var copy: String
    /// Shown after copying.
    public var copied: String
    /// Payment request past its expiry.
    public var expired: String
    /// Hint under the VietQR code.
    public var scanToPay: String
    /// Payment card without external checkout or an in-app handler.
    public var payWithTeam: String
    /// CSAT card title.
    public var ratePrompt: String
    /// Order card: shipping.
    public var shipping: String
    /// Order card: discount.
    public var discount: String
    /// Load earlier history.
    public var loadEarlier: String
    /// Connecting banner.
    public var connecting: String
    /// Offline banner.
    public var offlineBanner: String
    /// Reconnect action.
    public var reconnect: String
    /// Outdated protocol banner.
    public var updateApp: String
    /// Handoff event row.
    public var transferredToAgent: String
    /// Rate-limit notice.
    public var rateLimited: String
    /// Failed bubble hint.
    public var sendFailed: String
    /// Inbox title.
    public var inboxTitle: String
    /// Inbox empty state.
    public var noConversations: String
    /// Inbox button and closed-thread action.
    public var newConversation: String
    /// Shown instead of the composer on a closed thread.
    public var conversationClosed: String
    /// Inbox: an open or pending conversation.
    public var openStatus: String
    /// Inbox load failed.
    public var inboxError: String
    /// Resolved badge.
    public var resolved: String
    /// Unread, singular (`{count}`).
    public var unreadOne: String
    /// Unread, plural (`{count}`).
    public var unreadOther: String
    /// Permission denied notice.
    public var permissionDenied: String
    /// Notification title (`{name}`).
    public var messageFrom: String
    /// Generic error banner.
    public var errorGeneric: String
    /// Dismiss action.
    public var dismiss: String
    /// Contact button: phone.
    public var call: String
    /// Contact button: email.
    public var emailUs: String

    public init(
        open: String,
        close: String,
        placeholder: String,
        send: String,
        online: String,
        offline: String,
        backAt: String,
        typing: String,
        yourName: String,
        yourEmail: String,
        yourPhone: String,
        start: String,
        leaveEmail: String,
        attach: String,
        tooLarge: String,
        takePhoto: String,
        photoLibrary: String,
        chooseFile: String,
        uploading: String,
        unsupportedFile: String,
        openFile: String,
        failed: String,
        retry: String,
        you: String,
        team: String,
        today: String,
        yesterday: String,
        read: String,
        sent: String,
        newMessages: String,
        poweredBy: String,
        emailSaved: String,
        sendEmail: String,
        aiLabel: String,
        skip: String,
        reply: String,
        rateThanks: String,
        rateComment: String,
        rateSend: String,
        view: String,
        buy: String,
        wantBuy: String,
        total: String,
        pay: String,
        paid: String,
        order: String,
        transferNote: String,
        copy: String,
        copied: String,
        expired: String,
        scanToPay: String,
        payWithTeam: String,
        ratePrompt: String,
        shipping: String,
        discount: String,
        loadEarlier: String,
        connecting: String,
        offlineBanner: String,
        reconnect: String,
        updateApp: String,
        transferredToAgent: String,
        rateLimited: String,
        sendFailed: String,
        inboxTitle: String,
        noConversations: String,
        newConversation: String,
        conversationClosed: String,
        openStatus: String,
        inboxError: String,
        resolved: String,
        unreadOne: String,
        unreadOther: String,
        permissionDenied: String,
        messageFrom: String,
        errorGeneric: String,
        dismiss: String,
        call: String,
        emailUs: String,
        videoTooLarge: String = "Video is too large (max 25 MB). Record a shorter clip or lower the quality.",
        recordVoice: String = "Record a voice message",
        recording: String = "Recording…",
        voiceNote: String = "Voice message",
        micDenied: String = "The microphone is not available. Allow the app to use it in Settings.",
        recalled: String = "Message recalled",
        edited: String = "edited"
    ) {
        self.open = open
        self.close = close
        self.placeholder = placeholder
        self.send = send
        self.online = online
        self.offline = offline
        self.backAt = backAt
        self.typing = typing
        self.yourName = yourName
        self.yourEmail = yourEmail
        self.yourPhone = yourPhone
        self.start = start
        self.leaveEmail = leaveEmail
        self.attach = attach
        self.tooLarge = tooLarge
        self.videoTooLarge = videoTooLarge
        self.recordVoice = recordVoice
        self.recording = recording
        self.voiceNote = voiceNote
        self.micDenied = micDenied
        self.recalled = recalled
        self.edited = edited
        self.takePhoto = takePhoto
        self.photoLibrary = photoLibrary
        self.chooseFile = chooseFile
        self.uploading = uploading
        self.unsupportedFile = unsupportedFile
        self.openFile = openFile
        self.failed = failed
        self.retry = retry
        self.you = you
        self.team = team
        self.today = today
        self.yesterday = yesterday
        self.read = read
        self.sent = sent
        self.newMessages = newMessages
        self.poweredBy = poweredBy
        self.emailSaved = emailSaved
        self.sendEmail = sendEmail
        self.aiLabel = aiLabel
        self.skip = skip
        self.reply = reply
        self.rateThanks = rateThanks
        self.rateComment = rateComment
        self.rateSend = rateSend
        self.view = view
        self.buy = buy
        self.wantBuy = wantBuy
        self.total = total
        self.pay = pay
        self.paid = paid
        self.order = order
        self.transferNote = transferNote
        self.copy = copy
        self.copied = copied
        self.expired = expired
        self.scanToPay = scanToPay
        self.payWithTeam = payWithTeam
        self.ratePrompt = ratePrompt
        self.shipping = shipping
        self.discount = discount
        self.loadEarlier = loadEarlier
        self.connecting = connecting
        self.offlineBanner = offlineBanner
        self.reconnect = reconnect
        self.updateApp = updateApp
        self.transferredToAgent = transferredToAgent
        self.rateLimited = rateLimited
        self.sendFailed = sendFailed
        self.inboxTitle = inboxTitle
        self.noConversations = noConversations
        self.newConversation = newConversation
        self.conversationClosed = conversationClosed
        self.openStatus = openStatus
        self.inboxError = inboxError
        self.resolved = resolved
        self.unreadOne = unreadOne
        self.unreadOther = unreadOther
        self.permissionDenied = permissionDenied
        self.messageFrom = messageFrom
        self.errorGeneric = errorGeneric
        self.dismiss = dismiss
        self.call = call
        self.emailUs = emailUs
    }

    /// The flat key order of `map` (plural variants under `unread_one` / `unread_other`).
    public static let keys: [String] = [
        "open",
        "close",
        "placeholder",
        "send",
        "online",
        "offline",
        "backAt",
        "typing",
        "yourName",
        "yourEmail",
        "yourPhone",
        "start",
        "leaveEmail",
        "attach",
        "tooLarge",
        "videoTooLarge",
        "recordVoice",
        "recording",
        "voiceNote",
        "micDenied",
        "recalled",
        "edited",
        "takePhoto",
        "photoLibrary",
        "chooseFile",
        "uploading",
        "unsupportedFile",
        "openFile",
        "failed",
        "retry",
        "you",
        "team",
        "today",
        "yesterday",
        "read",
        "sent",
        "newMessages",
        "poweredBy",
        "emailSaved",
        "sendEmail",
        "aiLabel",
        "skip",
        "reply",
        "rateThanks",
        "rateComment",
        "rateSend",
        "view",
        "buy",
        "wantBuy",
        "total",
        "pay",
        "paid",
        "order",
        "transferNote",
        "copy",
        "copied",
        "expired",
        "scanToPay",
        "payWithTeam",
        "ratePrompt",
        "shipping",
        "discount",
        "loadEarlier",
        "connecting",
        "offlineBanner",
        "reconnect",
        "updateApp",
        "transferredToAgent",
        "rateLimited",
        "sendFailed",
        "inboxTitle",
        "noConversations",
        "newConversation",
        "conversationClosed",
        "openStatus",
        "inboxError",
        "resolved",
        "unread_one",
        "unread_other",
        "permissionDenied",
        "messageFrom",
        "errorGeneric",
        "dismiss",
        "call",
        "emailUs",
    ]

    /// Flat map of every string (plural variants under `unread_one` / `unread_other`), for `t`.
    public var map: [String: String] {
        [
            "open": open,
            "close": close,
            "placeholder": placeholder,
            "send": send,
            "online": online,
            "offline": offline,
            "backAt": backAt,
            "typing": typing,
            "yourName": yourName,
            "yourEmail": yourEmail,
            "yourPhone": yourPhone,
            "start": start,
            "leaveEmail": leaveEmail,
            "attach": attach,
            "tooLarge": tooLarge,
            "videoTooLarge": videoTooLarge,
            "recordVoice": recordVoice,
            "recording": recording,
            "voiceNote": voiceNote,
            "micDenied": micDenied,
            "recalled": recalled,
            "edited": edited,
            "takePhoto": takePhoto,
            "photoLibrary": photoLibrary,
            "chooseFile": chooseFile,
            "uploading": uploading,
            "unsupportedFile": unsupportedFile,
            "openFile": openFile,
            "failed": failed,
            "retry": retry,
            "you": you,
            "team": team,
            "today": today,
            "yesterday": yesterday,
            "read": read,
            "sent": sent,
            "newMessages": newMessages,
            "poweredBy": poweredBy,
            "emailSaved": emailSaved,
            "sendEmail": sendEmail,
            "aiLabel": aiLabel,
            "skip": skip,
            "reply": reply,
            "rateThanks": rateThanks,
            "rateComment": rateComment,
            "rateSend": rateSend,
            "view": view,
            "buy": buy,
            "wantBuy": wantBuy,
            "total": total,
            "pay": pay,
            "paid": paid,
            "order": order,
            "transferNote": transferNote,
            "copy": copy,
            "copied": copied,
            "expired": expired,
            "scanToPay": scanToPay,
            "payWithTeam": payWithTeam,
            "ratePrompt": ratePrompt,
            "shipping": shipping,
            "discount": discount,
            "loadEarlier": loadEarlier,
            "connecting": connecting,
            "offlineBanner": offlineBanner,
            "reconnect": reconnect,
            "updateApp": updateApp,
            "transferredToAgent": transferredToAgent,
            "rateLimited": rateLimited,
            "sendFailed": sendFailed,
            "inboxTitle": inboxTitle,
            "noConversations": noConversations,
            "newConversation": newConversation,
            "conversationClosed": conversationClosed,
            "openStatus": openStatus,
            "inboxError": inboxError,
            "resolved": resolved,
            "unread_one": unreadOne,
            "unread_other": unreadOther,
            "permissionDenied": permissionDenied,
            "messageFrom": messageFrom,
            "errorGeneric": errorGeneric,
            "dismiss": dismiss,
            "call": call,
            "emailUs": emailUs,
        ]
    }

    /// Looks up a flat `key` with `{param}` interpolation and `_one/_other` plurals when `params` has a
    /// numeric `count`.
    public func t(_ key: String, locale: HatangLocale, params: [String: any Sendable]? = nil) -> String {
        translate(map, locale: locale, key: key, params: params)
    }

    /// "3 new messages" in `locale`.
    public func unread(_ count: Int, locale: HatangLocale) -> String {
        t("unread", locale: locale, params: ["count": count])
    }

    /// The built-in strings for `locale` (`vi`, `en`, `ko`, `ja`, `zhTW`, `zhCN`).
    public static func forLocale(_ locale: HatangLocale) -> HatangChatStrings {
        switch locale {
        case .vi: vi
        case .en: en
        case .ko: ko
        case .ja: ja
        case .zhTW: zhTW
        case .zhCN: zhCN
        }
    }

    /// Vietnamese (product default).
    public static let vi = HatangChatStrings(
        open: "Mở trò chuyện",
        close: "Đóng",
        placeholder: "Nhập tin nhắn…",
        send: "Gửi",
        online: "Chúng tôi đang trực tuyến",
        offline: "Hiện chúng tôi vắng mặt",
        backAt: "Trả lời từ",
        typing: "đang nhập…",
        yourName: "Tên của bạn",
        yourEmail: "Email của bạn",
        yourPhone: "Số điện thoại",
        start: "Bắt đầu",
        leaveEmail: "Để lại email để nhận trả lời",
        attach: "Đính kèm tệp",
        tooLarge: "Tệp quá lớn (tối đa 10 MB)",
        takePhoto: "Chụp ảnh",
        photoLibrary: "Thư viện ảnh",
        chooseFile: "Chọn tệp",
        uploading: "Đang tải lên…",
        unsupportedFile: "Không gửi được loại tệp này",
        openFile: "Mở tệp",
        failed: "Không gửi được",
        retry: "Thử lại",
        you: "Bạn",
        team: "Đội hỗ trợ",
        today: "Hôm nay",
        yesterday: "Hôm qua",
        read: "Đã xem",
        sent: "Đã gửi",
        newMessages: "tin nhắn mới",
        poweredBy: "Free chat by hatang.dev",
        emailSaved: "Cảm ơn! Chúng tôi sẽ trả lời qua email.",
        sendEmail: "Gửi email",
        aiLabel: "Trợ lý AI",
        skip: "Bỏ qua",
        reply: "Trả lời",
        rateThanks: "Cảm ơn bạn đã đánh giá!",
        rateComment: "Góp ý thêm (không bắt buộc)",
        rateSend: "Gửi đánh giá",
        view: "Xem",
        buy: "Mua",
        wantBuy: "Mình muốn mua",
        total: "Tổng",
        pay: "Thanh toán",
        paid: "Đã thanh toán",
        order: "Đơn hàng",
        transferNote: "Nội dung CK",
        copy: "Sao chép",
        copied: "Đã sao chép",
        expired: "Đã hết hạn",
        scanToPay: "Quét mã QR bằng ứng dụng ngân hàng để chuyển khoản",
        payWithTeam: "Nhân viên sẽ hướng dẫn bạn hoàn tất thanh toán.",
        ratePrompt: "Bạn thấy cuộc trò chuyện thế nào?",
        shipping: "Phí ship",
        discount: "Giảm",
        loadEarlier: "Tải tin nhắn cũ hơn",
        connecting: "Đang kết nối…",
        offlineBanner: "Mất kết nối. Đang thử lại…",
        reconnect: "Kết nối lại",
        updateApp: "Vui lòng cập nhật ứng dụng để tiếp tục trò chuyện.",
        transferredToAgent: "Đã chuyển tới nhân viên hỗ trợ",
        rateLimited: "Bạn gửi hơi nhanh, đợi một chút nhé.",
        sendFailed: "Không gửi được. Chạm để thử lại.",
        inboxTitle: "Hội thoại",
        noConversations: "Chưa có hội thoại nào",
        newConversation: "Tin nhắn mới",
        conversationClosed: "Hội thoại này đã đóng.",
        openStatus: "Đang trao đổi",
        inboxError: "Không tải được danh sách. Kéo xuống để thử lại.",
        resolved: "Đã giải quyết",
        unreadOne: "{count} tin nhắn mới",
        unreadOther: "{count} tin nhắn mới",
        permissionDenied: "Ứng dụng chưa được cấp quyền",
        messageFrom: "Tin nhắn từ {name}",
        errorGeneric: "Có lỗi xảy ra. Vui lòng thử lại.",
        dismiss: "Bỏ qua",
        call: "Gọi điện",
        emailUs: "Email",
        videoTooLarge: "Video quá lớn (tối đa 25 MB). Hãy quay ngắn hơn hoặc giảm chất lượng.",
        recordVoice: "Ghi âm tin nhắn thoại",
        recording: "Đang ghi âm…",
        voiceNote: "Tin nhắn thoại",
        micDenied: "Không dùng được micro. Hãy cho phép ứng dụng dùng micro trong Cài đặt.",
        recalled: "Tin nhắn đã được thu hồi",
        edited: "đã sửa"
    )

    /// English.
    public static let en = HatangChatStrings(
        open: "Open chat",
        close: "Close",
        placeholder: "Type a message…",
        send: "Send",
        online: "We're online",
        offline: "We're away right now",
        backAt: "Replies from",
        typing: "typing…",
        yourName: "Your name",
        yourEmail: "Your email",
        yourPhone: "Your phone",
        start: "Start",
        leaveEmail: "Leave your email to get a reply",
        attach: "Attach a file",
        tooLarge: "File is too large (max 10 MB)",
        takePhoto: "Take a photo",
        photoLibrary: "Photo library",
        chooseFile: "Choose a file",
        uploading: "Uploading…",
        unsupportedFile: "This file type can’t be sent",
        openFile: "Open file",
        failed: "Not sent",
        retry: "Retry",
        you: "You",
        team: "Support",
        today: "Today",
        yesterday: "Yesterday",
        read: "Seen",
        sent: "Sent",
        newMessages: "new messages",
        poweredBy: "Free chat by hatang.dev",
        emailSaved: "Thanks! We'll reply by email.",
        sendEmail: "Send email",
        aiLabel: "AI assistant",
        skip: "Skip",
        reply: "Reply",
        rateThanks: "Thanks for your feedback!",
        rateComment: "Anything to add? (optional)",
        rateSend: "Send rating",
        view: "View",
        buy: "Buy",
        wantBuy: "I'd like to buy",
        total: "Total",
        pay: "Pay now",
        paid: "Paid",
        order: "Order",
        transferNote: "Transfer note",
        copy: "Copy",
        copied: "Copied",
        expired: "Expired",
        scanToPay: "Scan the QR code with your banking app to pay",
        payWithTeam: "The team will tell you how to complete this payment.",
        ratePrompt: "How was your conversation?",
        shipping: "Shipping",
        discount: "Discount",
        loadEarlier: "Load earlier messages",
        connecting: "Connecting…",
        offlineBanner: "Connection lost. Retrying…",
        reconnect: "Reconnect",
        updateApp: "Please update the app to keep chatting.",
        transferredToAgent: "Transferred to a human agent",
        rateLimited: "You're sending too quickly, give it a moment.",
        sendFailed: "Not sent. Tap to retry.",
        inboxTitle: "Conversations",
        noConversations: "No conversations yet",
        newConversation: "New message",
        conversationClosed: "This conversation is closed.",
        openStatus: "Ongoing",
        inboxError: "Could not load your conversations. Pull to retry.",
        resolved: "Resolved",
        unreadOne: "{count} new message",
        unreadOther: "{count} new messages",
        permissionDenied: "The app was not granted permission",
        messageFrom: "Message from {name}",
        errorGeneric: "Something went wrong. Please try again.",
        dismiss: "Dismiss",
        call: "Call us",
        emailUs: "Email",
        videoTooLarge: "Video is too large (max 25 MB). Record a shorter clip or lower the quality.",
        recordVoice: "Record a voice message",
        recording: "Recording…",
        voiceNote: "Voice message",
        micDenied: "The microphone is not available. Allow the app to use it in Settings.",
        recalled: "Message recalled",
        edited: "edited"
    )

    /// Korean.
    public static let ko = HatangChatStrings(
        open: "채팅 열기",
        close: "닫기",
        placeholder: "메시지를 입력하세요…",
        send: "보내기",
        online: "지금 상담 가능합니다",
        offline: "지금은 부재 중입니다",
        backAt: "답변 시작",
        typing: "입력 중…",
        yourName: "이름",
        yourEmail: "이메일",
        yourPhone: "전화번호",
        start: "시작",
        leaveEmail: "답변 받을 이메일을 남겨 주세요",
        attach: "파일 첨부",
        tooLarge: "파일이 너무 큽니다 (최대 10MB)",
        takePhoto: "사진 촬영",
        photoLibrary: "사진 보관함",
        chooseFile: "파일 선택",
        uploading: "업로드 중…",
        unsupportedFile: "이 파일 형식은 보낼 수 없습니다",
        openFile: "파일 열기",
        failed: "전송 실패",
        retry: "다시 시도",
        you: "나",
        team: "고객지원",
        today: "오늘",
        yesterday: "어제",
        read: "읽음",
        sent: "전송됨",
        newMessages: "새 메시지",
        poweredBy: "Free chat by hatang.dev",
        emailSaved: "감사합니다! 이메일로 답변드리겠습니다.",
        sendEmail: "이메일 보내기",
        aiLabel: "AI 어시스턴트",
        skip: "건너뛰기",
        reply: "답장",
        rateThanks: "평가해 주셔서 감사합니다!",
        rateComment: "추가 의견 (선택)",
        rateSend: "평가 보내기",
        view: "보기",
        buy: "구매",
        wantBuy: "구매하고 싶어요",
        total: "합계",
        pay: "결제하기",
        paid: "결제 완료",
        order: "주문",
        transferNote: "입금 메모",
        copy: "복사",
        copied: "복사됨",
        expired: "만료됨",
        scanToPay: "은행 앱으로 QR 코드를 스캔해 결제하세요",
        payWithTeam: "결제 방법은 상담원이 안내해 드립니다.",
        ratePrompt: "상담은 어떠셨나요?",
        shipping: "배송비",
        discount: "할인",
        loadEarlier: "이전 메시지 불러오기",
        connecting: "연결 중…",
        offlineBanner: "연결이 끊겼습니다. 다시 연결하는 중…",
        reconnect: "다시 연결",
        updateApp: "채팅을 계속하려면 앱을 업데이트해 주세요.",
        transferredToAgent: "상담원에게 연결되었습니다",
        rateLimited: "너무 빠르게 보내고 있습니다. 잠시 후 다시 시도해 주세요.",
        sendFailed: "전송 실패. 탭하여 다시 시도하세요.",
        inboxTitle: "대화",
        noConversations: "아직 대화가 없습니다",
        newConversation: "새 메시지",
        conversationClosed: "이 대화는 종료되었습니다.",
        openStatus: "진행 중",
        inboxError: "대화를 불러오지 못했습니다. 아래로 당겨 다시 시도하세요.",
        resolved: "해결됨",
        unreadOne: "새 메시지 {count}개",
        unreadOther: "새 메시지 {count}개",
        permissionDenied: "앱에 권한이 허용되지 않았습니다",
        messageFrom: "{name}님의 메시지",
        errorGeneric: "문제가 발생했습니다. 다시 시도해 주세요.",
        dismiss: "닫기",
        call: "전화하기",
        emailUs: "이메일",
        videoTooLarge: "동영상이 너무 큽니다 (최대 25MB). 더 짧게 촬영하거나 화질을 낮춰 주세요.",
        recordVoice: "음성 메시지 녹음",
        recording: "녹음 중…",
        voiceNote: "음성 메시지",
        micDenied: "마이크를 사용할 수 없습니다. 설정에서 앱의 마이크 사용을 허용해 주세요.",
        recalled: "회수된 메시지입니다",
        edited: "수정됨"
    )

    /// Japanese.
    public static let ja = HatangChatStrings(
        open: "チャットを開く",
        close: "閉じる",
        placeholder: "メッセージを入力…",
        send: "送信",
        online: "ただいま対応中です",
        offline: "ただいま不在です",
        backAt: "対応開始",
        typing: "入力中…",
        yourName: "お名前",
        yourEmail: "メールアドレス",
        yourPhone: "電話番号",
        start: "開始",
        leaveEmail: "返信用のメールアドレスを残してください",
        attach: "ファイルを添付",
        tooLarge: "ファイルが大きすぎます（最大10MB）",
        takePhoto: "写真を撮る",
        photoLibrary: "写真ライブラリ",
        chooseFile: "ファイルを選択",
        uploading: "アップロード中…",
        unsupportedFile: "この種類のファイルは送信できません",
        openFile: "ファイルを開く",
        failed: "送信できませんでした",
        retry: "再試行",
        you: "あなた",
        team: "サポート",
        today: "今日",
        yesterday: "昨日",
        read: "既読",
        sent: "送信済み",
        newMessages: "件の新着メッセージ",
        poweredBy: "Free chat by hatang.dev",
        emailSaved: "ありがとうございます！メールでご返信します。",
        sendEmail: "メールを送信",
        aiLabel: "AIアシスタント",
        skip: "スキップ",
        reply: "返信",
        rateThanks: "ご評価ありがとうございます！",
        rateComment: "ご意見（任意）",
        rateSend: "評価を送信",
        view: "見る",
        buy: "購入",
        wantBuy: "購入したいです",
        total: "合計",
        pay: "支払う",
        paid: "支払い済み",
        order: "注文",
        transferNote: "振込メモ",
        copy: "コピー",
        copied: "コピーしました",
        expired: "期限切れ",
        scanToPay: "銀行アプリでQRコードを読み取ってお支払いください",
        payWithTeam: "お支払い方法は担当者からご案内します。",
        ratePrompt: "今回の対応はいかがでしたか？",
        shipping: "送料",
        discount: "割引",
        loadEarlier: "以前のメッセージを読み込む",
        connecting: "接続中…",
        offlineBanner: "接続が切れました。再接続しています…",
        reconnect: "再接続",
        updateApp: "チャットを続けるにはアプリをアップデートしてください。",
        transferredToAgent: "担当者に引き継ぎました",
        rateLimited: "送信が速すぎます。少し待ってからお試しください。",
        sendFailed: "送信できませんでした。タップして再試行してください。",
        inboxTitle: "会話",
        noConversations: "まだ会話はありません",
        newConversation: "新しいメッセージ",
        conversationClosed: "この会話は終了しました。",
        openStatus: "対応中",
        inboxError: "会話を読み込めませんでした。引っ張って再試行してください。",
        resolved: "解決済み",
        unreadOne: "新着メッセージ {count} 件",
        unreadOther: "新着メッセージ {count} 件",
        permissionDenied: "アプリに権限が許可されていません",
        messageFrom: "{name}さんからのメッセージ",
        errorGeneric: "問題が発生しました。もう一度お試しください。",
        dismiss: "閉じる",
        call: "電話する",
        emailUs: "メール",
        videoTooLarge: "動画が大きすぎます（最大25MB）。短く撮影するか画質を下げてください。",
        recordVoice: "音声メッセージを録音",
        recording: "録音中…",
        voiceNote: "音声メッセージ",
        micDenied: "マイクを使用できません。設定でアプリのマイク使用を許可してください。",
        recalled: "このメッセージは取り消されました",
        edited: "編集済み"
    )

    /// Traditional Chinese (Taiwan).
    public static let zhTW = HatangChatStrings(
        open: "開啟聊天",
        close: "關閉",
        placeholder: "輸入訊息…",
        send: "傳送",
        online: "我們在線上",
        offline: "目前不在線上",
        backAt: "回覆時間",
        typing: "正在輸入…",
        yourName: "您的姓名",
        yourEmail: "您的電子郵件",
        yourPhone: "電話號碼",
        start: "開始",
        leaveEmail: "留下電子郵件以接收回覆",
        attach: "附加檔案",
        tooLarge: "檔案太大（上限 10 MB）",
        takePhoto: "拍照",
        photoLibrary: "相簿",
        chooseFile: "選擇檔案",
        uploading: "上傳中…",
        unsupportedFile: "無法傳送此類型的檔案",
        openFile: "開啟檔案",
        failed: "傳送失敗",
        retry: "重試",
        you: "您",
        team: "客服",
        today: "今天",
        yesterday: "昨天",
        read: "已讀",
        sent: "已傳送",
        newMessages: "則新訊息",
        poweredBy: "Free chat by hatang.dev",
        emailSaved: "謝謝！我們會透過電子郵件回覆您。",
        sendEmail: "傳送電子郵件",
        aiLabel: "AI 助理",
        skip: "略過",
        reply: "回覆",
        rateThanks: "感謝您的評價！",
        rateComment: "其他意見（選填）",
        rateSend: "送出評價",
        view: "查看",
        buy: "購買",
        wantBuy: "我想購買",
        total: "總計",
        pay: "付款",
        paid: "已付款",
        order: "訂單",
        transferNote: "轉帳備註",
        copy: "複製",
        copied: "已複製",
        expired: "已過期",
        scanToPay: "請用銀行 App 掃描 QR 碼付款",
        payWithTeam: "客服會告訴您如何完成付款。",
        ratePrompt: "這次對話的體驗如何？",
        shipping: "運費",
        discount: "折扣",
        loadEarlier: "載入較早的訊息",
        connecting: "連線中…",
        offlineBanner: "連線中斷，正在重新連線…",
        reconnect: "重新連線",
        updateApp: "請更新 App 以繼續聊天。",
        transferredToAgent: "已轉接給真人客服",
        rateLimited: "傳送太快了，請稍候再試。",
        sendFailed: "傳送失敗，點一下重試。",
        inboxTitle: "對話",
        noConversations: "尚無對話",
        newConversation: "新訊息",
        conversationClosed: "此對話已結束。",
        openStatus: "進行中",
        inboxError: "無法載入對話，下拉即可重試。",
        resolved: "已解決",
        unreadOne: "{count} 則新訊息",
        unreadOther: "{count} 則新訊息",
        permissionDenied: "App 未獲得權限",
        messageFrom: "來自 {name} 的訊息",
        errorGeneric: "發生錯誤，請再試一次。",
        dismiss: "關閉",
        call: "撥打電話",
        emailUs: "電子郵件",
        videoTooLarge: "影片太大（上限 25 MB）。請錄短一點或降低畫質。",
        recordVoice: "錄製語音訊息",
        recording: "錄音中…",
        voiceNote: "語音訊息",
        micDenied: "無法使用麥克風。請在「設定」中允許 App 使用麥克風。",
        recalled: "此訊息已收回",
        edited: "已編輯"
    )

    /// Simplified Chinese (Mainland China).
    public static let zhCN = HatangChatStrings(
        open: "打开聊天",
        close: "关闭",
        placeholder: "输入消息…",
        send: "发送",
        online: "我们在线",
        offline: "我们暂时不在",
        backAt: "回复时间",
        typing: "正在输入…",
        yourName: "您的姓名",
        yourEmail: "您的邮箱",
        yourPhone: "手机号码",
        start: "开始",
        leaveEmail: "留下邮箱以接收回复",
        attach: "添加附件",
        tooLarge: "文件过大（最大 10 MB）",
        takePhoto: "拍照",
        photoLibrary: "相册",
        chooseFile: "选择文件",
        uploading: "上传中…",
        unsupportedFile: "无法发送此类型的文件",
        openFile: "打开文件",
        failed: "发送失败",
        retry: "重试",
        you: "您",
        team: "客服",
        today: "今天",
        yesterday: "昨天",
        read: "已读",
        sent: "已发送",
        newMessages: "条新消息",
        poweredBy: "Free chat by hatang.dev",
        emailSaved: "谢谢！我们会通过邮件回复您。",
        sendEmail: "发送邮件",
        aiLabel: "AI 助手",
        skip: "跳过",
        reply: "回复",
        rateThanks: "感谢您的评价！",
        rateComment: "其他意见（选填）",
        rateSend: "提交评价",
        view: "查看",
        buy: "购买",
        wantBuy: "我想购买",
        total: "合计",
        pay: "付款",
        paid: "已付款",
        order: "订单",
        transferNote: "转账备注",
        copy: "复制",
        copied: "已复制",
        expired: "已过期",
        scanToPay: "请用银行 App 扫描二维码付款",
        payWithTeam: "客服会告诉您如何完成付款。",
        ratePrompt: "这次对话的体验如何？",
        shipping: "运费",
        discount: "优惠",
        loadEarlier: "加载更早的消息",
        connecting: "连接中…",
        offlineBanner: "连接已断开，正在重新连接…",
        reconnect: "重新连接",
        updateApp: "请更新 App 以继续聊天。",
        transferredToAgent: "已转接给人工客服",
        rateLimited: "发送太快了，请稍后再试。",
        sendFailed: "发送失败，点击重试。",
        inboxTitle: "对话",
        noConversations: "暂无对话",
        newConversation: "新消息",
        conversationClosed: "此对话已结束。",
        openStatus: "进行中",
        inboxError: "无法加载对话，下拉即可重试。",
        resolved: "已解决",
        unreadOne: "{count} 条新消息",
        unreadOther: "{count} 条新消息",
        permissionDenied: "App 未获得权限",
        messageFrom: "来自 {name} 的消息",
        errorGeneric: "出现错误，请重试。",
        dismiss: "关闭",
        call: "拨打电话",
        emailUs: "邮件",
        videoTooLarge: "视频过大（最大 25 MB）。请录短一些或降低画质。",
        recordVoice: "录制语音消息",
        recording: "录音中…",
        voiceNote: "语音消息",
        micDenied: "无法使用麦克风。请在“设置”中允许 App 使用麦克风。",
        recalled: "此消息已撤回",
        edited: "已编辑"
    )
}
