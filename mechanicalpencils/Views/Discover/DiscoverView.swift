//
//  DiscoverView.swift
//  mechanicalpencils
//

import SwiftUI

struct DiscoverView: View {
    @StateObject private var influencersViewModel = InfluencersViewModel()
    @StateObject private var groupsViewModel = GroupsViewModel()

    var body: some View {
        NavigationStack {
            List {
                if !influencersViewModel.influencers.isEmpty {
                    Section("Influencers") {
                        ForEach(influencersViewModel.influencers) { influencer in
                            NavigationLink(destination: InfluencerDetailView(influencerId: influencer.id)) {
                                InfluencerRowView(influencer: influencer)
                            }
                        }
                    }
                }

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
                await influencersViewModel.fetchInfluencers()
                await groupsViewModel.fetchGroups()
            }
            .overlay {
                if influencersViewModel.isLoading && groupsViewModel.isLoading
                    && influencersViewModel.influencers.isEmpty && groupsViewModel.groups.isEmpty {
                    ProgressView("Loading...")
                } else if influencersViewModel.influencers.isEmpty && groupsViewModel.groups.isEmpty
                    && !influencersViewModel.isLoading && !groupsViewModel.isLoading {
                    ContentUnavailableView(
                        "Nothing to Discover",
                        systemImage: "sparkle.magnifyingglass",
                        description: Text("Influencers and groups will appear here")
                    )
                }
            }
        }
        .task {
            async let influencers: () = influencersViewModel.fetchInfluencers()
            async let groups: () = groupsViewModel.fetchGroups()
            _ = await (influencers, groups)
        }
    }
}
