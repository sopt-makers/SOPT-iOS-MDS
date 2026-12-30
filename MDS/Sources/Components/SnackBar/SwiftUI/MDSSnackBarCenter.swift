//
//  MDSSnackBarCenter.swift
//  MDS
//

import SwiftUI

/// 스낵바 상태를 한곳에서 관리
/// 노출 중인 스낵바가 있으면 큐에서 대기하다가, 앞의 스낵바가 사라지면 순서대로 노출
@MainActor
@Observable
public final class MDSSnackBarCenter {
    struct Item: Identifiable {
        let id = UUID()
        let style: MDSSnackBarStyle
        let text: String
        let buttonTitle: String?
        let duration: TimeInterval
        let action: (() -> Void)?
    }
    
    fileprivate(set) var current: Item?
    private var queue: [Item] = []
    private var isDismissing = false
    
    public init() {}
    
    public func show(style: MDSSnackBarStyle,
                     text: String,
                     buttonTitle: String? = nil,
                     duration: TimeInterval = 4,
                     action: (() -> Void)? = nil) {
        queue.append(Item(style: style,
                          text: text,
                          buttonTitle: buttonTitle,
                          duration: duration,
                          action: action))
        showNextIfNeeded()
    }
    
    public func dismiss() {
        guard current != nil, !isDismissing else { return }
        isDismissing = true
        
        withAnimation(.easeIn(duration: 0.25)) {
            current = nil
        } completion: {
            self.isDismissing = false
            self.showNextIfNeeded()
        }
    }
    
    private func showNextIfNeeded() {
        guard current == nil, !isDismissing, !queue.isEmpty else { return }
        withAnimation(.easeOut(duration: 0.3)) {
            current = queue.removeFirst()
        }
    }
}

private struct MDSSnackBarCenterModifier: ViewModifier {
    let center: MDSSnackBarCenter
    
    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if let item = center.current {
                    MDSSnackBarView(style: item.style,
                                    text: item.text,
                                    buttonTitle: item.buttonTitle) {
                        item.action?()
                        center.dismiss()
                    }
                    .padding(.horizontal, BaseSpacing.Base.s20)
                    .padding(.top, BaseSpacing.Base.s16)
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .task(id: item.id) {
                        try? await Task.sleep(for: .seconds(item.duration))
                        guard !Task.isCancelled else { return }
                        
                        center.dismiss()
                    }
                }
            }
    }
}

public extension View {
    /// `center`에 `show`한 스낵바를 이 뷰 위에 노출. 화면의 최상위 뷰에 한 번만 붙여 사용.
    func mdsSnackBar(center: MDSSnackBarCenter) -> some View {
        modifier(MDSSnackBarCenterModifier(center: center))
    }
}
