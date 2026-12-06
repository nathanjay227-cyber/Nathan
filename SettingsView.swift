
import SwiftUI

struct SettingsView: View {
    @AppStorage("dopalHaptics") private var haptics = true
    @AppStorage("dopalAnimations") private var animations = true

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.035, blue: 0.045)
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    Text("SETTINGS")
                        .font(.system(size: 28, weight: .black))
                        .foregroundStyle(.white)

                    Text("CUSTOMIZE YOUR DOPAL EXPERIENCE")
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundStyle(.gray)

                    settingsSection("PREFERENCES") {
                        Toggle("Haptic feedback", isOn: $haptics)
                        Toggle("Animations", isOn: $animations)
                    }

                    settingsSection("APPEARANCE") {
                        settingRow("Theme", value: "Crimson Dark")
                        settingRow("Accent color", value: "Red")
                    }

                    settingsSection("ABOUT") {
                        settingRow("App name", value: "Dopal")
                        settingRow("Version", value: "2.0.0")
                        settingRow("Build", value: "Simulator")
                    }

                    Text("DOPAL IS A SIMULATED ENVIRONMENT")
                        .font(.system(size: 9, design: .monospaced))
                        .foregroundStyle(.gray)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 20)
                }
                .padding()
            }
        }
        .preferredColorScheme(.dark)
        .tint(.red)
    }

    private func settingsSection<Content: View>(
        _ title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(.red)

            content()
        }
        .padding()
        .background(Color.white.opacity(0.055))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }

    private func settingRow(_ title: String, value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(.white)
            Spacer()
            Text(value).foregroundStyle(.gray)
        }
        .font(.system(size: 13))
    }
}
