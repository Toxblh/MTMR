import EventKit
import XCTest

final class UpNextPermissionTests: XCTestCase {
    func testFullAccessCountsAsGranted() {
        if #available(macOS 14.0, *) {
            XCTAssertTrue(calendarAccessGranted(.fullAccess))
            XCTAssertFalse(calendarAccessGranted(.writeOnly))
        }
        XCTAssertTrue(calendarAccessGranted(EKAuthorizationStatus(rawValue: 3)!))
        XCTAssertFalse(calendarAccessGranted(.denied))
        XCTAssertFalse(calendarAccessGranted(.notDetermined))
        XCTAssertFalse(calendarAccessGranted(.restricted))
    }
}
