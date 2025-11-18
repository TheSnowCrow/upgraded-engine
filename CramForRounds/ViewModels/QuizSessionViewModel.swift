// ViewModels/QuizSessionViewModel.swift
import Foundation
import Combine

@MainActor
class QuizSessionViewModel: ObservableObject {
    @Published var messages: [QuizMessage] = []
    @Published var currentInput = ""
    @Published var isProcessing = false
    @Published var errorMessage: String?

    let studyGuide: StudyGuide
    private let llmEvaluator: LLMEvaluator
    private var quizSession: QuizSession
    private var currentResponse = ""

    init(studyGuide: StudyGuide, llmEvaluator: LLMEvaluator) {
        self.studyGuide = studyGuide
        self.llmEvaluator = llmEvaluator
        self.quizSession = QuizSession(studyGuideId: studyGuide.id)
    }

    func startQuiz() {
        isProcessing = true

        let initialPrompt = MedicalEducationService.quizModeInitialPrompt(
            studyGuide: studyGuide
        )

        Task {
            do {
                currentResponse = ""

                try await llmEvaluator.generate(
                    prompt: initialPrompt,
                    systemPrompt: PromptTemplates.systemPromptMedicalEducation,
                    temperature: 0.8
                ) { [weak self] token in
                    guard let self = self else { return }
                    self.currentResponse += token
                }

                let aiMessage = QuizMessage(
                    text: currentResponse,
                    isFromAI: true
                )
                messages.append(aiMessage)
                quizSession.addMessage(aiMessage)

                isProcessing = false
            } catch {
                errorMessage = "Failed to start quiz: \(error.localizedDescription)"
                isProcessing = false
            }
        }
    }

    func sendResponse() {
        let userText = currentInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !userText.isEmpty else { return }

        // Add user message
        let userMessage = QuizMessage(text: userText, isFromAI: false)
        messages.append(userMessage)
        quizSession.addMessage(userMessage)
        currentInput = ""
        isProcessing = true

        // Determine if this is an answer or a question from the student
        let isUserQuestion = userText.hasSuffix("?") ||
                            userText.lowercased().hasPrefix("what") ||
                            userText.lowercased().hasPrefix("why") ||
                            userText.lowercased().hasPrefix("how")

        let prompt: String
        if isUserQuestion {
            prompt = MedicalEducationService.handleUserQuestionPrompt(
                studyGuide: studyGuide,
                userQuestion: userText
            )
        } else {
            prompt = MedicalEducationService.quizModeFollowUpPrompt(
                studyGuide: studyGuide,
                conversationHistory: messages,
                latestResponse: userText
            )
        }

        Task {
            do {
                currentResponse = ""

                try await llmEvaluator.generate(
                    prompt: prompt,
                    systemPrompt: PromptTemplates.systemPromptMedicalEducation,
                    temperature: 0.8
                ) { [weak self] token in
                    guard let self = self else { return }
                    self.currentResponse += token
                }

                let aiMessage = QuizMessage(
                    text: currentResponse,
                    isFromAI: true
                )
                messages.append(aiMessage)
                quizSession.addMessage(aiMessage)

                isProcessing = false
            } catch {
                errorMessage = "Failed to generate response: \(error.localizedDescription)"
                isProcessing = false
            }
        }
    }

    func exportSession() -> String {
        return studyGuide.toMarkdown(includeQuizTranscript: messages)
    }
}
