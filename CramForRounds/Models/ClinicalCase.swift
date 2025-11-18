// Models/ClinicalCase.swift
import Foundation

struct ClinicalCase: Identifiable, Codable {
    let id: UUID
    let description: String
    let createdAt: Date
    var studyGuide: StudyGuide?
    var quizSession: QuizSession?

    init(
        id: UUID = UUID(),
        description: String,
        createdAt: Date = Date(),
        studyGuide: StudyGuide? = nil,
        quizSession: QuizSession? = nil
    ) {
        self.id = id
        self.description = description
        self.createdAt = createdAt
        self.studyGuide = studyGuide
        self.quizSession = quizSession
    }
}
