import SwiftUI

struct PlantIllustration: View {
    var body: some View {
        ZStack {
            // 左側の葉
            Ellipse()
                .fill(Color.leafLight)
                .frame(width: 40, height: 83)
                .rotationEffect(.degrees(-28))
                .offset(x: -15, y: -12)

            // 右側の葉
            Ellipse()
                .fill(Color.leafDark)
                .frame(width: 37, height: 68)
                .rotationEffect(.degrees(40))
                .offset(x: 17, y: 4)

            // 茎
            Rectangle()
                .fill(Color.stem)
                .frame(width: 1.5, height: 85)
                .offset(y: 15)
        }
    }
}
