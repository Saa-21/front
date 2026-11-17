import SwiftUI

struct PlantCard: View {
    let plant: Plant

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.plantCardBackground)

                PlantIllustration()
                    .padding(35)
            }
            .frame(width: 163, height: 222)

            VStack(alignment: .leading, spacing: 18) {
                Text(plant.name)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(Color.primaryText)

                Text(plant.description)
                    .font(.system(size: 9))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .frame(width: 163, height: 90, alignment: .leading)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.black.opacity(0.10), lineWidth: 1)
            }
        }
    }
}
