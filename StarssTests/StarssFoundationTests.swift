import XCTest
@testable import Starss

@MainActor
final class StarssFoundationTests: XCTestCase {
    func testPrimaryTabsAreExactlyTheApprovedFour() {
        XCTAssertEqual(AppTab.allCases.map(\.rawValue), ["home", "life", "tools", "settings"])
    }

    func testEveryFoundationDestinationHasUniqueMetadata() {
        let destinations = AppDestination.allCases

        XCTAssertEqual(Set(destinations.map(\.title)).count, destinations.count)
        XCTAssertTrue(destinations.allSatisfy { !$0.subtitle.isEmpty && !$0.systemImage.isEmpty })
    }

    func testRouterNavigatesAndResets() {
        let router = RouterPath()

        router.navigate(to: .destination(.calendar))
        XCTAssertEqual(router.path, [.destination(.calendar)])

        router.reset()
        XCTAssertTrue(router.path.isEmpty)
    }
}
