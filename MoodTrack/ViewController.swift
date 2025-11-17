import UIKit

final class ViewController: UIViewController {
    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = "MoodTracker"
        l.font = .preferredFont(forTextStyle: .title1)
        l.textAlignment = .center
        l.adjustsFontForContentSizeCategory = true
        l.accessibilityTraits = .header
        return l
    }()

    private let moodLabel: UILabel = {
        let l = UILabel()
        l.text = "Feeling: Neutral 😐"
        l.textAlignment = .center
        l.adjustsFontForContentSizeCategory = true
        return l
    }()

    private lazy var slider: UISlider = {
        let s = UISlider()
        s.minimumValue = 0
        s.maximumValue = 100
        s.value = 50
        s.isContinuous = true
        s.addTarget(self, action: #selector(sliderChanged(_:)), for: .valueChanged)
        s.accessibilityLabel = "Mood slider"
        return s
    }()

    private let datePicker: UIDatePicker = {
        let p = UIDatePicker()
        p.datePickerMode = .date
        if #available(iOS 14.0, *) { p.preferredDatePickerStyle = .compact }
        p.accessibilityLabel = "Mood date picker"
        return p
    }()

    private lazy var saveButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Save Mood", for: .normal)
        b.backgroundColor = .systemTeal
        b.setTitleColor(.white, for: .normal)
        b.layer.cornerRadius = 10
        b.contentEdgeInsets = UIEdgeInsets(top: 10, left: 16, bottom: 10, right: 16)
        b.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
        b.accessibilityLabel = "Save Mood Button"
        return b
    }()

    private let savedLabel: UILabel = {
        let l = UILabel()
        l.text = ""
        l.numberOfLines = 0
        l.textAlignment = .center
        l.textColor = .secondaryLabel
        l.adjustsFontForContentSizeCategory = true
        return l
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.systemTeal.withAlphaComponent(0.6)

        let stack = UIStackView(arrangedSubviews: [titleLabel, moodLabel, slider, datePicker, saveButton, savedLabel])
        stack.axis = .vertical
        stack.spacing = 24
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.isLayoutMarginsRelativeArrangement = true
        stack.layoutMargins = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.readableContentGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.readableContentGuide.trailingAnchor),
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            saveButton.heightAnchor.constraint(greaterThanOrEqualToConstant: 44),
            slider.leadingAnchor.constraint(equalTo: stack.layoutMarginsGuide.leadingAnchor),
            slider.trailingAnchor.constraint(equalTo: stack.layoutMarginsGuide.trailingAnchor)
        ])

        updateMoodLabel()
    }

    @objc private func sliderChanged(_ sender: UISlider) {
        updateMoodLabel()
    }

    private func updateMoodLabel() {
        let mood = currentMood(for: slider.value)
        moodLabel.text = "Feeling: \(mood.description) \(mood.emoji)"
    }

    @objc private func saveTapped() {
        let mood = currentMood(for: slider.value)
        let formatter = DateFormatter()
        formatter.setLocalizedDateFormatFromTemplate("MMM d")
        let dateString = formatter.string(from: datePicker.date)
        savedLabel.text = "On \(dateString), you felt \(mood.emoji)"
    }

    private func currentMood(for value: Float) -> (description: String, emoji: String) {
        switch value {
        case 0...20: return ("Very Sad", "😢")
        case 21...40: return ("Sad", "🙁")
        case 41...60: return ("Neutral", "😐")
        case 61...80: return ("Happy", "🙂")
        default: return ("Very Happy", "😄")
        }
    }
}
