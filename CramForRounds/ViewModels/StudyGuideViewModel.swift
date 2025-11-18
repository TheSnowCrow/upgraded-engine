// ViewModels/StudyGuideViewModel.swift
import Foundation
import Combine

@MainActor
class StudyGuideViewModel: ObservableObject {
    @Published var clinicalCase = ""
    @Published var studyGuide: StudyGuide?
    @Published var isGenerating = false
    @Published var errorMessage: String?
    @Published var generationProgress: String = ""

    private let llmEvaluator: LLMEvaluator
    private var generatedText = ""

    init(llmEvaluator: LLMEvaluator) {
        self.llmEvaluator = llmEvaluator
    }

    func generateStudyGuide() {
        guard !clinicalCase.isEmpty else {
            errorMessage = "Please enter a clinical case"
            return
        }

        isGenerating = true
        errorMessage = nil
        generatedText = ""
        generationProgress = "Generating study guide..."

        let prompt = MedicalEducationService.studyGuidePrompt(for: clinicalCase)

        Task {
            do {
                try await llmEvaluator.generate(
                    prompt: prompt,
                    systemPrompt: PromptTemplates.systemPromptMedicalEducation,
                    temperature: 0.7
                ) { [weak self] token in
                    guard let self = self else { return }
                    self.generatedText += token

                    // Update progress indicator
                    if self.generatedText.contains("## CASE PRESENTATION") {
                        self.generationProgress = "Generating case presentation..."
                    } else if self.generatedText.contains("## LEARNING OBJECTIVES") {
                        self.generationProgress = "Creating learning objectives..."
                    } else if self.generatedText.contains("## DISCUSSION QUESTIONS") {
                        self.generationProgress = "Formulating discussion questions..."
                    } else if self.generatedText.contains("## TEACHING POINTS") {
                        self.generationProgress = "Compiling teaching points..."
                    }
                }

                // Parse the generated markdown
                studyGuide = StudyGuide.parse(
                    from: generatedText,
                    clinicalCase: clinicalCase
                )

                isGenerating = false
                generationProgress = ""

            } catch {
                errorMessage = "Failed to generate study guide: \(error.localizedDescription)"
                isGenerating = false
                generationProgress = ""
            }
        }
    }

    func clearCase() {
        clinicalCase = ""
        studyGuide = nil
        errorMessage = nil
        generatedText = ""
    }
}
