// Views/SettingsView.swift
import SwiftUI

struct SettingsView: View {
    @ObservedObject var llmEvaluator: LLMEvaluator
    @State private var selectedModel = "mlx-community/Qwen2.5-3B-Instruct-4bit"
    @State private var isLoadingModel = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Privacy Notice")
                            .font(.headline)

                        VStack(alignment: .leading, spacing: 8) {
                            Label("All processing on-device", systemImage: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Label("No data collection", systemImage: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Label("No external API calls", systemImage: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Label("Sessions stay local", systemImage: "checkmark.circle.fill")
                                .foregroundColor(.green)
                        }
                        .font(.caption)
                    }
                    .padding(.vertical, 8)
                }

                Section("Model Configuration") {
                    VStack(alignment: .leading, spacing: 12) {
                        Picker("Select Model", selection: $selectedModel) {
                            Text("Qwen 2.5 3B (Recommended)").tag("mlx-community/Qwen2.5-3B-Instruct-4bit")
                            Text("Llama 3.1 8B (High-end devices)").tag("mlx-community/Meta-Llama-3.1-8B-Instruct-4bit")
                        }
                        .pickerStyle(.menu)

                        Text("Qwen 2.5 3B: Best balance of speed and quality (~2GB)")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        if llmEvaluator.isModelLoaded {
                            HStack {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                                Text("Model Loaded")
                                    .font(.subheadline)
                                Spacer()
                                Button("Unload") {
                                    llmEvaluator.unloadModel()
                                }
                                .buttonStyle(.bordered)
                            }
                        } else {
                            Button(action: loadModel) {
                                HStack {
                                    if isLoadingModel {
                                        ProgressView()
                                            .tint(.white)
                                    } else {
                                        Image(systemName: "arrow.down.circle")
                                    }
                                    Text(isLoadingModel ? llmEvaluator.loadingProgress : "Load Model")
                                }
                                .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(isLoadingModel)
                        }

                        if let error = llmEvaluator.errorMessage {
                            Text(error)
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }
                }

                Section("Model Information") {
                    if let modelName = llmEvaluator.getModelName() {
                        LabeledContent("Current Model", value: modelName)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Requirements:")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text("• First download: 2-5GB (one-time)")
                            .font(.caption)
                        Text("• Requires WiFi connection")
                            .font(.caption)
                        Text("• Takes 5-15 minutes initially")
                            .font(.caption)
                        Text("• Subsequent loads: <15 seconds")
                            .font(.caption)
                    }
                }

                Section("About") {
                    LabeledContent("App Name", value: "Cram for Rounds")
                    LabeledContent("Version", value: "1.0.0")
                    LabeledContent("Purpose", value: "Medical Education")

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Disclaimer")
                            .font(.caption)
                            .bold()
                        Text("For educational purposes only. Not for clinical decision-making. Always verify information with authoritative sources.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }

    private func loadModel() {
        isLoadingModel = true

        Task {
            do {
                try await llmEvaluator.loadModel(modelName: selectedModel)
                isLoadingModel = false
            } catch {
                isLoadingModel = false
            }
        }
    }
}
