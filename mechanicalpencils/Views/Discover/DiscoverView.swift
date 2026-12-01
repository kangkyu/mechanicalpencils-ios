//
//  DiscoverView.swift
//  mechanicalpencils
//

import SwiftUI

struct DiscoverView: View {
    @StateObject private var groupsViewModel = GroupsViewModel()

    var body: some View {
        NavigationStack {
            List {
                if !groupsViewModel.groups.isEmpty {
                    Section("Groups") {
                        ForEach(groupsViewModel.groups) { group in
                            NavigationLink(value: group) {
                                GroupRowView(group: group)
                            }
                        }
                    }
                }
            }
            .listStyle(.plain)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Discover")
                        .font(.custom("OpenSans-Bold", size: 20))
                }
            }
            .navigationDestination(for: ItemGroup.self) { group in
                GroupDetailView(groupId: group.id, viewModel: groupsViewModel)
            }
            .refreshable {
                await groupsViewModel.fetchGroups()
            }
            .overlay {
                if groupsViewModel.isLoading && groupsViewModel.groups.isEmpty {
                    ProgressView("Loading...")
                } else if groupsViewModel.groups.isEmpty && !groupsViewModel.isLoading {
                    ContentUnavailableView(
                        "Nothing to Discover",
                        systemImage: "sparkle.magnifyingglass",
                        description: Text("Groups will appear here")
                    )
                }
            }
        }
        .task {
            await groupsViewModel.fetchGroups()
        }
    }
}
