//
//  TokenCategoryType.swift
//  MDS
//

enum TokenCategory: String, CaseIterable, Identifiable {
    case color = "Color"
    case typography = "Typography"
    case spacing = "Spacing"
    case radius = "Radius"
    case icon = "Icon"
    case baseColor = "Base Color"
    case baseTypography = "Base Typography"
    
    var id: Self { self }
}
