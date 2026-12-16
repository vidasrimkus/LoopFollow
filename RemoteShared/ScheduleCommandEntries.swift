// LoopFollow
// ScheduleCommandEntries.swift

import Foundation

// [vidas] Entries of our schedule commands. Here because CommandPayload is also compiled into the watch targets.

/// One segment of the `basal_schedule` array Trio accepts (Trio `RemoteBasalSchedule.Segment`).
struct BasalScheduleSegment: Codable, Equatable {
    let start: String // "HH:00"
    let rate: Decimal // U/h
}

/// `carb_ratio_schedule` entry (contract: `{"start":"HH:MM","ratio":<g/U>}`).
struct CarbRatioScheduleEntry: Codable, Equatable {
    let start: String
    let ratio: Decimal
}

/// `isf_schedule` entry (contract: `{"start":"HH:MM","sensitivity":<integer mg/dL>}`).
struct ISFScheduleEntry: Codable, Equatable {
    let start: String
    let sensitivity: Int
}
