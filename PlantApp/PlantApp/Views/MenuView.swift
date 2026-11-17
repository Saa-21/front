import SwiftUI

struct MenuView: View {
    var body: some View {
        NavigationStack {
            List {
                Label("ホーム", systemImage: "house")
                Label("植物一覧", systemImage: "leaf")
                Label("お気に入り", systemImage: "heart")
                Label("設定", systemImage: "gearshape")
            }
            .navigationTitle("メニュー")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
