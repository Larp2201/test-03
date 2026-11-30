import Foundation

struct EffectParam {
    let name: String
    let range: ClosedRange<Double>
    let defaultValue: Double
    let format: String
}

enum EffectCategory: String, CaseIterable {
    case motion = "Motion"
    case distort = "Distort"
    case blur = "Blur & Glow"
    case stylize = "Stylize"
    case colour = "Colour"
    case light = "Light & Shadow"

    var icon: String {
        switch self {
        case .motion: return "arrow.left.and.right"
        case .distort: return "water.waves"
        case .blur: return "drop"
        case .stylize: return "paintbrush"
        case .colour: return "paintpalette"
        case .light: return "sun.max"
        }
    }
}

enum EffectKind: String, Codable, CaseIterable {
    // Motion
    case oscillate, shake, skew, mirror, strobe
    // Distort
    case waveWarp, twirl, bulge, pinch, displacement, kaleidoscope, glitch, rgbSplit
    // Blur & glow
    case gaussianBlur, motionBlur, zoomBlur, glow, sharpen
    // Stylize
    case pixelate, halftone, posterize, crystallize, edges, comic, grain, vignette
    // Colour
    case blackWhite, invert, hueShift, colourize, fill
    // Light & shadow
    case dropShadow, outline

    var title: String {
        switch self {
        case .oscillate: return "Oscillate"
        case .shake: return "Shake"
        case .skew: return "Skew"
        case .mirror: return "Mirror"
        case .strobe: return "Strobe"
        case .waveWarp: return "Wave warp"
        case .twirl: return "Twirl"
        case .bulge: return "Bulge"
        case .pinch: return "Pinch"
        case .displacement: return "Turbulent displace"
        case .kaleidoscope: return "Kaleidoscope"
        case .glitch: return "Glitch"
        case .rgbSplit: return "RGB split"
        case .gaussianBlur: return "Blur"
        case .motionBlur: return "Directional blur"
        case .zoomBlur: return "Zoom blur"
        case .glow: return "Glow"
        case .sharpen: return "Sharpen"
        case .pixelate: return "Pixelate"
        case .halftone: return "Halftone"
        case .posterize: return "Posterize"
        case .crystallize: return "Crystallize"
        case .edges: return "Edges"
        case .comic: return "Comic"
        case .grain: return "Film grain"
        case .vignette: return "Vignette"
        case .blackWhite: return "Black & white"
        case .invert: return "Invert"
        case .hueShift: return "Hue shift"
        case .colourize: return "Colourize"
        case .fill: return "Fill colour"
        case .dropShadow: return "Drop shadow"
        case .outline: return "Outline"
        }
    }

    var category: EffectCategory {
        switch self {
        case .oscillate, .shake, .skew, .mirror, .strobe: return .motion
        case .waveWarp, .twirl, .bulge, .pinch, .displacement, .kaleidoscope, .glitch, .rgbSplit: return .distort
        case .gaussianBlur, .motionBlur, .zoomBlur, .glow, .sharpen: return .blur
        case .pixelate, .halftone, .posterize, .crystallize, .edges, .comic, .grain, .vignette: return .stylize
        case .blackWhite, .invert, .hueShift, .colourize, .fill: return .colour
        case .dropShadow, .outline: return .light
        }
    }

    var params: [EffectParam] {
        switch self {
        case .oscillate:
            return [
                EffectParam(name: "Move X", range: -800...800, defaultValue: 40, format: "%.0f"),
                EffectParam(name: "Move Y", range: -800...800, defaultValue: 0, format: "%.0f"),
                EffectParam(name: "Rotation", range: -180...180, defaultValue: 0, format: "%.0f°"),
                EffectParam(name: "Scale", range: 0...1, defaultValue: 0, format: "%.2f"),
                EffectParam(name: "Speed", range: 0...10, defaultValue: 1, format: "%.2f Hz"),
                EffectParam(name: "Phase", range: 0...360, defaultValue: 0, format: "%.0f°")
            ]
        case .shake:
            return [
                EffectParam(name: "Amount", range: 0...300, defaultValue: 20, format: "%.0f"),
                EffectParam(name: "Rotation", range: 0...45, defaultValue: 3, format: "%.0f°"),
                EffectParam(name: "Speed", range: 0...40, defaultValue: 8, format: "%.1f"),
                EffectParam(name: "Seed", range: 0...100, defaultValue: 1, format: "%.0f")
            ]
        case .skew:
            return [
                EffectParam(name: "Skew X", range: -70...70, defaultValue: 15, format: "%.0f°"),
                EffectParam(name: "Skew Y", range: -70...70, defaultValue: 0, format: "%.0f°")
            ]
        case .mirror:
            return [
                EffectParam(name: "Flip horizontal", range: 0...1, defaultValue: 1, format: "%.0f"),
                EffectParam(name: "Flip vertical", range: 0...1, defaultValue: 0, format: "%.0f")
            ]
        case .strobe:
            return [
                EffectParam(name: "Speed", range: 0.5...30, defaultValue: 6, format: "%.1f Hz"),
                EffectParam(name: "Off opacity", range: 0...1, defaultValue: 0, format: "%.2f")
            ]
        case .waveWarp:
            return [
                EffectParam(name: "Height", range: 0...300, defaultValue: 30, format: "%.0f"),
                EffectParam(name: "Width", range: 10...1500, defaultValue: 220, format: "%.0f"),
                EffectParam(name: "Speed", range: -10...10, defaultValue: 1, format: "%.2f"),
                EffectParam(name: "Direction", range: 0...360, defaultValue: 0, format: "%.0f°")
            ]
        case .twirl:
            return [
                EffectParam(name: "Angle", range: -1080...1080, defaultValue: 180, format: "%.0f°"),
                EffectParam(name: "Radius", range: 10...3000, defaultValue: 400, format: "%.0f"),
                EffectParam(name: "Centre X", range: -1500...1500, defaultValue: 0, format: "%.0f"),
                EffectParam(name: "Centre Y", range: -1500...1500, defaultValue: 0, format: "%.0f")
            ]
        case .bulge:
            return [
                EffectParam(name: "Amount", range: -1...1, defaultValue: 0.5, format: "%.2f"),
                EffectParam(name: "Radius", range: 10...3000, defaultValue: 400, format: "%.0f"),
                EffectParam(name: "Centre X", range: -1500...1500, defaultValue: 0, format: "%.0f"),
                EffectParam(name: "Centre Y", range: -1500...1500, defaultValue: 0, format: "%.0f")
            ]
        case .pinch:
            return [
                EffectParam(name: "Amount", range: 0...2, defaultValue: 0.5, format: "%.2f"),
                EffectParam(name: "Radius", range: 10...3000, defaultValue: 400, format: "%.0f"),
                EffectParam(name: "Centre X", range: -1500...1500, defaultValue: 0, format: "%.0f"),
                EffectParam(name: "Centre Y", range: -1500...1500, defaultValue: 0, format: "%.0f")
            ]
        case .displacement:
            return [
                EffectParam(name: "Amount", range: 0...400, defaultValue: 40, format: "%.0f"),
                EffectParam(name: "Size", range: 4...800, defaultValue: 120, format: "%.0f"),
                EffectParam(name: "Speed", range: 0...10, defaultValue: 1, format: "%.2f")
            ]
        case .kaleidoscope:
            return [
                EffectParam(name: "Segments", range: 2...24, defaultValue: 6, format: "%.0f"),
                EffectParam(name: "Angle", range: -180...180, defaultValue: 0, format: "%.0f°")
            ]
        case .glitch:
            return [
                EffectParam(name: "Amount", range: 0...300, defaultValue: 40, format: "%.0f"),
                EffectParam(name: "Slices", range: 2...80, defaultValue: 16, format: "%.0f"),
                EffectParam(name: "Speed", range: 0...30, defaultValue: 10, format: "%.1f"),
                EffectParam(name: "Colour split", range: 0...80, defaultValue: 8, format: "%.0f")
            ]
        case .rgbSplit:
            return [
                EffectParam(name: "Amount", range: 0...150, defaultValue: 12, format: "%.0f"),
                EffectParam(name: "Angle", range: 0...360, defaultValue: 0, format: "%.0f°")
            ]
        case .gaussianBlur:
            return [EffectParam(name: "Radius", range: 0...150, defaultValue: 12, format: "%.0f")]
        case .motionBlur:
            return [
                EffectParam(name: "Radius", range: 0...150, defaultValue: 25, format: "%.0f"),
                EffectParam(name: "Angle", range: 0...360, defaultValue: 0, format: "%.0f°")
            ]
        case .zoomBlur:
            return [EffectParam(name: "Amount", range: 0...150, defaultValue: 20, format: "%.0f")]
        case .glow:
            return [
                EffectParam(name: "Radius", range: 0...150, defaultValue: 25, format: "%.0f"),
                EffectParam(name: "Intensity", range: 0...4, defaultValue: 1, format: "%.2f")
            ]
        case .sharpen:
            return [EffectParam(name: "Sharpness", range: 0...3, defaultValue: 0.6, format: "%.2f")]
        case .pixelate:
            return [EffectParam(name: "Size", range: 2...300, defaultValue: 24, format: "%.0f")]
        case .halftone:
            return [
                EffectParam(name: "Dot size", range: 2...120, defaultValue: 12, format: "%.0f"),
                EffectParam(name: "Angle", range: 0...180, defaultValue: 0, format: "%.0f°")
            ]
        case .posterize:
            return [EffectParam(name: "Levels", range: 2...30, defaultValue: 6, format: "%.0f")]
        case .crystallize:
            return [EffectParam(name: "Size", range: 2...300, defaultValue: 30, format: "%.0f")]
        case .edges:
            return [EffectParam(name: "Intensity", range: 0...20, defaultValue: 3, format: "%.1f")]
        case .comic:
            return []
        case .grain:
            return [
                EffectParam(name: "Amount", range: 0...1, defaultValue: 0.3, format: "%.2f"),
                EffectParam(name: "Size", range: 1...10, defaultValue: 2, format: "%.1f")
            ]
        case .vignette:
            return [
                EffectParam(name: "Intensity", range: 0...3, defaultValue: 1, format: "%.2f"),
                EffectParam(name: "Radius", range: 0...3, defaultValue: 1, format: "%.2f")
            ]
        case .blackWhite:
            return [
                EffectParam(name: "Amount", range: 0...1, defaultValue: 1, format: "%.2f"),
                EffectParam(name: "Contrast", range: 0.5...2, defaultValue: 1.1, format: "%.2f")
            ]
        case .invert:
            return [EffectParam(name: "Amount", range: 0...1, defaultValue: 1, format: "%.2f")]
        case .hueShift:
            return [EffectParam(name: "Hue", range: -180...180, defaultValue: 90, format: "%.0f°")]
        case .colourize:
            return [
                EffectParam(name: "Hue", range: 0...360, defaultValue: 30, format: "%.0f°"),
                EffectParam(name: "Intensity", range: 0...1, defaultValue: 1, format: "%.2f")
            ]
        case .fill:
            return [
                EffectParam(name: "Hue", range: 0...360, defaultValue: 20, format: "%.0f°"),
                EffectParam(name: "Saturation", range: 0...1, defaultValue: 0.8, format: "%.2f"),
                EffectParam(name: "Brightness", range: 0...1, defaultValue: 1, format: "%.2f"),
                EffectParam(name: "Amount", range: 0...1, defaultValue: 1, format: "%.2f")
            ]
        case .dropShadow:
            return [
                EffectParam(name: "Distance", range: 0...300, defaultValue: 20, format: "%.0f"),
                EffectParam(name: "Angle", range: 0...360, defaultValue: 45, format: "%.0f°"),
                EffectParam(name: "Blur", range: 0...100, defaultValue: 15, format: "%.0f"),
                EffectParam(name: "Opacity", range: 0...1, defaultValue: 0.6, format: "%.2f")
            ]
        case .outline:
            return [
                EffectParam(name: "Width", range: 0...60, defaultValue: 8, format: "%.0f"),
                EffectParam(name: "Hue", range: 0...360, defaultValue: 0, format: "%.0f°"),
                EffectParam(name: "Saturation", range: 0...1, defaultValue: 0, format: "%.2f"),
                EffectParam(name: "Brightness", range: 0...1, defaultValue: 1, format: "%.2f")
            ]
        }
    }
}

struct Effect: Identifiable, Codable, Equatable {
    var id = UUID()
    var kind: EffectKind
    var enabled = true
    var params: [AnimProp]

    enum CodingKeys: String, CodingKey { case id, kind, enabled, params }
}

extension Effect {
    init(kind: EffectKind) {
        self.kind = kind
        self.params = kind.params.map { AnimProp($0.defaultValue) }
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = c.value(.id, UUID())
        kind = try c.decode(EffectKind.self, forKey: .kind)
        enabled = c.value(.enabled, true)
        var loaded = c.value(.params, [AnimProp]())
        let schema = kind.params
        if loaded.count < schema.count {
            loaded += schema[loaded.count...].map { AnimProp($0.defaultValue) }
        }
        params = loaded
    }

    func value(_ index: Int, at t: Double) -> Double {
        if index < params.count { return params[index].at(t) }
        let schema = kind.params
        return index < schema.count ? schema[index].defaultValue : 0
    }
}
