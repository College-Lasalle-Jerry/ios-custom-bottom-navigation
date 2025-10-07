import SwiftUI

struct ContentView: View {
    enum Tab { case home, settings, search }
    
    @State private var selected: Tab = .home
    @State private var isSearching = false
    @State private var query = ""
    @FocusState private var searchFocused: Bool
    
    var body: some View {
        ZStack {
            // MAIN CONTENT
            Group {
                switch selected {
                case .home:
                    Text("🏠 Home")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(.systemBackground))
                case .settings:
                    Text("⚙️ Settings")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(.systemBackground))
                case .search:
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Search")
                            .font(.largeTitle.bold())
                        if query.isEmpty {
                            Text("Type something to search…").foregroundColor(.secondary)
                        } else {
                            Text("Results for “\(query)”").foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemBackground))
                }
            }
            .ignoresSafeArea(.keyboard, edges: .bottom)
            
            // FLOATING BOTTOM BAR
            VStack {
                Spacer()
                HStack(spacing: 12) {
                    // Home
                    TabButton(
                        title: "Home",
                        system: "house.fill",
                        active: selected == .home
                    ) {
                        withAnimation(.easeInOut) {
                            selected = .home
                            collapseSearch()
                        }
                    }
                    
                    // Settings
                    TabButton(
                        title: "Settings",
                        system: "gearshape.fill",
                        active: selected == .settings
                    ) {
                        withAnimation(.easeInOut) {
                            selected = .settings
                            collapseSearch()
                        }
                    }
                    
                    Spacer(minLength: 0)
                    
                    // Search (icon -> expands)
                    if isSearching {
                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                            TextField("Search…", text: $query)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                                .focused($searchFocused) // opens only when tapped
                            
                            Button {
                                withAnimation(.easeInOut) {
                                    collapseSearch()
                                    selected = .home
                                }
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 10)
                        .padding(.horizontal, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color(.secondarySystemBackground))
                        )
                        .frame(maxWidth: .infinity)
                        .transition(.move(edge: .trailing).combined(with: .opacity))
                    } else {
                        Button {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.9)) {
                                isSearching = true
                                selected = .search
                                searchFocused = false // don’t auto-open keyboard
                            }
                        } label: {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.primary)
                                .padding(10)
                                .background(
                                    Circle().fill(Color(.secondarySystemBackground))
                                )
                        }
                        .buttonStyle(.plain)
                        .transition(.move(edge: .trailing).combined(with: .opacity))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                // Floating style
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                .shadow(color: Color.black.opacity(0.12), radius: 20, x: 0, y: 8)
                // Lift above the home indicator
                .padding(.horizontal)
            }
            .padding(.top, 0)
        }
    }
    
    private func collapseSearch() {
        query = ""
        searchFocused = false
        isSearching = false
    }
    
    private func safeBottomInset() -> CGFloat {
        #if canImport(UIKit)
        return UIApplication.shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow }
            .first?.safeAreaInsets.bottom ?? 0
        #else
        return 0
        #endif
    }
}

// MARK: - Reusable Tab Button
private struct TabButton: View {
    let title: String
    let system: String
    let active: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: system)
                    .font(.system(size: 18, weight: .semibold))
                Text(title)
                    .font(.caption2.bold())
            }
            .foregroundStyle(active ? .blue : .secondary)
            .frame(width: 72)
            .padding(.vertical, 2)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ContentView()
}
