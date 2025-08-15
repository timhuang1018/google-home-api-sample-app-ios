import SwiftUI

enum AppSpacing {
    case xxs
    case xs
    case sm
    case smd
    case md
    case lg
    case xl
    
    var value: CGFloat {
        switch self {
        case .xxs: return 4
        case .xs: return 5
        case .sm: return 8
        case .smd: return 10
        case .md: return 16
        case .lg: return 20
        case .xl: return 50
        }
    }
}

extension View {
    func padding(_ spacing: AppSpacing) -> some View {
        self.padding(spacing.value)
    }
    
    func padding(_ edges: Edge.Set, _ spacing: AppSpacing) -> some View {
        self.padding(edges, spacing.value)
    }
}