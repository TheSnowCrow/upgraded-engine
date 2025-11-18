// Views/QuizModeView.swift
import SwiftUI

struct QuizModeView: View {
    @StateObject private var viewModel: QuizSessionViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isInputFocused: Bool
    @State private var showingShareSheet = false

    init(studyGuide: StudyGuide, llmEvaluator: LLMEvaluator) {
        _viewModel = StateObject(wrappedValue: QuizSessionViewModel(
            studyGuide: studyGuide,
            llmEvaluator: llmEvaluator
        ))
    }

    var body: some View {
        VStack(spacing: 0) {
            // Info Banner
            VStack(spacing: 4) {
                Text("Rounds-Style Questioning")
                    .font(.headline)
                Text("Answer questions or ask your own - the conversation adapts to you")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.green.opacity(0.1))

            // Messages
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(viewModel.messages) { message in
                            QuizMessageBubble(message: message)
                                .id(message.id)
                        }
                    }
                    .padding()
                }
                .onChange(of: viewModel.messages.count) { _ in
                    if let lastMessage = viewModel.messages.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }

            // Input Area
            VStack(spacing: 12) {
                if viewModel.isProcessing {
                    HStack {
                        ProgressView()
                        Text("Attending is thinking...")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                HStack(spacing: 12) {
                    TextField("Your response or question...", text: $viewModel.currentInput, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                        .focused($isInputFocused)
                        .lineLimit(1...5)
                        .onSubmit {
                            viewModel.sendResponse()
                        }

                    Button(action: {
                        viewModel.sendResponse()
                    }) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                    .disabled(viewModel.currentInput.isEmpty || viewModel.isProcessing)
                }
            }
            .padding()
            .background(.background)
        }
        .navigationTitle("Quiz Mode")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Done") {
                    dismiss()
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button(action: {
                        showingShareSheet = true
                    }) {
                        Label("Export Session", systemImage: "square.and.arrow.up")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showingShareSheet) {
            if let url = SessionExporter.exportToMarkdown(viewModel.studyGuide, quizMessages: viewModel.messages) {
                ShareSheet(activityItems: [url])
            }
        }
        .onAppear {
            if viewModel.messages.isEmpty {
                viewModel.startQuiz()
            }
        }
    }
}
