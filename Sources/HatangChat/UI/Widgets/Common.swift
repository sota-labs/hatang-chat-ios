#if os(iOS)
import HatangChatCore
import SwiftUI

/// SF Symbol for a file's MIME type.
func symbolFor(_ type: String) -> String {
    if type.hasPrefix("image/") { return "photo" }
    if type.hasPrefix("video/") { return "film" }
    if type.hasPrefix("audio/") { return "waveform" }
    if type == "application/pdf" { return "doc.richtext" }
    if type.contains("sheet") || type.contains("excel") || type == "text/csv" { return "tablecells" }
    if type.contains("zip") { return "doc.zipper" }
    return "doc"
}

/// A centred day label between messages ("Today", "Yesterday", a date).
struct DaySeparator: View {
    let label: String
    @Environment(\.chat) private var chat

    var body: some View {
        Text(label)
            .font(.caption)
            .foregroundStyle(chat.theme.palette.muted)
            .padding(.horizontal, Spacing.md)
            .padding(.vertical, Spacing.xs)
            .background(chat.theme.palette.raised, in: Capsule())
            .frame(maxWidth: .infinity)
            .padding(.vertical, Spacing.md)
            .accessibilityAddTraits(.isHeader)
    }
}

/// A system line (notice, handoff, rating thanks).
struct SystemLine: View {
    let text: String
    @Environment(\.chat) private var chat

    var body: some View {
        Text(text)
            .font(.caption)
            .foregroundStyle(chat.theme.palette.muted)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(.vertical, Spacing.sm)
    }
}

/// "Free chat by hatang.dev" under the composer, with the hatang.dev mark, as the web widget shows it. Plain
/// text on purpose: a link would send the customer to a browser in the middle of a support conversation.
/// Relabel it with the `poweredBy` string override. Hidden when the site turns it off (`SiteConfig.showsBranding`).
struct BrandingLine: View {
    @Environment(\.chat) private var chat

    var body: some View {
        HStack(spacing: 4) {
            HatangMark()
                .fill(LinearGradient(colors: [Color(red: 0.22, green: 0.74, blue: 0.97), Color(red: 0.29, green: 0.87, blue: 0.5)], startPoint: .top, endPoint: .bottom))
                .frame(width: 11, height: 11)
                .accessibilityHidden(true)
            Text(chat.strings.poweredBy)
                .font(.caption2)
                .foregroundStyle(chat.theme.palette.muted)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.bottom, Spacing.xs)
    }
}

/// The hatang.dev mark (apps/www/public/logo-mark.svg, drawn on 860x860 and scaled to the frame).
struct HatangMark: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: 556.86, y: 155.86))
        p.addLine(to: CGPoint(x: 488.14, y: 87.14))
        p.addCurve(to: CGPoint(x: 454.0, y: 101.28), control1: CGPoint(x: 475.54, y: 74.54), control2: CGPoint(x: 454.0, y: 83.46))
        p.addLine(to: CGPoint(x: 454.0, y: 413.0))
        p.addLine(to: CGPoint(x: 524.0, y: 413.0))
        p.addLine(to: CGPoint(x: 454.0, y: 483.0))
        p.addLine(to: CGPoint(x: 454.0, y: 756.72))
        p.addCurve(to: CGPoint(x: 488.14, y: 770.86), control1: CGPoint(x: 454.0, y: 774.54), control2: CGPoint(x: 475.54, y: 783.46))
        p.addLine(to: CGPoint(x: 556.86, y: 702.14))
        p.addCurve(to: CGPoint(x: 562.72, y: 688.0), control1: CGPoint(x: 560.61, y: 698.39), control2: CGPoint(x: 562.72, y: 693.3))
        p.addLine(to: CGPoint(x: 562.72, y: 170.0))
        p.addCurve(to: CGPoint(x: 556.86, y: 155.86), control1: CGPoint(x: 562.72, y: 164.7), control2: CGPoint(x: 560.61, y: 159.61))
        p.closeSubpath()
        p.move(to: CGPoint(x: 406.0, y: 101.3))
        p.addCurve(to: CGPoint(x: 371.85, y: 87.15), control1: CGPoint(x: 406.0, y: 83.48), control2: CGPoint(x: 384.45, y: 74.55))
        p.addLine(to: CGPoint(x: 303.15, y: 155.85))
        p.addCurve(to: CGPoint(x: 297.29, y: 170.0), control1: CGPoint(x: 299.4, y: 159.6), control2: CGPoint(x: 297.29, y: 164.69))
        p.addLine(to: CGPoint(x: 297.29, y: 688.0))
        p.addCurve(to: CGPoint(x: 303.15, y: 702.15), control1: CGPoint(x: 297.29, y: 693.31), control2: CGPoint(x: 299.4, y: 698.39))
        p.addLine(to: CGPoint(x: 371.85, y: 770.85))
        p.addCurve(to: CGPoint(x: 406.0, y: 756.7), control1: CGPoint(x: 384.45, y: 783.45), control2: CGPoint(x: 406.0, y: 774.53))
        p.addLine(to: CGPoint(x: 406.0, y: 447.0))
        p.addLine(to: CGPoint(x: 336.0, y: 447.0))
        p.addLine(to: CGPoint(x: 406.0, y: 377.0))
        p.addLine(to: CGPoint(x: 406.0, y: 101.3))
        p.addLine(to: CGPoint(x: 406.0, y: 101.3))
        p.closeSubpath()
        p.move(to: CGPoint(x: 609.29, y: 256.57))
        p.addLine(to: CGPoint(x: 609.29, y: 350.0))
        p.addCurve(to: CGPoint(x: 615.15, y: 364.14), control1: CGPoint(x: 609.29, y: 355.3), control2: CGPoint(x: 611.4, y: 360.39))
        p.addLine(to: CGPoint(x: 665.86, y: 414.85))
        p.addCurve(to: CGPoint(x: 665.86, y: 443.14), control1: CGPoint(x: 673.67, y: 422.66), control2: CGPoint(x: 673.67, y: 435.32))
        p.addLine(to: CGPoint(x: 615.15, y: 493.85))
        p.addCurve(to: CGPoint(x: 609.29, y: 507.99), control1: CGPoint(x: 611.4, y: 497.6), control2: CGPoint(x: 609.29, y: 502.69))
        p.addLine(to: CGPoint(x: 609.29, y: 601.42))
        p.addCurve(to: CGPoint(x: 643.43, y: 615.56), control1: CGPoint(x: 609.29, y: 619.24), control2: CGPoint(x: 630.83, y: 628.16))
        p.addLine(to: CGPoint(x: 815.86, y: 443.13))
        p.addCurve(to: CGPoint(x: 815.86, y: 414.84), control1: CGPoint(x: 823.67, y: 435.32), control2: CGPoint(x: 823.67, y: 422.66))
        p.addLine(to: CGPoint(x: 643.43, y: 242.41))
        p.addCurve(to: CGPoint(x: 609.29, y: 256.55), control1: CGPoint(x: 630.83, y: 229.81), control2: CGPoint(x: 609.29, y: 238.73))
        p.addLine(to: CGPoint(x: 609.29, y: 256.57))
        p.closeSubpath()
        p.move(to: CGPoint(x: 244.57, y: 493.57))
        p.addLine(to: CGPoint(x: 194.14, y: 443.14))
        p.addCurve(to: CGPoint(x: 194.14, y: 414.85), control1: CGPoint(x: 186.33, y: 435.33), control2: CGPoint(x: 186.33, y: 422.67))
        p.addLine(to: CGPoint(x: 244.57, y: 364.42))
        p.addCurve(to: CGPoint(x: 250.43, y: 350.28), control1: CGPoint(x: 248.32, y: 360.67), control2: CGPoint(x: 250.43, y: 355.58))
        p.addLine(to: CGPoint(x: 250.43, y: 256.85))
        p.addCurve(to: CGPoint(x: 216.29, y: 242.71), control1: CGPoint(x: 250.43, y: 239.03), control2: CGPoint(x: 228.89, y: 230.11))
        p.addLine(to: CGPoint(x: 44.14, y: 414.86))
        p.addCurve(to: CGPoint(x: 44.14, y: 443.15), control1: CGPoint(x: 36.33, y: 422.67), control2: CGPoint(x: 36.33, y: 435.33))
        p.addLine(to: CGPoint(x: 216.28, y: 615.29))
        p.addCurve(to: CGPoint(x: 250.42, y: 601.15), control1: CGPoint(x: 228.88, y: 627.89), control2: CGPoint(x: 250.42, y: 618.97))
        p.addLine(to: CGPoint(x: 250.42, y: 507.72))
        p.addCurve(to: CGPoint(x: 244.56, y: 493.58), control1: CGPoint(x: 250.42, y: 502.42), control2: CGPoint(x: 248.31, y: 497.33))
        p.addLine(to: CGPoint(x: 244.57, y: 493.58))
        p.closeSubpath()
        let k = min(rect.width, rect.height) / 860
        return p.applying(CGAffineTransform(translationX: rect.minX, y: rect.minY).scaledBy(x: k, y: k))
    }
}

/// Shown instead of the composer on a closed conversation, with "New message".
struct ClosedBar: View {
    let onNew: () -> Void
    @Environment(\.chat) private var chat

    var body: some View {
        VStack(spacing: 0) {
            Divider().overlay(chat.theme.palette.border)
            HStack {
                Text(chat.strings.conversationClosed)
                    .font(.subheadline)
                    .foregroundStyle(chat.theme.palette.muted)
                Spacer()
                Button(chat.strings.newConversation, action: onNew)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(chat.theme.accentText)
                    .frame(minHeight: minTouch)
            }
            .padding(.horizontal, Spacing.gutter)
            .padding(.vertical, Spacing.xs)
        }
    }
}

/// A one-line tinted banner with an optional action; tapping it dismisses when `onDismiss` is set.
struct Banner: View {
    let text: String
    let background: Color
    let foreground: Color
    var actionLabel: String?
    var onAction: (() -> Void)?
    var onDismiss: (() -> Void)?
    @Environment(\.chat) private var chat

    var body: some View {
        let fg = chat.theme.readable(foreground, on: background)
        HStack(spacing: Spacing.sm) {
            Text(text)
                .font(.footnote)
                .foregroundStyle(fg)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, Spacing.xs)
            if let actionLabel, let onAction {
                Button(actionLabel, action: onAction)
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(fg)
                    .frame(minHeight: minTouch)
            }
        }
        .padding(.horizontal, Spacing.gutter)
        .frame(minHeight: 36)
        .background(chat.theme.palette.bg)
        .background(background)
        .contentShape(Rectangle())
        .onTapGesture { onDismiss?() }
        .accessibilityElement(children: .combine)
        .accessibilityAction(named: Text(chat.strings.dismiss)) { onDismiss?() }
    }
}

/// Connection, outdated and error banners derived from `state`.
struct ConnectionBanners: View {
    let state: ChatState
    let onReconnect: () -> Void
    let onDismissError: () -> Void
    let localError: String?
    let onDismissLocal: () -> Void
    @Environment(\.chat) private var chat

    var body: some View {
        let s = chat.strings
        let p = chat.theme.palette
        VStack(spacing: 0) {
            if state.phase == .outdated {
                Banner(text: s.updateApp, background: p.warnSoft, foreground: p.warn)
            } else if state.phase == .failed {
                Banner(text: errorText(state.transientError, strings: s), background: p.dangerSoft, foreground: p.danger, actionLabel: s.retry, onAction: onReconnect)
            } else if state.connection == .connecting {
                Banner(text: s.connecting, background: p.infoSoft, foreground: p.info)
            } else if state.connection == .disconnected && state.phase == .ready {
                Banner(text: s.offlineBanner, background: p.warnSoft, foreground: p.warn, actionLabel: s.reconnect, onAction: onReconnect)
            }
            if let err = state.transientError, state.phase != .failed {
                Banner(text: errorText(err, strings: s), background: p.dangerSoft, foreground: p.danger, onDismiss: onDismissError)
            }
            if let localError {
                Banner(text: localError, background: p.dangerSoft, foreground: p.danger, onDismiss: onDismissLocal)
            }
        }
    }
}

/// `formatMessage` tokens as an `AttributedString`: links, bold, italic and inline code.
func formattedText(_ text: String) -> AttributedString {
    var out = AttributedString()
    for tok in formatMessage(text) {
        switch tok {
        case .text(let v):
            out += AttributedString(v)
        case .br:
            out += AttributedString("\n")
        case .bold(let v):
            var a = AttributedString(v)
            a.inlinePresentationIntent = .stronglyEmphasized
            out += a
        case .italic(let v):
            var a = AttributedString(v)
            a.inlinePresentationIntent = .emphasized
            out += a
        case .code(let v):
            var a = AttributedString(v)
            a.inlinePresentationIntent = .code
            out += a
        case .link(let href, let label):
            var a = AttributedString(label)
            a.link = URL(string: href)
            a.underlineStyle = .single
            out += a
        }
    }
    return out
}

/// Three pulsing dots in a "their" bubble; static when Reduce Motion is on.
struct TypingIndicator: View {
    let name: String
    @Environment(\.chat) private var chat
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric(relativeTo: .body) private var dot: CGFloat = 7

    var body: some View {
        let label = name.isEmpty ? chat.strings.typing : "\(name) \(chat.strings.typing)"
        Group {
            if reduceMotion {
                dots { _ in 0.6 }
            } else {
                TimelineView(.animation) { ctx in
                    let phase = ctx.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 1.2) / 1.2
                    dots { i in
                        let x = ((phase - Double(i) * 0.2).truncatingRemainder(dividingBy: 1) + 1).truncatingRemainder(dividingBy: 1)
                        return 0.3 + 0.7 * wave(x)
                    }
                }
            }
        }
        .padding(.horizontal, Spacing.lg)
        .padding(.vertical, 14)
        .background(chat.theme.theirs, in: RoundedRectangle(cornerRadius: chat.theme.bubbleRadius, style: .continuous))
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, Spacing.xs)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
        .accessibilityAddTraits(.updatesFrequently)
    }

    private func dots(_ opacity: @escaping (Int) -> Double) -> some View {
        HStack(spacing: 5) {
            ForEach(0..<3, id: \.self) { i in
                Circle().fill(chat.theme.palette.muted).frame(width: dot, height: dot).opacity(opacity(i))
            }
        }
    }

    /// A short bump around x ∈ [0, 0.4], flat elsewhere.
    private func wave(_ x: Double) -> Double {
        guard x >= 0, x <= 0.4 else { return 0 }
        let p = x / 0.4
        return p < 0.5 ? p * 2 : (1 - p) * 2
    }
}

/// Wraps its children onto new lines (quick replies).
struct FlowLayout: Layout {
    var spacing: CGFloat = Spacing.sm

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let rows = arrange(proposal.width ?? .infinity, subviews)
        let width = rows.map(\.width).max() ?? 0
        let height = rows.map(\.height).reduce(0, +) + spacing * CGFloat(max(rows.count - 1, 0))
        return CGSize(width: width, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var y = bounds.minY
        for row in arrange(bounds.width, subviews) {
            var x = bounds.minX
            for i in row.items {
                let size = subviews[i].sizeThatFits(ProposedViewSize(width: bounds.width, height: nil))
                subviews[i].place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
                x += size.width + spacing
            }
            y += row.height + spacing
        }
    }

    private struct Row {
        var items: [Int] = []
        var width: CGFloat = 0
        var height: CGFloat = 0
    }

    private func arrange(_ maxWidth: CGFloat, _ subviews: Subviews) -> [Row] {
        var rows: [Row] = [Row()]
        for i in subviews.indices {
            let size = subviews[i].sizeThatFits(ProposedViewSize(width: maxWidth, height: nil))
            if !rows[rows.count - 1].items.isEmpty, rows[rows.count - 1].width + spacing + size.width > maxWidth {
                rows.append(Row())
            }
            var r = rows[rows.count - 1]
            r.width += (r.items.isEmpty ? 0 : spacing) + size.width
            r.height = max(r.height, size.height)
            r.items.append(i)
            rows[rows.count - 1] = r
        }
        return rows.filter { !$0.items.isEmpty }
    }
}

/// Primary (filled) or secondary (outlined) button used by cards and forms.
struct ChatButtonStyle: ButtonStyle {
    var primary: Bool = true
    var fullWidth: Bool = false
    @Environment(\.chat) private var chat
    @Environment(\.isEnabled) private var enabled

    func makeBody(configuration: Configuration) -> some View {
        let t = chat.theme
        configuration.label
            .font(.subheadline.weight(.semibold))
            .lineLimit(1)
            .padding(.horizontal, Spacing.md)
            .frame(maxWidth: fullWidth ? .infinity : nil, minHeight: minTouch)
            .foregroundStyle(primary ? t.onBrand : t.accentText)
            .background {
                let shape = RoundedRectangle(cornerRadius: Radius.sm, style: .continuous)
                if primary {
                    shape.fill(t.accent)
                } else {
                    shape.strokeBorder(t.palette.border, lineWidth: 1)
                }
            }
            .opacity(enabled ? (configuration.isPressed ? 0.75 : 1) : 0.5)
            .contentShape(Rectangle())
    }
}

/// Rounded text field look used by the forms.
struct ChatFieldStyle: ViewModifier {
    @Environment(\.chat) private var chat

    func body(content: Content) -> some View {
        content
            .font(.body)
            .foregroundStyle(chat.theme.palette.fg)
            .padding(.horizontal, Spacing.md)
            .padding(.vertical, Spacing.sm + 2)
            .frame(minHeight: minTouch)
            .background(chat.theme.palette.surface, in: RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Radius.md, style: .continuous).strokeBorder(chat.theme.palette.borderStrong, lineWidth: 1))
    }
}

extension View {
    func chatField() -> some View { modifier(ChatFieldStyle()) }
}
#endif
