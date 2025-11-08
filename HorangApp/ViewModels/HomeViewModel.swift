import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    @Published private(set) var features: [Feature] = []
    @Published var searchText: String = ""

    private let service: FeatureService
    private var cancellables = Set<AnyCancellable>()

    init(service: FeatureService = FeatureService()) {
        self.service = service
        bind()
    }

    private func bind() {
        features = service.loadFeatures()

        $searchText
            .removeDuplicates()
            .sink { [weak self] text in
                guard let self = self else { return }
                self.features = text.isEmpty
                    ? self.service.loadFeatures()
                    : self.service.loadFeatures().filter { $0.title.localizedCaseInsensitiveContains(text) }
            }
            .store(in: &cancellables)
    }
}
