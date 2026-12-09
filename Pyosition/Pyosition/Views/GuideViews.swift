import SwiftUI

struct HowToUseView: View {
    var body: some View {
        List {
            Section("홈") {
                Text("오늘의 상태를 기록하고 이번 주에 집중할 모듈을 확인해요.")
            }
            Section("계획") {
                Text("지난주 상태를 참고해 이번 주 중요도를 정해요.")
            }
            Section("통계") {
                Text("주간·분기 기록을 돌아보고 어떤 모듈에 집중할지 살펴봐요.")
            }
            Section("더보기") {
                Text("나에게 맞는 모듈을 추가하거나 이름과 해석 정책을 바꿔요.")
            }
        }
        .navigationTitle("사용법")
    }
}

struct ConceptGuideView: View {
    var body: some View {
        List {
            Section("일일 상태 · Daily S") {
                Text("모듈의 상태를 −2부터 +2까지 기록해요. 숫자의 의미는 모듈의 해석 정책에 따라 달라요.")
            }
            Section("주간 중요도 · Weekly I") {
                Text("이번 주에 어느 모듈에 집중할지 0부터 3까지 정해요.")
            }
            Section("분기 돌아보기 · Quarterly R") {
                Text("쌓인 기록을 보며 다음에 집중할 모듈과 우선순위를 다시 생각해요.")
            }
        }
        .navigationTitle("개념 가이드")
    }
}

struct AboutView: View {
    @Binding var isPresented: Bool

    var body: some View {
        NavigationStack {
            List {
                Section("Pyosition") {
                    Text("삶의 영역을 모듈로 나누어 상태와 중요도를 기록하는 플래너예요.")
                    if let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String {
                        LabeledContent("버전", value: version)
                    }
                }
            }
            .navigationTitle("앱 정보")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("닫기") { isPresented = false }
                }
            }
        }
    }
}
