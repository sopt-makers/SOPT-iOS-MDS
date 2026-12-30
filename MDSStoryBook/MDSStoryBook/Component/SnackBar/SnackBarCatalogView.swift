//
//  SnackBarCatalogView.swift
//  MDS
//

import SwiftUI
import MDS

struct SnackBarCatalogView: View {
    
    private struct Case: Identifiable {
        let title: String
        let style: MDSSnackBarStyle
        let text: String
        var buttonTitle: String? = nil
        
        var id: String { title }
    }
    
    @Environment(MDSSnackBarCenter.self) private var snackBar
    @State private var result: String = ""
    
    private let cases: [Case] = [
        Case(title: "Default", style: .default, text: "저는 토스트예요."),
        Case(title: "Success", style: .success, text: "프로젝트가 등록되었어요."),
        Case(title: "Alert", style: .alert, text: "이메일을 다시 입력해주세요."),
        Case(title: "Error", style: .error, text: "업로드에 실패했어요."),
        Case(title: "Action Button", style: .default, text: "저는 토스트예요.", buttonTitle: "보러가기"),
        Case(title: "Icon + Action Button", style: .success, text: "프로젝트가 등록되었어요.", buttonTitle: "보러가기"),
        Case(title: "Two Lines", style: .success, text: "두 줄이 필요하면 두 줄 쓰세요. (세 줄은 안돼)\n두 줄도 괜찮아요!!"),
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ForEach(cases) { item in
                    MDSActionButtonView(variant: .secondary,
                                        size: .large,
                                        title: item.title,
                                        isFullWidth: true) {
                        snackBar.show(style: item.style,
                                      text: item.text,
                                      buttonTitle: item.buttonTitle) {
                            result = "\(item.title) 버튼 클릭"
                        }
                    }
                }
                Text(result)
            }
            .padding(.vertical, BaseSpacing.Base.s20)
            .padding(.horizontal, BaseSpacing.Base.s24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("SnackBar")
    }
}

#Preview {
    SnackBarCatalogView()
}
