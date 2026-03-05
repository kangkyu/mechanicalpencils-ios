//
//  InfluencerDetailView.swift
//  mechanicalpencils
//

import SwiftUI

struct InfluencerDetailView: View {
    let influencerId: Int
    @StateObject private var viewModel = InfluencersViewModel()

    var body: some View {
        ScrollView {
            if let influencer = viewModel.currentInfluencer {
                VStack(spacing: 20) {
                    // Avatar
                    AsyncImage(url: URL(string: influencer.avatarUrl ?? "")) { phase in
                        switch phase {
                        case .empty:
                            Circle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(width: 96, height: 96)
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 96, height: 96)
                                .clipShape(Circle())
                        case .failure:
                            Image(systemName: "person.circle.fill")
                                .font(.system(size: 60))
                                .foregroundStyle(.gray)
                                .frame(width: 96, height: 96)
                        @unknown default:
                            EmptyView()
                        }
                    }

                    // Name and Platform
                    VStack(spacing: 8) {
                        Text(influencer.name)
                            .font(.custom("OpenSans-Bold", size: 28))
                            .multilineTextAlignment(.center)

                        if let platform = influencer.platform {
                            Text(platform)
                                .font(.custom("OpenSans-SemiBold", size: 20))
                                .foregroundStyle(.secondary)
                        }

                        if let handle = influencer.handle {
                            Text(handle)
                                .font(.custom("OpenSans-Regular", size: 15))
                                .foregroundStyle(.tertiary)
                        }
                    }

                    // Bio
                    if let bio = influencer.bio, !bio.isEmpty {
                        Text(bio)
                            .font(.custom("OpenSans-Regular", size: 17))
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                    }

                    // Items
                    if !influencer.items.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("\(influencer.items.count) Items")
                                .font(.custom("OpenSans-SemiBold", size: 17))
                                .padding(.horizontal)

                            ForEach(influencer.items) { item in
                                NavigationLink(destination: ItemDetailView(itemId: item.id, itemsViewModel: ItemsViewModel())) {
                                    ItemRowView(item: item)
                                }
                                .buttonStyle(.plain)
                                .padding(.horizontal)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    Spacer(minLength: 20)
                }
                .padding(.top)
            } else if viewModel.isLoading {
                ProgressView("Loading...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let errorMessage = viewModel.errorMessage {
                ContentUnavailableView(
                    "Error",
                    systemImage: "exclamationmark.triangle",
                    description: Text(errorMessage)
                )
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.fetchInfluencer(id: influencerId)
        }
    }
}
