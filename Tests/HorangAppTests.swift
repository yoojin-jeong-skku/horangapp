import XCTest

final class HorangAppTests: XCTestCase {
    func testFeatureServiceReturnsSeedData() {
        let service = FeatureService()
        XCTAssertEqual(service.loadFeatures().count, 3)
    }
}
