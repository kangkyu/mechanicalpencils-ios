//
//  InfluencersListView.swift
//  mechanicalpencils
//

import SwiftUI

struct InfluencersListView: View {
    @StateObject private var viewModel = InfluencersViewModel()

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.influencers) { influencer in
                    NavigationLink(destination: InfluencerDetailView(influencerId: influencer.id)) {
                        InfluencerRowView(influencer: influencer)
                    }
                }
            }
            .listStyle(.plain)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Influencers")
                        .font(.custom("OpenSans-Bold", size: 20))
                }
            }
            .refreshable {
                await viewModel.fetchInfluencers()
            }
            .overlay {
                if viewModel.isLoading && viewModel.influencers.isEmpty {
                    ProgressView("Loading...")
                } else if viewModel.influencers.isEmpty && !viewModel.isLoading {
                    ContentUnavailableView(
                        "No Influencers",
                        systemImage: "person.2.slash",
                        description: Text("No influencers found")
                    )
                }
            }
            .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("OK") {
                    viewModel.errorMessage = nil
                }
            } message: {
                if let error = viewModel.errorMessage {
                    Text(error)
                }
            }
        }
        .task {
            await viewModel.fetchInfluencers()
        }
    }
}

struct InfluencerRowView: View {
    let influencer: Influencer

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: influencer.avatarUrl ?? "")) { phase in
                switch phase {
                case .empty:
                    Circle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 48, height: 48)
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 48, height: 48)
                        .clipShape(Circle())
                case .failure:
                    Image(systemName: "person.circle.fill")
                        .font(.title)
                        .foregroundStyle(.gray)
                        .frame(width: 48, height: 48)
                @unknown default:
                    EmptyView()
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(influencer.name)
                    .font(.custom("OpenSans-SemiBold", size: 17))
                    .lineLimit(1)

                if let platform = influencer.platform {
                    Text(platform)
                        .font(.custom("OpenSans-Regular", size: 15))
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            Text("\(influencer.itemsCount) items")
                .font(.custom("OpenSans-Regular", size: 13))
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
