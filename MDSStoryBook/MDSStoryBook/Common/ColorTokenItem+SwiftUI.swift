import SwiftUI

struct MDSColorTokenItem: Identifiable {
    let name: String
    let color: Color
    let baseTokenPath: String
    var id: String { name }
}

struct MDSColorTokenSection: Identifiable {
    let title: String
    let items: [MDSColorTokenItem]
    var id: String { title }
}
