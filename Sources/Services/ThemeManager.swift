import SwiftUI

class ThemeManager: ObservableObject {
    @Published var currentTheme: AppTheme {
        didSet {
            saveTheme()
        }
    }

    init() {
        self.currentTheme = .dark
    }

    var colors: AppColors {
        switch currentTheme {
        case .dark:
            return AppColors.dark
        case .light:
            return AppColors.light
        }
    }

    private func saveTheme() {
        if let data = try? JSONEncoder().encode(currentTheme) {
            UserDefaults.standard.set(data, forKey: "app_theme")
        }
    }

    func toggle() {
        currentTheme = currentTheme == .dark ? .light : .dark
    }
}

struct AppColors {
    let background: Color
    let secondaryBackground: Color
    let primary: Color
    let secondary: Color
    let accent: Color
    let textPrimary: Color
    let textSecondary: Color

    static let dark = AppColors(
        background: Color(hex: "0D0B1E"),
        secondaryBackground: Color(hex: "1A1730"),
        primary: Color(hex: "9B5DE5"),
        secondary: Color(hex: "F15BB5"),
        accent: Color(hex: "FEE440"),
        textPrimary: .white,
        textSecondary: Color(hex: "A0A0C0")
    )

    static let light = AppColors(
        background: Color(hex: "FFF5F7"),
        secondaryBackground: Color(hex: "FFE4EC"),
        primary: Color(hex: "9B5DE5"),
        secondary: Color(hex: "F15BB5"),
        accent: Color(hex: "00BBF9"),
        textPrimary: Color(hex: "2D2A4A"),
        textSecondary: Color(hex: "8B8AA8")
    )
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}