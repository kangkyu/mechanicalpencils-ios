//
//  InfluencersViewModel.swift
//  mechanicalpencils
//

import Foundation
import Combine

@MainActor
class InfluencersViewModel: ObservableObject {
    @Published var influencers: [Influencer] = []
    @Published var currentInfluencer: InfluencerDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiClient = APIClient.shared

    func fetchInfluencers() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        do {
            let response = try await apiClient.fetchInfluencers()
            influencers = response.influencers
        } catch let error as APIError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func fetchInfluencer(id: Int) async {
        isLoading = true
        errorMessage = nil

        do {
            let response = try await apiClient.fetchInfluencer(id: id)
            currentInfluencer = response.influencer
        } catch let error as APIError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
