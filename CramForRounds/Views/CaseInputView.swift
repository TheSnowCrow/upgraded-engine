// Views/CaseInputView.swift
import SwiftUI

struct CaseInputView: View {
    @StateObject private var viewModel: StudyGuideViewModel
    @ObservedObject var llmEvaluator: LLMEvaluator
    @State private var showingStudyGuide = false
    @State private var showingDisclaimer = true

    init(llmEvaluator: LLMEvaluator) {
        self.llmEvaluator = llmEvaluator
        _viewModel = StateObject(wrappedValue: StudyGuideViewModel(llmEvaluator: llmEvaluator))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Disclaimer Banner
                    if showingDisclaimer {
                        DisclaimerBanner(onDismiss: { showingDisclaimer = false })
                    }

                    // Instructions
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Enter Clinical Case")
                            .font(.title2)
                            .bold()

                        Text("Describe a clinical case or medical topic. Use de-identified or synthesized patient information only.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(12)

                    // Case Input
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Clinical Case Description")
                            .font(.headline)

                        TextEditor(text: $viewModel.clinicalCase)
                            .frame(minHeight: 200)
                            .padding(8)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    // Generate Button
                    Button(action: {
                        viewModel.generateStudyGuide()
                        showingStudyGuide = true
                    }) {
                        HStack {
                            if viewModel.isGenerating {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Image(systemName: "sparkles")
                            }
                            Text(viewModel.isGenerating ? viewModel.generationProgress : "Generate Study Guide")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(viewModel.clinicalCase.isEmpty ? Color.gray : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .disabled(viewModel.clinicalCase.isEmpty || viewModel.isGenerating || !llmEvaluator.isModelLoaded)

                    // Error Message
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .font(.caption)
                            .foregroundColor(.red)
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(8)
                    }

                    // Model Status
                    if !llmEvaluator.isModelLoaded {
                        VStack(spacing: 8) {
                            Text("⚠️ Model Not Loaded")
                                .font(.headline)
                            Text("Please load a model from Settings first")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .background(Color.orange.opacity(0.1))
                        .cornerRadius(12)
                    }
                }
                .padding()
            }
            .navigationTitle("New Case")
            .navigationDestination(isPresented: $showingStudyGuide) {
                if let studyGuide = viewModel.studyGuide {
                    StudyGuideView(
                        studyGuide: studyGuide,
                        llmEvaluator: llmEvaluator
                    )
                }
            }
        }
    }
}
