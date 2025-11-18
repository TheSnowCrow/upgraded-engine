# Cram for Rounds

**AI-Powered Medical Education Study Tool for iOS**

Cram for Rounds is a privacy-focused iOS app that helps medical students and residents prepare for clinical rounds using on-device AI. Generate structured study guides from clinical cases and practice with Socratic-style questioning - all completely offline and private.

---

## 🎯 Features

### 📚 Study Guide Generation
Enter a clinical case and receive a comprehensive study guide with:
- **Case Presentation** - Concise summary in standard medical format
- **Learning Objectives** - 3-5 specific educational goals
- **Discussion Questions** - Open-ended questions for deeper analysis
- **Teaching Points** - Clinical pearls and key takeaways

### 💬 Interactive Quiz Mode
Practice being questioned in rounds-style dialogue:
- Socratic method questioning
- Adaptive follow-up based on your responses
- Ask your own questions anytime
- Natural educational conversation

### 🔒 Complete Privacy
- **100% offline** after initial model download
- No data collection or tracking
- All processing on your device
- No cloud storage or external APIs
- Export sessions for later review

### ⚠️ Educational Use Only
This is a learning tool for medical education, **not for clinical decision-making or patient care**. Always verify information with authoritative sources.

---

## 🚀 Quick Start

### Requirements

**Hardware:**
- iPhone 12 Pro or newer (8GB+ RAM)
- iPad Pro with M1 chip or newer
- 4GB free storage space

**Software:**
- iOS 16.0 or later
- Xcode 15.0+ (for development)
- WiFi connection (for initial model download)

### Installation

#### For Developers

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/CramForRounds.git
   cd CramForRounds
   ```

2. **Open in Xcode**
   ```bash
   open CramForRounds.xcodeproj
   ```

   Or follow the detailed setup in [XCODE_SETUP.md](XCODE_SETUP.md)

3. **Add Swift Package Dependencies**

   In Xcode, add these packages:
   - `https://github.com/ml-explore/mlx-swift` (branch: main)
   - `https://github.com/ml-explore/mlx-swift-examples` (branch: main)

4. **Configure Signing**
   - Select your development team
   - Update bundle identifier if needed

5. **Build and Run**
   - Select a physical iOS device (Simulator won't work - requires Metal API)
   - Run: `Cmd + R`

6. **First Launch**
   - Go to Settings tab
   - Tap "Load Model"
   - Wait 5-15 minutes for initial download
   - Model will be cached for future use

---

## 📖 Usage Guide

### Creating a Study Guide

1. **Enter Clinical Case**
   - Tap "New Case" tab
   - Read the disclaimer
   - Enter a clinical case description
   - Use de-identified or synthesized cases only
   - Tap "Generate Study Guide"

2. **Review Study Guide**
   - Wait 20-30 seconds for generation
   - Review all four sections
   - Export if desired

### Quiz Mode

1. **Start Quiz**
   - From study guide view, tap "Start Quiz Mode"
   - AI will ask first question automatically

2. **Respond**
   - Type your answer or question
   - AI provides Socratic follow-up
   - Continue the dialogue
   - Ask your own questions anytime

3. **Export Session**
   - Tap menu button (top-right)
   - Select "Export Session"
   - Save to Files, share via Messages, etc.

### Example Cases to Try

**Acute MI:**
```
45yo M with crushing substernal chest pain x 30 min, radiating to left arm,
diaphoretic. PMH: HTN, DM2. Vitals: BP 160/95, HR 105.
ECG: ST elevations in II, III, aVF.
```

**Pediatric:**
```
8-month-old with 3 days of fever, irritability, decreased oral intake.
Exam: bulging right tympanic membrane.
```

See [TESTING.md](TESTING.md) for more test cases.

---

## 🏗️ Project Structure

```
CramForRounds/
├── App/
│   ├── CramForRoundsApp.swift      # Main app entry point
│   └── ContentView.swift            # Tab navigation
├── Models/
│   ├── ClinicalCase.swift           # Clinical case data model
│   ├── StudyGuide.swift             # Study guide with parsing
│   └── QuizSession.swift            # Quiz messages and session
├── ViewModels/
│   ├── LLMEvaluator.swift           # MLX framework wrapper
│   ├── StudyGuideViewModel.swift   # Study guide generation logic
│   └── QuizSessionViewModel.swift  # Quiz session management
├── Views/
│   ├── CaseInputView.swift          # Case entry screen
│   ├── StudyGuideView.swift         # Study guide display
│   ├── QuizModeView.swift           # Interactive quiz interface
│   ├── SettingsView.swift           # Model loading and settings
│   └── Components/                   # Reusable UI components
│       ├── DisclaimerBanner.swift
│       ├── StudyGuideSectionView.swift
│       ├── QuizMessageBubble.swift
│       └── ShareSheet.swift
├── Services/
│   ├── MedicalEducationService.swift  # Prompt templates
│   └── SessionExporter.swift          # Markdown export
└── Info.plist.template                # App configuration template
```

---

## 🧠 Technical Architecture

### Core Technologies

- **MLX Swift** - Apple's ML framework for on-device LLM inference
- **SwiftUI** - Native iOS interface
- **iOS 16.0+** - Minimum deployment target
- **No external APIs** - 100% offline after model download

### Recommended Model

**Primary: Qwen 2.5 3B Instruct (4-bit)**
- Model ID: `mlx-community/Qwen2.5-3B-Instruct-4bit`
- Size: ~2GB quantized
- Performance: 2-3 tokens/sec on iPhone 13 Pro
- Best balance of speed and quality

**Alternative: Llama 3.1 8B Instruct (4-bit)**
- Model ID: `mlx-community/Meta-Llama-3.1-8B-Instruct-4bit`
- Size: ~4.5GB quantized
- Performance: ~1 token/sec on iPhone 13 Pro
- Better for complex cases, requires more RAM

### Key Components

**LLMEvaluator** - Wrapper around MLX framework
- Model loading and management
- Token generation with streaming
- Memory optimization
- Error handling

**MedicalEducationService** - Prompt engineering
- Study guide generation prompts
- Quiz mode prompts (initial + follow-up)
- User question handling
- Socratic method implementation

**StudyGuide Model** - Structured data
- Markdown parsing
- Section extraction
- Export to markdown with formatting

---

## 🎓 Prompt Engineering

### Study Guide Generation

The app uses carefully crafted prompts to ensure high-quality output:

```
You are a medical educator helping students prepare for clinical rounds.
Generate a comprehensive study guide based on the clinical case provided.

Output Format (use this exact structure):

## CASE PRESENTATION
[1-2 paragraph concise summary]

## LEARNING OBJECTIVES
1. [Specific, measurable objective]
...

## DISCUSSION QUESTIONS
• [Open-ended question]
...

## TEACHING POINTS
• [Key clinical pearl]
...
```

### Quiz Mode - Socratic Method

Quiz mode uses Socratic questioning:
- ONE question at a time
- Open-ended, requiring reasoning
- Follow-up based on student response
- Hints when stuck, not direct answers
- Supportive, educational tone

See `MedicalEducationService.swift` for full prompts.

---

## 🔐 Privacy & Medical Safety

### Privacy Guarantees

✅ **All processing on-device**
- No cloud APIs
- No external servers
- No data transmission (except initial model download)

✅ **No tracking**
- No analytics
- No crash reporting to external servers
- No user accounts

✅ **Local storage only**
- Sessions not auto-saved
- Export only when user initiates
- Data stays in app sandbox

### Medical Disclaimers

**CRITICAL**: This app displays prominent disclaimers:

⚠️ **For studying only** - not for patient care decisions

⚠️ **Use de-identified cases only** - never enter real patient data

⚠️ **AI may make errors** - verify all clinical information

⚠️ **Not medical advice** - educational tool only

These disclaimers appear:
- On case input screen
- In exported markdown files
- In app settings
- Throughout the interface

---

## 🧪 Testing

### Test on Physical Device Only

**IMPORTANT**: Cannot test on iOS Simulator
- MLX requires Metal API
- Simulator doesn't support Metal
- Must use iPhone 12 Pro or newer

### Quick Test

1. Load Qwen 2.5 3B model
2. Enter a clinical case
3. Verify study guide generates
4. Start quiz mode
5. Test 2-3 exchanges
6. Export session

### Comprehensive Testing

See [TESTING.md](TESTING.md) for:
- Complete test case library
- Performance benchmarks
- Medical accuracy verification
- Privacy testing procedures
- Bug severity classification

### Sample Test Case

```
45yo M with chest pain radiating to left arm, diaphoretic.
PMH: HTN, DM2. ECG: ST elevations II, III, aVF.
```

Expected: Study guide identifying inferior STEMI, appropriate management

---

## ⚡ Performance

### Target Metrics

**Study Guide Generation:**
- iPhone 12 Pro (Qwen 3B): <30 seconds
- iPhone 13 Pro (Qwen 3B): <25 seconds
- iPhone 15 Pro (Qwen 3B): <20 seconds

**Quiz Responses:**
- Short answer (<50 words): <10 seconds
- Medium answer (50-150 words): <15 seconds

**Token Generation Speed:**
- iPhone 12 Pro: >1.0 tokens/sec
- iPhone 13 Pro: >2.0 tokens/sec
- iPhone 15 Pro: >3.0 tokens/sec

**Memory Usage:**
- Qwen 3B: <3GB RAM
- Llama 8B: <6GB RAM

### Optimization Tips

- Use Qwen 3B for best speed/quality balance
- Close other apps before running
- Ensure device not in Low Power Mode
- Model stays loaded between sessions

---

## 🐛 Troubleshooting

### Build Issues

**"No such module 'MLX'"**
- Ensure MLX Swift package is added
- Try: File → Packages → Reset Package Caches

**"Metal not available"**
- Must use physical device, not Simulator
- MLX requires Metal API

### Runtime Issues

**Model download fails**
- Check WiFi connection
- Try different network
- Ensure 4GB+ free storage

**Generation too slow**
- Close other apps
- Use Qwen 3B instead of Llama 8B
- Check device isn't thermal throttling

**Out of memory**
- Device may have insufficient RAM
- Try Qwen 3B model
- Restart device

See [XCODE_SETUP.md](XCODE_SETUP.md) for detailed troubleshooting.

---

## 🗺️ Roadmap

### Phase 1 (Current)
- ✅ Study guide generation
- ✅ Interactive quiz mode
- ✅ Markdown export
- ✅ Complete privacy

### Phase 2 (Planned)
- [ ] Image upload support (X-rays, ECGs)
- [ ] Voice input/output
- [ ] Specialty-specific modes
- [ ] Spaced repetition

### Phase 3 (Future)
- [ ] Apple Watch companion
- [ ] iPad Pencil support
- [ ] macOS version
- [ ] Multi-modal learning

---

## 📚 Documentation

- [README.md](README.md) - This file
- [XCODE_SETUP.md](XCODE_SETUP.md) - Detailed Xcode setup
- [TESTING.md](TESTING.md) - Comprehensive testing guide
- [Info.plist.template](Info.plist.template) - App configuration

---

## 🤝 Contributing

### Guidelines

1. **Medical Accuracy First**
   - Verify all medical information
   - Include disclaimers
   - Cite sources when possible

2. **Privacy is Non-Negotiable**
   - No external APIs
   - No tracking
   - No cloud storage

3. **Code Quality**
   - Follow Swift style guide
   - Document complex logic
   - Include tests

4. **Testing Required**
   - Test on physical device
   - Verify medical accuracy
   - Check privacy compliance

### Pull Request Process

1. Fork the repository
2. Create feature branch
3. Make changes with tests
4. Verify on physical device
5. Submit PR with description

---

## 📄 License

[Your License Here - e.g., MIT License]

---

## ⚖️ Disclaimer

**IMPORTANT MEDICAL DISCLAIMER**

Cram for Rounds is an educational tool for medical students and healthcare professionals to study clinical cases and prepare for rounds presentations. This app is:

✅ **FOR:**
- Medical education and studying
- Self-assessment and practice
- Preparing for clinical rounds
- Learning clinical reasoning

❌ **NOT FOR:**
- Clinical decision-making
- Patient care or diagnosis
- Treatment recommendations
- Medical advice

**Key Points:**
- Always use de-identified or synthesized cases
- Never enter real patient information (HIPAA)
- AI may make errors - verify all information
- Consult authoritative sources for clinical decisions
- Not a substitute for medical training or supervision

By using this app, you acknowledge that it is for educational purposes only.

---

## 📧 Contact

- **Issues**: [GitHub Issues](https://github.com/yourusername/CramForRounds/issues)
- **Email**: your.email@example.com
- **Twitter**: @yourhandle

---

## 🙏 Acknowledgments

- **MLX Team** at Apple for the MLX Swift framework
- **Hugging Face** for model hosting
- **Medical Educators** who provided feedback
- **Open Source Community**

---

## 📊 Project Status

**Current Version**: 1.0.0

**Status**: ✅ Ready for Testing

**Last Updated**: November 2024

---

**Built with ❤️ for medical students preparing for rounds**
