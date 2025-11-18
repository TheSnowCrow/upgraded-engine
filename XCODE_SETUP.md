# Xcode Project Setup Guide

## Creating the Xcode Project

### Step 1: Create New Project

1. Open Xcode
2. Select **File → New → Project**
3. Choose **iOS → App**
4. Configure the project:
   - **Product Name**: CramForRounds
   - **Team**: Select your development team
   - **Organization Identifier**: com.yourcompany (or your identifier)
   - **Interface**: SwiftUI
   - **Language**: Swift
   - **Storage**: None
   - **Include Tests**: Optional

### Step 2: Add Swift Package Dependencies

1. In Xcode, select **File → Add Package Dependencies**
2. Add the following packages:

**Package 1: MLX Swift**
- URL: `https://github.com/ml-explore/mlx-swift`
- Branch: `main`
- Add to target: CramForRounds

**Package 2: MLX Swift Examples**
- URL: `https://github.com/ml-explore/mlx-swift-examples`
- Branch: `main`
- Products to add:
  - MLXLLM
  - MLXLMCommon
  - Tokenizers

### Step 3: Configure Signing & Capabilities

1. Select your project in the navigator
2. Select the **CramForRounds** target
3. Go to **Signing & Capabilities** tab
4. Add the following capabilities:

**Capability 1: Outgoing Connections (Client)**
- Click **+ Capability**
- Search for "Outgoing Connections"
- Add **Outgoing Connections (Client)**
- This is needed for downloading the model from Hugging Face

**Capability 2: Increased Memory Limit**
- Click **+ Capability**
- Search for "Increased Memory Limit"
- Add capability
- This is needed for running 3-8B parameter models

### Step 4: Configure Build Settings

1. Go to **Build Settings** tab
2. Search for "Other Linker Flags"
3. Add if needed: `-lc++`

### Step 5: Set Minimum Deployment Target

1. In **General** tab
2. Set **Minimum Deployments** to **iOS 16.0**

### Step 6: Add Info.plist Entries

1. Open `Info.plist`
2. Add the following entries:

```xml
<key>NSLocalNetworkUsageDescription</key>
<string>Download medical education AI model from Hugging Face for offline use. This is a one-time download that enables the app to work completely offline.</string>
```

### Step 7: Copy Source Files

Copy all files from this repository into your Xcode project:

1. Create groups in Xcode to match the directory structure:
   - App
   - Models
   - ViewModels
   - Views
   - Views/Components
   - Services
   - Extensions

2. Drag and drop the Swift files into the appropriate groups

### Step 8: Verify Build

1. Select a physical device target (iPhone 12 Pro or newer)
   - **IMPORTANT**: Cannot use Simulator - MLX requires Metal API
2. Build the project: **Cmd + B**
3. Fix any import or dependency issues

## Device Requirements

### Minimum Requirements
- **iPhone**: iPhone 12 Pro or newer (8GB RAM)
- **iPad**: iPad Pro with M1 or newer
- **iOS Version**: 16.0 or later
- **Storage**: 4GB free space (for model download)

### Recommended Devices
- iPhone 13 Pro or newer
- iPhone 15 Pro (best performance)
- iPad Pro M1/M2

## Testing Setup

### Physical Device Testing
1. Connect your iPhone/iPad via cable
2. Select the device in Xcode
3. Ensure device is trusted
4. Run the app: **Cmd + R**

### First Launch
1. App will open with Settings tab
2. Tap "Load Model"
3. Wait 5-15 minutes for initial download (requires WiFi)
4. Model will be cached for future use

## Troubleshooting

### Build Errors

**Error: "No such module 'MLX'"**
- Solution: Ensure MLX Swift package is properly added
- Try: **File → Packages → Reset Package Caches**

**Error: "No such module 'MLXLLM'"**
- Solution: Ensure MLX Swift Examples package is added
- Verify products are selected in package dependencies

**Error: Signing issues**
- Solution: Select your development team in Signing & Capabilities
- May need to change bundle identifier to be unique

### Runtime Errors

**Error: "Metal not available"**
- Solution: Must use physical device, not Simulator
- MLX requires Metal API which Simulator doesn't support

**Error: Model download fails**
- Solution: Ensure WiFi connection
- Check network permissions
- Try different network (some corporate networks block)

**Error: Out of memory**
- Solution: Device may not have enough RAM
- Try Qwen 2.5 3B instead of Llama 8B
- Close other apps before running

## Project Structure in Xcode

```
CramForRounds/
├── App/
│   ├── CramForRoundsApp.swift
│   └── ContentView.swift
├── Models/
│   ├── ClinicalCase.swift
│   ├── StudyGuide.swift
│   └── QuizSession.swift
├── ViewModels/
│   ├── LLMEvaluator.swift
│   ├── StudyGuideViewModel.swift
│   └── QuizSessionViewModel.swift
├── Views/
│   ├── CaseInputView.swift
│   ├── StudyGuideView.swift
│   ├── QuizModeView.swift
│   ├── SettingsView.swift
│   └── Components/
│       ├── DisclaimerBanner.swift
│       ├── StudyGuideSectionView.swift
│       ├── QuizMessageBubble.swift
│       └── ShareSheet.swift
├── Services/
│   ├── MedicalEducationService.swift
│   └── SessionExporter.swift
└── Info.plist
```

## Next Steps

After successful build:

1. ✅ Run on physical device
2. ✅ Load the model (Settings tab)
3. ✅ Test with sample clinical case
4. ✅ Verify study guide generation
5. ✅ Test quiz mode
6. ✅ Test export functionality

## Development Tips

### Faster Development Iteration
- Keep model loaded between runs
- Use breakpoints sparingly (affects generation speed)
- Monitor memory usage in Xcode debugger

### Debugging
- Enable Metal API validation in scheme settings
- Check console for MLX warnings
- Monitor token generation speed

### Performance Profiling
- Use Instruments to check memory usage
- Profile GPU usage with Metal System Trace
- Measure token generation speed
