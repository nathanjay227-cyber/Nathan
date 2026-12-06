
import SwiftUI

struct DopalPackage: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let version: String
    let icon: String
    var installed = false
}

struct PackageManagerView: View {
    @State private var packages = [
        DopalPackage(name: "Crimson UI", description: "Virtual system theme", version: "1.0.0", icon: "paintpalette.fill"),
        DopalPackage(name: "Dopal Terminal", description: "Virtual shell tools", version: "2.0.0", icon: "terminal.fill"),
        DopalPackage(name: "Icon Studio", description: "Simulated icon customization", version: "1.2.0", icon: "square.grid.2x2.fill"),
        DopalPackage(name: "Status Plus", description: "Dashboard widgets", version: "1.1.0", icon: "chart.bar.fill")
    ]

    @State private var searchText = ""

    var filteredPackages: [DopalPackage] {
        packages.filter {
            searchText.isEmpty ||
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.035, blue: 0.045)
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                Text("PACKAGES")
                    .font(.system(size: 27, weight: .black))
                    .foregroundStyle(.white)

                Text("DOPAL COMMUNITY REPOSITORY")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundStyle(.gray)

                TextField("Search packages", text: $searchText)
                    .padding()
                    .background(Color.white.opacity(0.07))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .tint(.red)

                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach($packages) { $package in
                            if searchText.isEmpty ||
                                package.name.localizedCaseInsensitiveContains(searchText) {
                                packageCard(package: $package)
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .preferredColorScheme(.dark)
    }

    private func packageCard(package: Binding<DopalPackage>) -> some View {
        HStack(spacing: 14) {
            Image(systemName: package.wrappedValue.icon)
                .font(.system(size: 25))
                .foregroundStyle(.red)
                .frame(width: 48, height: 48)
                .background(Color.red.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 5) {
                Text(package.wrappedValue.name)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(.white)

                Text(package.wrappedValue.description)
                    .font(.system(size: 11))
                    .foregroundStyle(.gray)

                Text("Version \(package.wrappedValue.version)")
                    .font(.system(size: 9, design: .monospaced))
                    .foregroundStyle(.gray)
            }

            Spacer()

            Button {
                package.wrappedValue.installed.toggle()
            } label: {
                Text(package.wrappedValue.installed ? "REMOVE" : "GET")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(package.wrappedValue.installed ? Color.gray : Color.red)
                    .clipShape(Capsule())
            }
        }
        .padding()
        .background(Color.white.opacity(0.055))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }
}
