// MARK: - Dashboard Models

import UIKit

// MARK: - User Profile
struct UserProfile: Codable {
    let id: String
    let name: String
    let mobile: String
    let accountType: String
    let status: String
    let profileImageURL: String?
}

// MARK: - Personal Info Item
struct PersonalInfoItem: Codable {
    let id: String
    let category: String
    let date: String
    let status: PersonalInfoStatus
    let iconName: String
}

enum PersonalInfoStatus: String, Codable {
    case active   = "Active"
    case pending  = "Pending"
    case inactive = "Inactive"
}

// MARK: - Dashboard Response
struct DashboardResponse: Codable {
    let userProfile: UserProfile
    let personalInfoItems: [PersonalInfoItem]
}

// MARK: - View State
enum ViewState<T> {
    case idle
    case loading
    case success(T)
    case failure(String)
}
