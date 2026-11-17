import SwiftUI

struct CenterGuideView: View {
    var body: some View {
        Circle()
            .stroke(
                Color.guide.opacity(0.75),
                style: StrokeStyle(lineWidth: 1, dash: [2, 3])
            )
            .frame(width: 116, height: 116)
            .overlay {
                GeometryReader { geometry in
                    Path { path in
                        let centerX = geometry.size.width / 2
                        let centerY = geometry.size.height / 2

                        path.move(to: CGPoint(x: centerX, y: 0))
                        path.addLine(to: CGPoint(x: centerX, y: geometry.size.height))
                        path.move(to: CGPoint(x: 0, y: centerY))
                        path.addLine(to: CGPoint(x: geometry.size.width, y: centerY))
                    }
                    .stroke(
                        Color.guide.opacity(0.75),
                        style: StrokeStyle(lineWidth: 1, dash: [2, 3])
                    )
                }
                .frame(width: 116, height: 116)
            }
    }
}
