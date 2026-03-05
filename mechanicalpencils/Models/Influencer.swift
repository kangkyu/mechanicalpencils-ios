//
//  Influencer.swift
//  mechanicalpencils
//

import Foundation

struct Influencer: Codable, Identifiable {
    let id: Int
    let name: String
    let platform: String?
    let handle: String?
    let avatarUrl: String?
    let itemsCount: Int

    enum CodingKeys: String, CodingKey {
        case id, name, platform, handle
        case avatarUrl = "avatar_url"
        case itemsCount = "items_count"
    }
}

struct InfluencerDetail: Codable, Identifiable {
    let id: Int
    let name: String
    let bio: String?
    let platform: String?
    let handle: String?
    let profileUrl: String?
    let followerCount: Int?
    let avatarUrl: String?
    let items: [Item]

    enum CodingKeys: String, CodingKey {
        case id, name, bio, platform, handle, items
        case profileUrl = "profile_url"
        case followerCount = "follower_count"
        case avatarUrl = "avatar_url"
    }
}

struct InfluencersResponse: Codable {
    let influencers: [Influencer]
}

struct InfluencerResponse: Codable {
    let influencer: InfluencerDetail
}
