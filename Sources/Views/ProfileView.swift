import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @StateObject private var userProfile = UserProfileManager()

    @State private var showingZodiacPicker = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    profileHeader

                    // Subscription Card
                    subscriptionCard

                    // Settings
                    settingsSection

                    // About
                    aboutSection
                }
                .padding()
            }
            .background(themeManager.colors.background)
            .navigationTitle("Profile")
        }
        .sheet(isPresented: $showingZodiacPicker) {
            ZodiacPickerSheet(selectedSign: $userProfile.zodiacSign, isPresented: $showingZodiacPicker)
        }
    }

    private var profileHeader: some View {
        VStack(spacing: 16) {
            // Avatar
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [themeManager.colors.primary, themeManager.colors.secondary],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 80, height: 80)

                Text(userProfile.zodiacSign.symbol)
                    .font(.system(size: 36))
                    .foregroundColor(.white)
            }

            VStack(spacing: 4) {
                Text("Cosmic Traveler")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(themeManager.colors.textPrimary)

                Button(action: { showingZodiacPicker = true }) {
                    HStack {
                        Text(userProfile.zodiacSign.name)
                        Image(systemName: "chevron.right")
                    }
                    .font(.subheadline)
                    .foregroundColor(themeManager.colors.primary)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(themeManager.colors.secondaryBackground)
        .cornerRadius(20)
    }

    private var subscriptionCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "crown.fill")
                    .foregroundColor(themeManager.colors.accent)
                Text("Premium")
                    .font(.headline)
                    .foregroundColor(themeManager.colors.textPrimary)
            }

            Text("Unlock unlimited cosmic cards, AI personalization, and export features")
                .font(.caption)
                .foregroundColor(themeManager.colors.textSecondary)

            Button(action: { }) {
                Text("Upgrade - $4.99/month")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [themeManager.colors.primary, themeManager.colors.secondary],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
        }
        .padding()
        .background(themeManager.colors.secondaryBackground)
        .cornerRadius(16)
    }

    private var settingsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Settings")
                .font(.headline)
                .foregroundColor(themeManager.colors.textPrimary)

            VStack(spacing: 0) {
                // Theme Toggle
                SettingsRow(
                    icon: themeManager.currentTheme == .dark ? "moon.fill" : "sun.max.fill",
                    title: "Dark Mode",
                    trailing: {
                        Toggle("", isOn: Binding(
                            get: { themeManager.currentTheme == .dark },
                            set: { _ in themeManager.toggle() }
                        ))
                        .labelsHidden()
                    }
                )

                Divider()
                    .padding(.leading, 56)

                // Notifications
                SettingsRow(
                    icon: "bell.fill",
                    title: "Daily Reminder",
                    trailing: {
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(themeManager.colors.textSecondary)
                    }
                )

                Divider()
                    .padding(.leading, 56)

                // Data Export
                SettingsRow(
                    icon: "square.and.arrow.up",
                    title: "Export Data",
                    trailing: {
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(themeManager.colors.textSecondary)
                    }
                )
            }
            .background(themeManager.colors.secondaryBackground)
            .cornerRadius(12)
        }
    }

    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("About")
                .font(.headline)
                .foregroundColor(themeManager.colors.textPrimary)

            VStack(spacing: 0) {
                SettingsRow(
                    icon: "doc.text",
                    title: "Privacy Policy",
                    trailing: {
                        Image(systemName: "arrow.up.right")
                            .font(.caption)
                            .foregroundColor(themeManager.colors.textSecondary)
                    }
                )

                Divider()
                    .padding(.leading, 56)

                SettingsRow(
                    icon: "star",
                    title: "Rate App",
                    trailing: {
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(themeManager.colors.textSecondary)
                    }
                )

                Divider()
                    .padding(.leading, 56)

                SettingsRow(
                    icon: "envelope",
                    title: "Contact",
                    trailing: {
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(themeManager.colors.textSecondary)
                    }
                )
            }
            .background(themeManager.colors.secondaryBackground)
            .cornerRadius(12)

            Text("LunarGo v1.0.0")
                .font(.caption)
                .foregroundColor(themeManager.colors.textSecondary)
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, 8)
        }
    }
}

struct SettingsRow<Trailing: View>: View {
    @EnvironmentObject var themeManager: ThemeManager
    let icon: String
    let title: String
    @ViewBuilder let trailing: () -> Trailing

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.body)
                .foregroundColor(themeManager.colors.primary)
                .frame(width: 24)

            Text(title)
                .font(.body)
                .foregroundColor(themeManager.colors.textPrimary)

            Spacer()

            trailing()
        }
        .padding()
    }
}

struct ZodiacPickerSheet: View {
    @EnvironmentObject var themeManager: ThemeManager
    @Binding var selectedSign: ZodiacSign
    @Binding var isPresented: Bool

    var body: some View {
        NavigationStack {
            List {
                ForEach(ZodiacSign.allCases, id: \.rawValue) { sign in
                    Button(action: {
                        selectedSign = sign
                        isPresented = false
                    }) {
                        HStack {
                            Text(sign.symbol)
                                .font(.title2)
                                .frame(width: 40)

                            VStack(alignment: .leading) {
                                Text(sign.name)
                                    .font(.headline)
                                    .foregroundColor(themeManager.colors.textPrimary)
                                Text(sign.element)
                                    .font(.caption)
                                    .foregroundColor(themeManager.colors.textSecondary)
                            }

                            Spacer()

                            if selectedSign == sign {
                                Image(systemName: "checkmark")
                                    .foregroundColor(themeManager.colors.primary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Select Your Sign")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { isPresented = false }
                }
            }
        }
    }
}

class UserProfileManager: ObservableObject {
    @Published var zodiacSign: ZodiacSign {
        didSet { save() }
    }

    init() {
        if let data = UserDefaults.standard.data(forKey: "user_profile"),
           let profile = try? JSONDecoder().decode(UserProfileData.self, from: data) {
            self.zodiacSign = profile.zodiacSign
        } else {
            self.zodiacSign = .leo
        }
    }

    private func save() {
        let profile = UserProfileData(zodiacSign: zodiacSign)
        if let data = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(data, forKey: "user_profile")
        }
    }
}

private struct UserProfileData: Codable {
    var zodiacSign: ZodiacSign
}

#Preview {
    ProfileView()
        .environmentObject(ThemeManager())
}