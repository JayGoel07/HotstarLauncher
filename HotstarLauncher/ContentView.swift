import SwiftUI

struct ContentView: View {
    private let linkService = HotstarLinkService()
    @State private var showingOpenError = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    header

                    VStack(spacing: 12) {
                        ForEach(HotstarDestination.allCases) { destination in
                            DestinationButton(destination: destination) {
                                linkService.open(destination) { success in
                                    showingOpenError = !success
                                }
                            }
                        }
                    }

                    notice
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Hotstar Launcher")
            .navigationBarTitleDisplayMode(.inline)
        }
        .alert("Could not open Hotstar", isPresented: $showingOpenError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Check your internet connection and make sure the official Hotstar app or website is available.")
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Watch with the official app")
                .font(.title.bold())

            Text("This native launcher opens Hotstar's official pages. Sign in and play content in the official Hotstar app.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var notice: some View {
        Label(
            "No custom backend or API key is required. Hotstar's official app handles account access and authorized playback.",
            systemImage: "lock.shield.fill"
        )
        .font(.caption)
        .foregroundStyle(.secondary)
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct DestinationButton: View {
    let destination: HotstarDestination
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: destination.systemImage)
                    .font(.title3)
                    .frame(width: 28)

                Text(destination.title)
                    .font(.headline)

                Spacer()

                Image(systemName: "arrow.up.right")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
        .foregroundStyle(.primary)
    }
}

#Preview {
    ContentView()
}
