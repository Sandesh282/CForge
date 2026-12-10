//
//  CForgeTests.swift
//  CForgeTests
//
//  Created by Sandesh Raj on 29/03/25.
//

import EventKit
import Testing
@testable import CForge

struct CForgeTests {

    @MainActor
    @Test func contestCalendarEvent() {
        let contest = CFContest(id: 7, name: "Round 7", type: "CF", phase: "BEFORE",
                                durationSeconds: 5430, startTimeSeconds: 1800000000)
        let store = EKEventStore()
        let event = ContestDetailView.makeEvent(for: contest, in: store)
        #expect(event.title == "Round 7")
        #expect(event.startDate == Date(timeIntervalSince1970: 1800000000))
        #expect(event.endDate == Date(timeIntervalSince1970: 1800005430))
        #expect(event.alarms?.map(\.relativeOffset) == [-900])
    }
}
