// LoopFollow
// TRCCommandType.swift

import Foundation

enum TRCCommandType: String, Encodable {
    case bolus
    case tempTarget = "temp_target"
    case cancelTempTarget = "cancel_temp_target"
    case meal
    case startOverride = "start_override"
    case cancelOverride = "cancel_override"
    case editMeal = "edit_meal"
    case deleteMeal = "delete_meal"
    case switchProfile = "switch_profile"
    case saveProfile = "save_profile"
    case deleteProfile = "delete_profile"
    case saveScheduledSwitches = "save_scheduled_switches"
    case setDosingMode = "set_dosing_mode"
    case setBasalSchedule = "set_basal_schedule"
    case setCarbRatios = "set_carb_ratios"
    case setISF = "set_isf"
    case restorePreviousCarbRatios = "restore_previous_carb_ratios"
    case restorePreviousISF = "restore_previous_isf"

    /// One collapse id per command.
    var usesCommandIDAsCollapseID: Bool {
        switch self {
        case .editMeal, .deleteMeal, .switchProfile, .saveProfile, .deleteProfile, .saveScheduledSwitches: return true
        default: return false
        }
    }

    /// [vidas] CR/ISF commands: refused before sending when Trio could not report the result back.
    var requiresReturnNotification: Bool {
        switch self {
        case .setCarbRatios, .setISF, .restorePreviousCarbRatios, .restorePreviousISF: return true
        default: return false
        }
    }

    var displayName: String {
        switch self {
        case .bolus: return "Bolus"
        case .tempTarget: return "Temp Target"
        case .cancelTempTarget: return "Cancel Temp Target"
        case .meal: return "Meal"
        case .startOverride: return "Start Override"
        case .cancelOverride: return "Cancel Override"
        case .editMeal: return "Edit Meal"
        case .deleteMeal: return "Delete Meal"
        case .switchProfile: return "Switch Profile"
        case .saveProfile: return "Save Profile"
        case .deleteProfile: return "Delete Profile"
        case .saveScheduledSwitches: return "Save Scheduled Switches"
        case .setDosingMode: return "Dosing Mode"
        case .setBasalSchedule: return "Basal Schedule"
        case .setCarbRatios: return "Carb Ratios"
        case .setISF: return "ISF"
        case .restorePreviousCarbRatios: return "Restore Previous Carb Ratios"
        case .restorePreviousISF: return "Restore Previous ISF"
        }
    }
}
