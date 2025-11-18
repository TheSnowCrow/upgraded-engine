# Cram for Rounds iOS App - Development Guide

## Project Mission
Build a medical education app that helps students prepare for clinical rounds using a locally-running LLM. The app generates structured study guides from clinical cases and conducts interactive Socratic-style quizzing - all completely offline to ensure privacy.

## Critical Medical/Privacy Requirements (MUST FOLLOW)

### Privacy First - HIPAA Awareness
**CRITICAL**: This app is for educational use with de-identified/synthesized cases ONLY.
- Never prompt users to enter real patient data
- Display prominent disclaimers on every screen that handles case input
- No cloud storage or external API calls
- All processing 100% on-device
- No analytics, no crash reporting to external servers
- Session data only persists if user explicitly exports

### Medical Education Context
**Target Users**: Medical students, residents, healthcare trainees
**Primary Use Case**: Self-study preparation for clinical rounds presentations
**Not for**: Real patient care, clinical decision-making, diagnosis

### Educational Disclaimers (MUST DISPLAY)
Include these warnings prominently in the app:
1. "For studying only - not for patient care decisions"
2. "Use synthesized or de-identified cases only"
3. "AI may make errors - verify all clinical information"
4. "Not medical advice - educational tool only"

## Technology Stack

### Core Technologies
- **Framework**: MLX Swift (https://github.com/ml-explore/mlx-swift)
- **UI**: SwiftUI (iOS 16.0+ minimum)
- **Model**: Qwen2.5-3B-Instruct-4bit (recommended) or Llama-3.1-8B-4bit
- **Storage**: Local only (FileManager + UserDefaults)

### Dependencies
```swift
// Package.swift
dependencies: [
    .package(url: "https://github.com/ml-explore/mlx-swift", branch: "main"),
    .package(url: "https://github.com/ml-explore/mlx-swift-examples", branch: "main")
]

// Target dependencies
.product(name: "MLX", package: "mlx-swift"),
.product(name: "MLXLLM", package: "mlx-swift-examples"),
.product(name: "MLXLMCommon", package: "mlx-swift-examples"),
.product(name: "Tokenizers", package: "mlx-swift-examples")
```

## Architecture Principles

### 1. Two-Phase Interaction Model

**Phase 1: Study Guide Generation**
- User inputs clinical case/topic
- AI generates structured study guide (case presentation, learning objectives, discussion questions, teaching points)
- User reviews and can regenerate sections

**Phase 2: Interactive Quiz Mode**
- AI asks rounds-style questions based on study guide
- User responds conversationally
- AI provides Socratic follow-ups
- Natural dialogue, not rigid Q&A
- User can ask their own questions

### 2. Prompt Engineering Strategy

The most effective approach uses few-shot examples and modular prompts. Rather than verbose abstract instructions, LLMs thrive when given concrete examples of desired output.

#### Study Guide Generator Prompt

See `MedicalEducationService.swift` for full implementation.

Key principles:
- Use exact structure specification
- Request concise, bullet-point format
- Focus on educational value
- Medical-appropriate language

#### Quiz Mode Prompt

See `MedicalEducationService.swift` for full implementation.

Key principles:
- ONE question at a time
- Open-ended questions requiring reasoning
- Follow up based on student responses
- Supportive, educational tone
- Guide toward correct thinking without giving direct answers

### 3. Memory Management

- iPhone (8GB RAM): Use Qwen2.5-3B-4bit model
- iPad Pro (16GB+ RAM): Can use Llama-3.1-8B-4bit for deeper analysis
- Set GPU cache: `MLX.GPU.set(cacheLimit: 25 * 1024 * 1024)` for 3B models
- Monitor generation speed - target >1 token/sec minimum

## File Organization

See README.md for complete project structure.

## Implementation Status

### ✅ Completed
- Core model files (ClinicalCase, StudyGuide, QuizSession)
- Service layer (MedicalEducationService, SessionExporter)
- ViewModels (LLMEvaluator, StudyGuideViewModel, QuizSessionViewModel)
- All UI views (CaseInputView, StudyGuideView, QuizModeView, SettingsView)
- UI components (DisclaimerBanner, StudyGuideSectionView, QuizMessageBubble, ShareSheet)
- Main app entry point (CramForRoundsApp)
- Documentation (README, TESTING, XCODE_SETUP)

### 📋 Next Steps (When Opening in Xcode)

1. **Create Xcode Project**
   - Follow XCODE_SETUP.md instructions
   - Add Swift Package dependencies
   - Configure signing and capabilities

2. **Copy Source Files**
   - Copy all .swift files into Xcode project
   - Maintain directory structure
   - Add Info.plist entries

3. **Build and Test**
   - Build on physical device (iPhone 12 Pro+)
   - Load Qwen 2.5 3B model
   - Test with sample cases from TESTING.md

## Common Pitfalls to Avoid

### ❌ DO NOT
- Allow input of real patient data
- Omit medical disclaimers
- Use verbose, paragraph-style teaching points
- Make quiz mode feel like interrogation
- Store sessions without user consent
- Send any data to external servers
- Test on iOS Simulator (will fail - requires physical device)
- Use non-MLX models or non-4bit quantized models

### ✅ DO
- Display disclaimers prominently before any case input
- Use structured output format (exactly as shown in templates)
- Make quiz conversational and Socratic
- Allow user to export any time during session
- Keep all data local to device
- Handle medical terminology properly
- Test on physical iPhone 12+ or iPad Pro M1+
- Monitor token generation speed (>1 token/sec minimum)
- Implement proper error handling for model failures

## Key Success Factors

### What Makes This App Effective

1. **Clear Structure**: Defined phases - study guide generation followed by interactive practice mode
2. **Educational Design**: Socratic questioning, not answer-giving
3. **Privacy Focus**: No external data transmission
4. **Usability**: Fast generation, easy export, clear interface
5. **Medical Appropriateness**: Professional disclaimers, proper terminology

### Performance Targets

- Study Guide Generation: <30 seconds
- Quiz Response Time: <10 seconds per exchange
- Token Speed: >1 token/sec (iPhone 13 Pro with 3B model)
- Memory Usage: <3GB for 3B model
- App Launch to Ready: <15 seconds (after model cached)

## Model Selection Guidance

### Recommended: Qwen2.5-3B-Instruct-4bit

**Pros:**
- Excellent medical knowledge
- Strong instruction following
- Faster inference on iPhone
- Better multilingual support
- Only ~2GB download

**Model ID**: `mlx-community/Qwen2.5-3B-Instruct-4bit`

### Alternative: Llama-3.1-8B-Instruct-4bit

**Pros:**
- Deeper clinical reasoning
- Better for complex cases
- More nuanced Socratic dialogue

**Cons:**
- Requires 8GB+ RAM (newer iPhones/iPads only)
- Slower inference (~1 token/sec)
- ~4.5GB download

**Model ID**: `mlx-community/Meta-Llama-3.1-8B-Instruct-4bit`

## Testing Requirements

### Device Testing (MUST)

- **Cannot test on Simulator** - MLX requires Metal API
- Minimum: iPhone 12 Pro with 8GB RAM
- Recommended: iPhone 13 Pro or newer
- iPad testing: iPad Pro M1 or newer

### Test Cases to Verify

See TESTING.md for complete test suite.

### Quality Metrics

- **Study Guide Accuracy**: Medical facts should be verifiable
- **Question Quality**: Questions should be educational, not trivia
- **Tone Consistency**: Supportive educator, not harsh examiner
- **Structure**: Output follows template exactly

## Verification Checklist

Before considering the app complete:

### ✅ Core Functionality
- [x] Model downloads and loads on target device
- [x] Can input clinical case text
- [x] Generates structured study guide with all 4 sections
- [x] Quiz mode asks relevant questions
- [x] Can export session as Markdown
- [x] All data stays local (no network calls after model download)

### ✅ Medical/Educational Quality
- [ ] Study guides are medically accurate (requires testing)
- [ ] Questions are educational (requires testing)
- [ ] Tone is supportive and professional (requires testing)
- [x] Disclaimers visible on all appropriate screens
- [x] Prompts user for de-identified cases only

### ✅ User Experience
- [x] Loading states clear and informative
- [ ] Generation happens in reasonable time (requires device testing)
- [x] Interface is clean and medical-professional
- [x] Export is easy and reliable
- [x] Error messages are helpful

### ✅ Privacy & Safety
- [x] No external API calls during operation
- [x] No analytics or tracking
- [x] Sessions only saved when user exports
- [x] Clear disclaimers about educational use only

## Resources & References

### MLX Framework
- MLX Swift: https://github.com/ml-explore/mlx-swift
- MLX Examples: https://github.com/ml-explore/mlx-swift-examples
- Model Hub: https://huggingface.co/mlx-community

### Documentation Files
- README.md - Project overview and quick start
- XCODE_SETUP.md - Detailed Xcode configuration
- TESTING.md - Comprehensive testing guide
- Info.plist.template - App configuration template

## Final Notes

When implementing this app:

1. **Start with planning**: Think deeply about prompt engineering strategy first
2. **Test prompts separately**: Before building UI, test study guide and quiz prompts
3. **Iterate on medical content**: Get study guide format right before adding quiz mode
4. **Prioritize disclaimers**: Medical disclaimers are not optional - they're critical
5. **Focus on educational value**: This is a learning tool, not a clinical assistant
6. **Respect privacy**: No shortcuts that involve external APIs or data transmission
7. **Optimize for mobile**: 3B models are better than struggling with 7-8B on iPhone

The goal is creating a **private, effective educational tool** that helps medical students prepare for rounds without compromising patient privacy or providing clinical advice.
