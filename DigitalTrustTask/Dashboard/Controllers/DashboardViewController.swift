// MARK: - Dashboard View Controller

import UIKit
import Foundation

final class DashboardViewController: UIViewController {
    
    
    @IBOutlet weak var bgView: UIView!
    
    @IBOutlet weak var settingsBtn: UIButton!
    
    @IBOutlet weak var notificationBtn: UIButton!
    
    @IBOutlet weak var accountTypeView: UIView!
    @IBOutlet weak var statusView: UIView!
    
    @IBOutlet weak var personalInfoTableView: UITableView!
    
    @IBOutlet weak var bottomCardView: UIView!
    @IBOutlet weak var personalInfoView: UIView!
    
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var bgViewHeight: NSLayoutConstraint! // 1100
    @IBOutlet weak var tableViewHeight: NSLayoutConstraint!
    @IBOutlet weak var stackBgView: UIView!
    
    @IBOutlet weak var profileNameLabel: UILabel!
    @IBOutlet weak var profileMobileLabel: UILabel!
    @IBOutlet weak var accountTypeLabel: UILabel!
    @IBOutlet weak var profileStatusLabel: UILabel!
    
    // MARK: - ViewModel
    private var viewModel: DashboardViewModelProtocol = DashboardViewModel()

    // MARK: - UI Components

    // Quick Actions
    private var quickActionsCollectionView: UICollectionView!

    // QR Card
    private let qrCardView = QRCardView()

    // Personal Info Section
    private let personalInfoHeaderView: UIView = {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let personalInfoLabel: UILabel = {
        let lbl = UILabel()
        lbl.text      = "Personal Info"
        lbl.font      = UIFont.systemFont(ofSize: 17, weight: .bold)
        lbl.textColor = UIColor(hex: "#1A1A1A")
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    private let viewAllButton: UIButton = {
        let btn = UIButton(type: .system)
        let title = NSAttributedString(string: "View All  ›",
                                       attributes: [.font: UIFont.systemFont(ofSize: 13, weight: .medium)])
        btn.setAttributedTitle(title, for: .normal)
        btn.setTitleColor(UIColor(hex: "#1A1A1A"), for: .normal)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    // Loading
    private let activityIndicator: UIActivityIndicatorView = {
        let ai = UIActivityIndicatorView(style: .large)
        ai.color = UIColor(hex: "#8B6914")
        ai.hidesWhenStopped = true
        ai.translatesAutoresizingMaskIntoConstraints = false
        return ai
    }()

    // Bg View height
     let bgHeight = 1100
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        topView.layer.cornerRadius = 8
        topView.layer.shadowColor = UIColor.black.cgColor
        topView.layer.shadowOpacity = 0.1
        topView.layer.shadowOffset = CGSize(width: 0, height: 4)
        topView.layer.shadowRadius = 10
        
        stackBgView.layer.cornerRadius = 8
        stackBgView.layer.shadowColor = UIColor.black.cgColor
        stackBgView.layer.shadowOpacity = 0.1
        stackBgView.layer.shadowOffset = CGSize(width: 0, height: 4)
        stackBgView.layer.shadowRadius = 10
        
        personalInfoView.layer.cornerRadius = 8
        personalInfoView.layer.shadowColor = UIColor.black.cgColor
        personalInfoView.layer.shadowOpacity = 0.1
        personalInfoView.layer.shadowOffset = CGSize(width: 0, height: 4)
        personalInfoView.layer.shadowRadius = 10
        
        accountTypeView.layer.cornerRadius = 5
        accountTypeView.layer.borderWidth = 0.5
        accountTypeView.backgroundColor = UIColor.systemGray5
        accountTypeView.layer.borderColor = UIColor.lightGray.cgColor
        
        statusView.layer.cornerRadius = 5
        statusView.layer.borderWidth = 0.5
        statusView.layer.borderColor = UIColor.lightGray.cgColor
        
        personalInfoTableView.separatorStyle = .none
        personalInfoTableView.backgroundColor = .clear
        personalInfoTableView.showsVerticalScrollIndicator = false
        personalInfoTableView.translatesAutoresizingMaskIntoConstraints = false
        personalInfoTableView.isScrollEnabled             = false
                
        settingsBtn.setImage(UIImage(systemName: "gearshape.fill"), for: .normal)
        settingsBtn.tintColor          = UIColor(hex: "#555555")
        settingsBtn.backgroundColor    = .white
        settingsBtn.layer.cornerRadius = 10
        settingsBtn.layer.shadowColor  = UIColor.black.cgColor
        settingsBtn.layer.shadowOpacity = 0.08
        settingsBtn.layer.shadowRadius  = 4
        settingsBtn.layer.shadowOffset  = CGSize(width: 0, height: 1)
        settingsBtn.translatesAutoresizingMaskIntoConstraints = false
        
        notificationBtn.setImage(UIImage(systemName: "bell.fill"), for: .normal)
        notificationBtn.tintColor          = UIColor(hex: "#555555")
        notificationBtn.backgroundColor    = .white
        notificationBtn.layer.cornerRadius = 10
        notificationBtn.layer.shadowColor  = UIColor.black.cgColor
        notificationBtn.layer.shadowOpacity = 0.08
        notificationBtn.layer.shadowRadius  = 4
        notificationBtn.layer.shadowOffset  = CGSize(width: 0, height: 1)
        notificationBtn.translatesAutoresizingMaskIntoConstraints = false
        
        setupBackground()
        setupTableView()
        bindViewModel()
        viewModel.fetchDashboard()
                
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    // MARK: - Setup Background
    private func setupBackground() {
        let gradient = CAGradientLayer()
        gradient.colors = [
            UIColor(hex: "#F0EDE5").cgColor,
            UIColor(hex: "#E8F0E8").cgColor
        ]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint   = CGPoint(x: 1, y: 1)
        gradient.frame      = view.bounds
        view.layer.insertSublayer(gradient, at: 0)
        view.backgroundColor = UIColor(hex: "#F0EDE5")
    }

    // MARK: - Table View
    private func setupTableView() {
        personalInfoTableView.dataSource = self
        personalInfoTableView.delegate   = self
        let nibName1 = UINib(nibName: "PersonalInfoTVCell", bundle: nil)
        personalInfoTableView.register(nibName1, forCellReuseIdentifier: "PersonalInfoTVCell")
    }

    // MARK: - Loading
    private func setupLoadingIndicator() {
        view.addSubview(activityIndicator)
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    // MARK: - Bind ViewModel
    private func bindViewModel() {
        viewModel.onStateChanged = { [weak self] state in
            guard let self = self else { return }
            switch state {
            case .idle:
                break
            case .loading:
                self.activityIndicator.startAnimating()

            case .success:
                self.activityIndicator.stopAnimating()
                self.updateUI()

            case .failure(let message):
                self.activityIndicator.stopAnimating()
                self.showError(message)
            }
        }
    }

    // MARK: - Update UI
    private func updateUI() {
        
        if let profile = viewModel.userProfile {
            
            profileNameLabel.text = profile.name
            profileMobileLabel.text = "Mobile \(profile.mobile)"
            accountTypeLabel.text = profile.accountType
            profileStatusLabel.text = profile.status
            
        }

        personalInfoTableView.reloadData()

        // Update table height dynamically (no UI blocking)
        let rowCount  = viewModel.personalInfoItems.count
        let rowHeight = 125.0
        tableViewHeight.constant = CGFloat(rowCount) * rowHeight
        bgViewHeight.constant = CGFloat(bgHeight) + 30
        bgView.layoutIfNeeded()
    }

    // MARK: - Error
    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error",
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { [weak self] _ in
            self?.viewModel.fetchDashboard()
        })
        present(alert, animated: true)
    }
}

// MARK: - UITableView DataSource & Delegate
extension DashboardViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        viewModel.personalInfoItems.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = personalInfoTableView.dequeueReusableCell(withIdentifier: "PersonalInfoTVCell", for: indexPath) as! PersonalInfoTVCell
        cell.selectionStyle = .none
        cell.configure(with: viewModel.personalInfoItems[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        110
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        tableView.deselectRow(at: indexPath, animated: true)
        let item = viewModel.personalInfoItems[indexPath.row]
        print("Selected: \(item.category)")
    }
}
