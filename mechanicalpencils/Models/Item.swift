//
//  Item.swift
//  mechanicalpencils
//

import Foundation

struct Item: Codable, Identifiable, Hashable {
    let id: Int
    let title: String
    let maker: String?
    let modelNumber: String?
    let influencers: [String]?
    let imageUrl: String?
    let owned: Bool?

    enum CodingKeys: String, CodingKey {
        case id, title, maker, influencers, owned
        case modelNumber = "model_number"
        case imageUrl = "image_url"
    }
}

struct ItemDetail: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String?
    let maker: Maker?
    let modelNumber: String?
    let category: String?
    let size: String?
    let color: String?
    let limitedEdition: String?
    let amazonUrl: String?
    let officialUrl: String?
    let jetpensUrl: String?
    let blickUrl: String?
    let influencers: [ItemInfluencer]
    let imageUrl: String?
    let thumbnailUrl: String?
    let owned: Bool
    let hasProof: Bool
    let ownershipId: Int?
    let proofs: [ItemProof]?
    let ownersCount: Int?
    let createdAt: String?
    let updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id, title, description, maker, owned, proofs, category, size, color, influencers
        case modelNumber = "model_number"
        case limitedEdition = "limited_edition"
        case amazonUrl = "amazon_url"
        case officialUrl = "official_url"
        case jetpensUrl = "jetpens_url"
        case blickUrl = "blick_url"
        case imageUrl = "image_url"
        case thumbnailUrl = "thumbnail_url"
        case hasProof = "has_proof"
        case ownershipId = "ownership_id"
        case ownersCount = "owners_count"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

struct ItemInfluencer: Codable, Identifiable {
    let id: Int
    let name: String
    let platform: String?
    let handle: String?
}

struct ItemProof: Codable, Identifiable, Hashable {
    let id: Int
    let userId: Int
    let userEmail: String
    let proofUrl: String
    let createdAt: String?

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case userEmail = "user_email"
        case proofUrl = "proof_url"
        case createdAt = "created_at"
    }
}

struct ItemsResponse: Codable {
    let items: [Item]
    let pagination: Pagination
}

struct ItemResponse: Codable {
    let item: ItemDetail
    let message: String?
}

struct Pagination: Codable {
    let currentPage: Int
    let totalPages: Int
    let totalCount: Int
    let perPage: Int

    enum CodingKeys: String, CodingKey {
        case currentPage = "current_page"
        case totalPages = "total_pages"
        case totalCount = "total_count"
        case perPage = "per_page"
    }
}
