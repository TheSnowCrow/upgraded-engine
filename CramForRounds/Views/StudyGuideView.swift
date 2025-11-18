// Views/StudyGuideView.swift
import SwiftUI

struct StudyGuideView: View {
    let studyGuide: StudyGuide
    @ObservedObject var llmEvaluator: LLMEvaluator
    @State private var showingQuizMode = false
    @State private var showingShareSheet = false
    @State private var exportedMarkdown = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Case Presentation
                StudyGuideSectionView(
                    title: "Case Presentation",
                    icon: "doc.text",
                    content: studyGuide.casePresentation
                )

                Divider()

                // Learning Objectives
                StudyGuideSectionView(
                    title: "Learning Objectives",
                    icon: "target",
                    items: studyGuide.learningObjectives
                )

                Divider()

                // Discussion Questions
                StudyGuideSectionView(
                    title: "Discussion Questions",
                    icon: "questionmark.bubble",
                    items: studyGuide.discussionQuestions
                )

                Divider()

                // Teaching Points
                StudyGuideSectionView(
                    title: "Teaching Points",
                    icon: "lightbulb",
                    items: studyGuide.teachingPoints
                )

                // Action Buttons
                VStack(spacing: 12) {
                    Button(action: { showingQuizMode = true }) {
                        HStack {
                            Image(systemName: "person.2.badge.gearshape")
                            Text("Start Quiz Mode")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }

                    Button(action: exportSession) {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                            Text("Export Study Guide")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .cornerRadius(12)
                    }
                }
                .padding(.top)
            }
            .padding()
        }
        .navigationTitle("Study Guide")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingQuizMode) {
            NavigationStack {
                QuizModeView(
                    studyGuide: studyGuide,
                    llmEvaluator: llmEvaluator
                )
            }
        }
        .sheet(isPresented: $showingShareSheet) {
            if let url = SessionExporter.shareSession(studyGuide) {
                ShareSheet(activityItems: [url])
            }
        }
    }

    private func exportSession() {
        showingShareSheet = true
    }
}
