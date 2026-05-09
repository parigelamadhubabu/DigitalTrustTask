// MARK: - Mock Dashboard Service

import Foundation

// MARK: - Service Protocol (SOLID - Dependency Inversion)
protocol DashboardServiceProtocol {
    func fetchDashboard(completion: @escaping (Result<DashboardResponse, Error>) -> Void)
}

// MARK: - Mock Error
enum MockServiceError: LocalizedError {
    case decodingFailed
    var errorDescription: String? { "Failed to decode mock data." }
}

// MARK: - Mock Service
final class MockDashboardService: DashboardServiceProtocol {

    func fetchDashboard(completion: @escaping (Result<DashboardResponse, Error>) -> Void) {
        // Simulate network delay
        DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 1.2) {
            let json: [String: Any] = [
                "userProfile": [
                    "id": "usr_001",
                    "name": "P Mighty Evangeline",
                    "mobile": "9876543210",
                    "accountType": "Account Type",
                    "status": "Active",
                    "profileImageURL": ""
                ],
                "quickActions": [
                    ["id": "qa1", "label": "Label-1", "iconName": "doc.text.fill",       "actionType": "label1"],
                    ["id": "qa2", "label": "Label-2", "iconName": "qrcode.viewfinder",    "actionType": "label2"],
                    ["id": "qa3", "label": "Label-3", "iconName": "signature",            "actionType": "label3"]
                ],
                "qrCard": [
                    "qrData": "DASHBOARD_QR_CODE_DATA_001",
                    "backgroundTheme": "passport"
                ],
                "personalInfoItems": [
                    ["id": "pi1", "category": "Work",    "date": "Date 12 Jul, 2025", "status": "Active",  "iconName": "person.text.rectangle"],
                    ["id": "pi2", "category": "Home",    "date": "Date 05 Mar, 2025", "status": "Pending", "iconName": "house.fill"],
                    ["id": "pi3", "category": "Finance", "date": "Date 20 Jan, 2025", "status": "Active",  "iconName": "creditcard.fill"]
                ]
            ]

            do {
                let data    = try JSONSerialization.data(withJSONObject: json)
                let decoded = try JSONDecoder().decode(DashboardResponse.self, from: data)
                DispatchQueue.main.async { completion(.success(decoded)) }
            } catch {
                DispatchQueue.main.async { completion(.failure(MockServiceError.decodingFailed)) }
            }
        }
    }
}
