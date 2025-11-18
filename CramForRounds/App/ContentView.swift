// App/ContentView.swift
import SwiftUI

struct ContentView: View {
    @StateObject private var llmEvaluator = LLMEvaluator()

    var body: some View {
        TabView {
            CaseInputView(llmEvaluator: llmEvaluator)
                .tabItem {
                    Label("New Case", systemImage: "doc.text.fill")
                }

            SettingsView(llmEvaluator: llmEvaluator)
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}
