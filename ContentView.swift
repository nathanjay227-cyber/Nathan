
import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var isBooting = true

    var body: some View {
        Group {
            if isBooting {
                bootScreen
            } else {
                mainInterface
            }
        }
        .preferredColorScheme(.dark)
        .task {
            try? await Task.sleep(for: .seconds(3))
            isBooting = false
        }
    }

    private var bootScreen: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 18) {
                Image(systemName: "flame.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(.red)

                Text("DOPAL")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text("Starting Dopal 2.0...")
                    .foregroundStyle(.gray)

                ProgressView()
                    .tint(.red)
            }
        }
    }

    private var mainInterface: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            TerminalView()
                .tabItem {
                    Label("Terminal", systemImage: "terminal.fill")
                }
                .tag(1)

            PackageManagerView()
                .tabItem {
                    Label("Packages", systemImage: "shippingbox.fill")
                }
                .tag(2)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(3)
        }
        .tint(.red)
    }
}

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 22) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("DOPAL 2.0")
                                .font(.largeTitle.bold())
                                .foregroundStyle(.white)

                            Text("Your device. Your experience.")
                                .foregroundStyle(.gray)
                        }

                        HStack(spacing: 12) {
                            Image(systemName: "checkmark.shield.fill")
                                .font(.title2)
                                .foregroundStyle(.green)

                            VStack(alignment: .leading) {
                                Text("System Status")
                                    .font(.headline)
                                    .foregroundStyle(.white)

                                Text("Simulation running")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                            }

                            Spacer()

                            Circle()
                                .fill(.green)
                                .frame(width: 9, height: 9)
                        }
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                        VStack(alignment: .leading, spacing: 10) {
                            Text("Quick Access")
                                .font(.title2.bold())
                                .foregroundStyle(.white)

                            Text("Explore the terminal, browse fictional packages, and customize your Dopal experience using the tabs below.")
                                .foregroundStyle(.gray)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.red.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                        Text("Dopal is a fictional system simulator. It does not modify iOS.")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                    .padding()
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    ContentView()
}
