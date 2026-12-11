import SwiftUI

struct SwiftUIColorTokenItem: Identifiable {
    let name: String
    let color: Color
    let baseTokenPath: String
    var id: String { name }
}

struct SwiftUIColorTokenSection: Identifiable {
    let title: String
    let items: [SwiftUIColorTokenItem]
    var id: String { title }
}
