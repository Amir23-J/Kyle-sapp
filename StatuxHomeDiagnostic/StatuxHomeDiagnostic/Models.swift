//
//  Models.swift
//  Statux Home Diagnostic
//
//  Data models for the app
//

import Foundation

// HVAC Issue types
enum HVACIssue: String, CaseIterable, Identifiable {
    case none = "Select..."
    case unitNotTurningOn = "Unit does not turn on"
    case waterLeaking = "Water leaking"
    case thermostatNotWorking = "Thermostat not working"
    case frozenLinesCoils = "Frozen lines/coils"
    case noCooling = "No cooling"
    case weirdSmells = "Weird Smells"
    case loudNoises = "Loud Noises"
    case noHeat = "No heat"

    var id: String { self.rawValue }

    var isPlaceholder: Bool {
        self == .none
    }
}
