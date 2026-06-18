//
//  ViewController.swift
//  MobileKeyboard
//
//  A simple screen that explains how to enable the custom keyboard and
//  provides a text field to try it out.
//

import UIKit

class ViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "MobileKeyboard"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private let instructionsLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 16)
        label.text = """
        키보드를 활성화하려면:

        1. 설정 앱을 엽니다.
        2. 일반 → 키보드 → 키보드 → 새로운 키보드 추가
        3. "MobileKeyboard"를 선택합니다.
        4. 아무 앱에서나 지구본(🌐) 키를 길게 눌러 전환합니다.

        아래 입력란에서 바로 시험해 보세요.
        """
        return label
    }()

    private let openSettingsButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "설정 열기"
        config.cornerStyle = .large
        let button = UIButton(configuration: config)
        return button
    }()

    private let tryTextField: UITextField = {
        let field = UITextField()
        field.placeholder = "여기에서 키보드를 시험해 보세요"
        field.borderStyle = .roundedRect
        field.font = .systemFont(ofSize: 18)
        return field
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "MobileKeyboard"
        view.backgroundColor = .systemBackground
        setupLayout()
        openSettingsButton.addTarget(self, action: #selector(openSettings), for: .touchUpInside)

        let tap = UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing))
        view.addGestureRecognizer(tap)
    }

    private func setupLayout() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        contentStack.axis = .vertical
        contentStack.spacing = 24
        contentStack.alignment = .fill

        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)

        [titleLabel, instructionsLabel, openSettingsButton, tryTextField].forEach {
            contentStack.addArrangedSubview($0)
        }

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 24),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -20),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -24),
        ])
    }

    @objc private func openSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url)
    }
}
