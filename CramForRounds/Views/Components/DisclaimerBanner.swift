// Views/Components/DisclaimerBanner.swift
import SwiftUI

struct DisclaimerBanner: View {
    let onDismiss: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.orange)
                Text("Important Disclaimers")
                    .font(.headline)
                Spacer()
                Button(action: onDismiss) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondary)
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                DisclaimerItem(icon: "book", text: "For studying only - not for patient care")
                DisclaimerItem(icon: "lock.shield", text: "Use de-identified cases only")
                DisclaimerItem(icon: "exclamationmark.circle", text: "AI may make errors - verify all information")
                DisclaimerItem(icon: "cross.case", text: "Not medical advice - educational tool only")
            }
        }
        .padding()
        .background(Color.orange.opacity(0.1))
        .cornerRadius(12)
    }
}

struct DisclaimerItem: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.orange)
                .frame(width: 20)
            Text(text)
                .font(.caption)
        }
    }
}
