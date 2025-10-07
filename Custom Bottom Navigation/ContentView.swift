import SwiftUI

struct ContentView: View {
    enum Tab { case home, settings, search }
    
    @State private var selected: Tab = .home
    @State private var isSearching = false
    @State private var query = ""
    @FocusState private var searchFocused: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: - MAIN VIEW CONTENT
            Group {
                switch selected {
                case .home:
                    Text("🏠 Home")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                case .settings:
                    Text("⚙️ Settings")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                case .search:
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Search")
                            .font(.largeTitle.bold())
                        if query.isEmpty {
                            Text("Type something to search…")
                                .foregroundColor(.secondary)
                        } else {
                            Text("Results for “\(query)”")
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            
            Divider()
            
            // MARK: - CUSTOM BOTTOM BAR
            HStack(spacing: 10) {
                
                // Home tab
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
                
                // Settings tab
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
                
                // MARK: - Search Section
                if isSearching {
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                        TextField("Search…", text: $query)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .focused($searchFocused)
                        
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
                    .padding(.vertical, 8)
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
                            searchFocused = false // Keyboard won’t open yet
                        }
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.primary)
                            .padding(10)
                            .background(
                                Circle()
                                    .fill(Color(.secondarySystemBackground))
                            )
                    }
                    .buttonStyle(.plain)
                    .transition(.move(edge: .trailing).combined(with: .opacity))
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemBackground))
        }
    }
    
    // MARK: - Reset Search State
    private func collapseSearch() {
        query = ""
        searchFocused = false
        isSearching = false
    }
}

// MARK: - TabButton Component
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
            .padding(.vertical, 4)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ContentView()
}
