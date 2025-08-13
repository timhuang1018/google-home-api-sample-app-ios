//
//  AppTextStyle.swift
//  GoogleHomeAPISampleIOS
//

import SwiftUI

enum AppTextStyle {
    case title
    case sectionHeader
    case body
    case subheadline
    case deviceInfo
    case footnote
    case caption
    
    
    var font: Font {
        switch self {
        case .title:
            return .title
        case .sectionHeader:
            return .system(size: 14, weight: .bold, design: .default)
        case .body:
            return .system(size: 12, weight: .regular, design: .default)
        case .subheadline:
            return .subheadline
        case .deviceInfo:
            return .system(size: 16, weight: .medium, design: .default)
        case .footnote:
            return .footnote
        case .caption:
            return .caption
        }
    }
}

struct AppTextStyleModifier: ViewModifier {
    let style: AppTextStyle
    
    func body(content: Content) -> some View {
        content
            .font(style.font)
    }
}

extension View {
    func applyTextStyle(_ style: AppTextStyle) -> some View {
        self.modifier(AppTextStyleModifier(style: style))
    }
}
