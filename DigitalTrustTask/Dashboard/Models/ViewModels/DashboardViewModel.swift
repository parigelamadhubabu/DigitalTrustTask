// MARK: - Dashboard ViewModel (MVVM)

import Foundation

// MARK: - ViewModel Protocol
protocol DashboardViewModelProtocol: AnyObject {
    var onStateChanged:      ((ViewState<DashboardResponse>) -> Void)? { get set }
    var userProfile:         UserProfile?         { get }
    var personalInfoItems:   [PersonalInfoItem]    { get }
    func fetchDashboard()
    func statusColor(for status: PersonalInfoStatus) -> String
    func statusColor(for status: String) -> String
}

// MARK: - Dashboard ViewModel
final class DashboardViewModel: DashboardViewModelProtocol {

    // MARK: - Callback
    var onStateChanged: ((ViewState<DashboardResponse>) -> Void)?

    // MARK: - Public Data
    private(set) var userProfile:       UserProfile?      = nil
   
    private(set) var personalInfoItems: [PersonalInfoItem] = []

    // MARK: - Private
    private let service: DashboardServiceProtocol

    // MARK: - Init (Dependency Injection)
    init(service: DashboardServiceProtocol = MockDashboardService()) {
        self.service = service
    }

    // MARK: - Fetch
    func fetchDashboard() {
        onStateChanged?(.loading)

        service.fetchDashboard { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let response):
                self.userProfile       = response.userProfile
                self.personalInfoItems = response.personalInfoItems
                self.onStateChanged?(.success(response))

            case .failure(let error):
                self.onStateChanged?(.failure(error.localizedDescription))
            }
        }
    }

    // MARK: - Helpers
    func statusColor(for status: PersonalInfoStatus) -> String {
        switch status {
        case .active:   return "#4CAF50"
        case .pending:  return "#2196F3"
        case .inactive: return "#9E9E9E"
        }
    }

    func statusColor(for status: String) -> String {
        switch status.lowercased() {
        case "active":   return "#4CAF50"
        case "pending":  return "#2196F3"
        default:         return "#9E9E9E"
        }
    }
}
