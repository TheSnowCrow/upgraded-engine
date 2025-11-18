// Views/Components/StudyGuideSectionView.swift
import SwiftUI

struct StudyGuideSectionView: View {
    let title: String
    let icon: String
    var content: String? = nil
    var items: [String]? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(.blue)
                Text(title)
                    .font(.title3)
                    .bold()
            }

            if let content = content {
                Text(content)
                    .font(.body)
                    .lineSpacing(4)
            }

            if let items = items {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                        HStack(alignment: .top, spacing: 8) {
                            Text("•")
                                .foregroundColor(.blue)
                            Text(item)
                                .font(.body)
                        }
                    }
                }
            }
        }
    }
}
