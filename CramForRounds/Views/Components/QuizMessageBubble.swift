// Views/Components/QuizMessageBubble.swift
import SwiftUI

struct QuizMessageBubble: View {
    let message: QuizMessage

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if message.isFromAI {
                Image(systemName: "stethoscope")
                    .font(.title2)
                    .foregroundColor(.green)
                    .frame(width: 32, height: 32)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Attending")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(message.text)
                        .padding(12)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(16)
                }

                Spacer()
            } else {
                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("You")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(message.text)
                        .padding(12)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(16)
                }

                Image(systemName: "person.circle.fill")
                    .font(.title2)
                    .foregroundColor(.blue)
                    .frame(width: 32, height: 32)
            }
        }
    }
}
