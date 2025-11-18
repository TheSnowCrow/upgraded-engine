// ViewModels/LLMEvaluator.swift
import Foundation
import MLX
import MLXLLM
import MLXLMCommon
import Hub

/// Main interface for LLM operations using MLX framework
@MainActor
class LLMEvaluator: ObservableObject {

    @Published var isModelLoaded = false
    @Published var loadingProgress: String = ""
    @Published var modelInfo: String = ""
    @Published var errorMessage: String?

    private var modelContainer: ModelContainer?
    private var currentModelName: String?

    // Recommended models
    static let recommendedModels = [
        "mlx-community/Qwen2.5-3B-Instruct-4bit",
        "mlx-community/Meta-Llama-3.1-8B-Instruct-4bit"
    ]

    init() {
        // Set GPU cache limit for optimal performance
        MLX.GPU.set(cacheLimit: 25 * 1024 * 1024) // 25MB for 3B models
    }

    // MARK: - Model Loading

    func loadModel(modelName: String = "mlx-community/Qwen2.5-3B-Instruct-4bit") async throws {
        loadingProgress = "Downloading model..."
        isModelLoaded = false
        errorMessage = nil

        do {
            // Download model from Hugging Face
            let modelConfiguration = ModelConfiguration.configuration(id: modelName)

            loadingProgress = "Loading model into memory..."

            // Load the model
            let container = try await LLM.loadModelContainer(configuration: modelConfiguration) { progress in
                Task { @MainActor in
                    self.loadingProgress = "Loading: \(Int(progress * 100))%"
                }
            }

            self.modelContainer = container
            self.currentModelName = modelName
            self.modelInfo = "Model: \(modelName)"
            self.isModelLoaded = true
            self.loadingProgress = "Model loaded successfully"

        } catch {
            self.errorMessage = "Failed to load model: \(error.localizedDescription)"
            self.isModelLoaded = false
            throw error
        }
    }

    // MARK: - Text Generation

    func generate(
        prompt: String,
        systemPrompt: String? = nil,
        temperature: Float = 0.7,
        maxTokens: Int = 2048,
        onToken: @escaping (String) -> Void
    ) async throws {
        guard let container = modelContainer else {
            throw LLMError.modelNotLoaded
        }

        // Prepare messages
        var messages: [[String: String]] = []

        if let system = systemPrompt {
            messages.append(["role": "system", "content": system])
        }

        messages.append(["role": "user", "content": prompt])

        // Apply chat template
        let promptText = try await container.perform { _, tokenizer in
            try tokenizer.applyChatTemplate(messages: messages)
        }

        // Generate response
        let generateParameters = GenerateParameters(
            temperature: temperature,
            topP: 0.9,
            maxTokens: maxTokens
        )

        var fullResponse = ""

        for try await token in container.perform { model, tokenizer in
            try MLXLLM.generate(
                promptTokens: tokenizer.encode(text: promptText),
                parameters: generateParameters,
                model: model,
                tokenizer: tokenizer,
                extraEOSTokens: tokenizer.extraEOSTokens
            )
        } {
            let text = token.text
            fullResponse += text
            onToken(text)
        }
    }

    // MARK: - Helper Methods

    func unloadModel() {
        modelContainer = nil
        currentModelName = nil
        isModelLoaded = false
        modelInfo = ""
        loadingProgress = ""
    }

    func getModelName() -> String? {
        return currentModelName
    }
}

// MARK: - Errors

enum LLMError: Error, LocalizedError {
    case modelNotLoaded
    case generationFailed(String)
    case invalidConfiguration

    var errorDescription: String? {
        switch self {
        case .modelNotLoaded:
            return "No model is currently loaded. Please load a model first."
        case .generationFailed(let reason):
            return "Text generation failed: \(reason)"
        case .invalidConfiguration:
            return "Invalid model configuration"
        }
    }
}

// MARK: - Model Container Extension

extension ModelContainer {
    func perform<T>(_ body: @Sendable (LLMModel, Tokenizer) throws -> T) async rethrows -> T {
        try body(self.model, self.tokenizer)
    }

    func perform<T>(_ body: @Sendable (LLMModel, Tokenizer) async throws -> T) async rethrows -> T {
        try await body(self.model, self.tokenizer)
    }
}
