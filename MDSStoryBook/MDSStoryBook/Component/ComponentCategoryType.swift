//
//  ComponentCategoryType.swift
//  MDS
//

enum ComponentCategory: String, CaseIterable, Identifiable {
    case avatar = "Avatar"
    case chip = "Chip"
    case tag = "Tag"
    case tab = "Tab"
    case tabs = "Tabs"
    case callout = "Callout"
    case button = "Button"
    case control = "Control"
    case input = "Input"
    case dialog = "Dialog"
    case snackBar = "SnackBar"
    case menu = "Menu"
    case select = "Select"
    case topNavigation = "TopNavigation"
    
    var id: Self { self }
}
