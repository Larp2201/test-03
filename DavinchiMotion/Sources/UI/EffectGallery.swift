import SwiftUI
import CoreImage

/// Renders a small example picture for every effect, once, in the background.
final class EffectThumbnails: ObservableObject {
    static let shared = EffectThumbnails()
    static let side: CGFloat = 240

    @Published private(set) var images: [EffectKind: UIImage] = [:]
    private var started = false

    func load() {
        guard !started else { return }
        started = true
        DispatchQueue.global(qos: .userInitiated).async {
            let rendered = EffectThumbnails.renderAll()
            DispatchQueue.main.async {
                self.images = rendered
            }
        }
    }

    private static func renderAll() -> [EffectKind: UIImage] {
        let context = CIContext(options: [.cacheIntermediates: false])
        let box = CGRect(x: 0, y: 0, width: side, height: side)
        guard let scene = sceneImage(), let subject = subjectImage() else { return [:] }
        let backdrop = CIImage(color: CIColor(red: 0.16, green: 0.17, blue: 0.21)).cropped(to: box)
        var result: [EffectKind: UIImage] = [:]
        for kind in EffectKind.allCases where kind.category != .motion {
            let useSubject = kind.category == .light || kind == .glow
            var motion = Motion()
            let effect = Effect(kind: kind)
            let source = useSubject ? subject : scene
            let out = EffectRenderer.apply(effect, to: source, box: box, time: 0.4, motion: &motion)
                .cropped(to: box)
                .composited(over: backdrop)
            if let cg = context.createCGImage(out, from: box) {
                result[kind] = UIImage(cgImage: cg)
            }
        }
        return result
    }

    private static func format(opaque: Bool) -> UIGraphicsImageRendererFormat {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = opaque
        return format
    }

    /// A little sunset: sky, sun, two mountains.
    private static func sceneImage() -> CIImage? {
        let size = CGSize(width: side, height: side)
        let picture = UIGraphicsImageRenderer(size: size, format: format(opaque: true)).image { ctx in
            let cg = ctx.cgContext
            let colors = [
                UIColor(red: 0.99, green: 0.58, blue: 0.26, alpha: 1).cgColor,
                UIColor(red: 0.42, green: 0.2, blue: 0.62, alpha: 1).cgColor
            ] as CFArray
            if let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 1]) {
                cg.drawLinearGradient(gradient, start: CGPoint(x: 0, y: size.height), end: .zero, options: [])
            }
            UIColor(red: 1, green: 0.9, blue: 0.45, alpha: 1).setFill()
            UIBezierPath(ovalIn: CGRect(x: 126, y: 52, width: 68, height: 68)).fill()

            UIColor(red: 0.27, green: 0.16, blue: 0.42, alpha: 1).setFill()
            let back = UIBezierPath()
            back.move(to: CGPoint(x: 0, y: 200))
            back.addLine(to: CGPoint(x: 72, y: 104))
            back.addLine(to: CGPoint(x: 160, y: 200))
            back.close()
            back.fill()

            UIColor(red: 0.13, green: 0.08, blue: 0.22, alpha: 1).setFill()
            let front = UIBezierPath()
            front.move(to: CGPoint(x: 70, y: 210))
            front.addLine(to: CGPoint(x: 170, y: 120))
            front.addLine(to: CGPoint(x: 260, y: 210))
            front.close()
            front.fill()

            UIColor(red: 0.08, green: 0.05, blue: 0.13, alpha: 1).setFill()
            UIBezierPath(rect: CGRect(x: 0, y: 196, width: size.width, height: 44)).fill()
        }
        return picture.cgImage.map { CIImage(cgImage: $0) }
    }

    /// A white star with transparency around it, for shadow, outline and glow.
    private static func subjectImage() -> CIImage? {
        let size = CGSize(width: side, height: side)
        let picture = UIGraphicsImageRenderer(size: size, format: format(opaque: false)).image { _ in
            let path = UIBezierPath()
            let centre = CGPoint(x: size.width / 2, y: size.height / 2)
            for i in 0..<10 {
                let angle = -Double.pi / 2 + Double(i) * Double.pi / 5
                let r: Double = i % 2 == 0 ? 78 : 34
                let point = CGPoint(x: centre.x + CGFloat(cos(angle) * r), y: centre.y + CGFloat(sin(angle) * r))
                if i == 0 { path.move(to: point) } else { path.addLine(to: point) }
            }
            path.close()
            UIColor.white.setFill()
            path.fill()
        }
        return picture.cgImage.map { CIImage(cgImage: $0) }
    }
}

/// Moving effects get a small animated symbol instead of a picture.
struct MotionEffectPreview: View {
    let kind: EffectKind

    var body: some View {
        TimelineView(.animation) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            ZStack {
                Color.white
                symbol(t)
            }
        }
    }

    @ViewBuilder
    private func symbol(_ t: Double) -> some View {
        switch kind {
        case .oscillate:
            Circle()
                .fill(Theme.accent)
                .frame(width: 24, height: 24)
                .offset(x: cos(t * 3) * 24, y: sin(t * 3) * 24)
        case .shake:
            RoundedRectangle(cornerRadius: 6)
                .fill(Theme.accent)
                .frame(width: 34, height: 34)
                .rotationEffect(.degrees(EffectRenderer.noise(t * 10, 42) * 12))
                .offset(x: EffectRenderer.noise(t * 10, 1) * 8, y: EffectRenderer.noise(t * 10, 18) * 8)
        case .skew:
            RoundedRectangle(cornerRadius: 4)
                .fill(Theme.accent)
                .frame(width: 40, height: 40)
                .transformEffect(CGAffineTransform(a: 1, b: 0, c: CGFloat(tan(sin(t * 2) * 0.55)), d: 1, tx: 0, ty: 0))
        case .mirror:
            Image(systemName: "hand.point.right.fill")
                .font(.system(size: 34))
                .foregroundColor(Theme.accent)
                .scaleEffect(x: sin(t * 2) >= 0 ? 1 : -1, y: 1)
        case .strobe:
            Circle()
                .fill(Theme.accent)
                .frame(width: 40, height: 40)
                .opacity(sin(t * 12) >= 0 ? 1 : 0.08)
        default:
            EmptyView()
        }
    }
}

struct EffectThumb: View {
    let kind: EffectKind
    @ObservedObject private var thumbnails = EffectThumbnails.shared

    var body: some View {
        ZStack {
            if kind.category == .motion {
                MotionEffectPreview(kind: kind)
            } else if let image = thumbnails.images[kind] {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Theme.raised
                ProgressView()
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .onAppear { thumbnails.load() }
    }
}

/// The "Add effect" sheet: every effect as a picture you can tap.
struct EffectPicker: View {
    let onPick: (EffectKind) -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    ForEach(EffectCategory.allCases, id: \.self) { category in
                        VStack(alignment: .leading, spacing: 12) {
                            Label(category.rawValue, systemImage: category.icon)
                                .font(.headline)
                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100), spacing: 12)], spacing: 16) {
                                ForEach(EffectKind.allCases.filter { $0.category == category }, id: \.self) { kind in
                                    Button { onPick(kind) } label: {
                                        VStack(spacing: 7) {
                                            EffectThumb(kind: kind)
                                                .frame(maxWidth: .infinity)
                                                .frame(height: 100)
                                            Text(kind.title)
                                                .font(.caption.weight(.semibold))
                                                .foregroundColor(.white)
                                                .lineLimit(1)
                                        }
                                    }
                                    .buttonStyle(PressableStyle())
                                }
                            }
                        }
                    }
                }
                .padding(16)
            }
            .background(Theme.background.ignoresSafeArea())
            .navigationTitle("Effects")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
        .presentationDetents([.large])
    }
}
