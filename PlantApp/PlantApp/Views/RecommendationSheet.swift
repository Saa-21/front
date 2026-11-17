import SwiftUI

struct RecommendationSheet: View {
    let plants: [Plant]

    var body: some View {
        VStack(spacing: 0) {
            Capsule()
                .fill(Color.sheetHandle)
                .frame(width: 124, height: 10)
                .padding(.top, 26)

            HStack {
                Text("あなたにおすすめ")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(Color.primaryText)

                Spacer()

                Button {
                    // TODO: 植物一覧画面への遷移を追加
                } label: {
                    HStack(spacing: 4) {
                        Text("すべて見る")
                        Image(systemName: "chevron.right")
                    }
                    .font(.system(size: 10))
                    .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 50)
            .padding(.top, 44)
            .padding(.bottom, 36)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 28) {
                    ForEach(plants) { plant in
                        PlantCard(plant: plant)
                    }
                }
                .padding(.horizontal, 50)
                .padding(.bottom, 30)
            }

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 390)
        .background(.white)
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: 42,
                topTrailingRadius: 42
            )
        )
        .overlay {
            UnevenRoundedRectangle(
                topLeadingRadius: 42,
                topTrailingRadius: 42
            )
            .stroke(Color.black.opacity(0.08), lineWidth: 1)
        }
    }
}
