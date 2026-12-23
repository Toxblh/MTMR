//
//  CalendarAccess.swift
//  MTMR
//

import EventKit

/// True when MTMR may read calendar events. On macOS 14+ that is `.fullAccess`; `.authorized`
/// is its older name (same raw value).
func calendarAccessGranted(_ status: EKAuthorizationStatus) -> Bool {
    if #available(macOS 14.0, *) {
        return status == .fullAccess
    }
    return status.rawValue == 3 // .authorized
}
