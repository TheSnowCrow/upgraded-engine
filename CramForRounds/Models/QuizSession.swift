// Models/QuizSession.swift
import Foundation

struct QuizMessage: Identifiable, Codable {
    let id: UUID
    let text: String
    let isFromAI: Bool
    let timestamp: Date

    init(id: UUID = UUID(), text: String, isFromAI: Bool, timestamp: Date = Date()) {
        self.id = id
        self.text = text
        self.isFromAI = isFromAI
        self.timestamp = timestamp
    }
}

struct QuizSession: Identifiable, Codable {
    let id: UUID
    let studyGuideId: UUID
    var messages: [QuizMessage]
    let startedAt: Date
    var lastUpdated: Date

    init(
        id: UUID = UUID(),
        studyGuideId: UUID,
        messages: [QuizMessage] = [],
        startedAt: Date = Date(),
        lastUpdated: Date = Date()
    ) {
        self.id = id
        self.studyGuideId = studyGuideId
        self.messages = messages
        self.startedAt = startedAt
        self.lastUpdated = lastUpdated
    }

    mutating func addMessage(_ message: QuizMessage) {
        messages.append(message)
        lastUpdated = Date()
    }
}
