// Services/SessionExporter.swift
import Foundation
import UniformTypeIdentifiers

struct SessionExporter {

    static func exportToMarkdown(_ studyGuide: StudyGuide, quizMessages: [QuizMessage]? = nil) -> URL? {
        let markdown = studyGuide.toMarkdown(includeQuizTranscript: quizMessages)

        // Create filename with timestamp
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd_HHmmss"
        let timestamp = dateFormatter.string(from: Date())
        let filename = "CramForRounds_\(timestamp).md"

        // Get temporary directory
        let tempDirectory = FileManager.default.temporaryDirectory
        let fileURL = tempDirectory.appendingPathComponent(filename)

        do {
            try markdown.write(to: fileURL, atomically: true, encoding: .utf8)
            return fileURL
        } catch {
            print("Error exporting session: \(error)")
            return nil
        }
    }

    static func shareSession(_ studyGuide: StudyGuide, quizMessages: [QuizMessage]? = nil) -> URL? {
        return exportToMarkdown(studyGuide, quizMessages: quizMessages)
    }
}
