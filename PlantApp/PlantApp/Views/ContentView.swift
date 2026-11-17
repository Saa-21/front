import SwiftUI

struct ContentView: View {
    @State private var showMenu = false

    private let plants: [Plant] = [
        Plant(name: "モンステラ", description: "育てやすい"),
        Plant(name: "パキラ", description: "日陰に強い"),
        Plant(name: "サンスベリア", description: "水やり少なめ"),
        Plant(name: "ポトス", description: "初心者向け")
    ]

    var body: some View {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()

            VStack {
                HStack {
                    Button {
                        showMenu = true
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .font(.system(size: 24, weight: .light))
                            .foregroundStyle(Color.primaryText)
                            .frame(width: 88, height: 88)
                            .background(.white)
                            .clipShape(Circle())
                            .overlay {
                                Circle()
                                    .stroke(Color.primaryText.opacity(0.65), lineWidth: 1)
                            }
                    }
                    .accessibilityLabel("メニュー")

                    Spacer()
                }
                .padding(.top, 48)
                .padding(.horizontal, 38)

                Spacer()

                CenterGuideView()

                Spacer()
                Spacer()
            }

            VStack {
                Spacer()
                RecommendationSheet(plants: plants)
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .sheet(isPresented: $showMenu) {
            MenuView()
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    ContentView()
}
