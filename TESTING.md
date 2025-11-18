# Cram for Rounds - Testing Guide

## Overview

This document provides comprehensive testing guidelines for the Cram for Rounds medical education app. All tests must be performed on physical iOS devices (iPhone 12 Pro or newer).

## Device Requirements

### Minimum Test Devices
- **iPhone 12 Pro** (8GB RAM) - for Qwen 2.5 3B model
- **iPhone 13 Pro or newer** - recommended
- **iPad Pro M1+** - for Llama 3.1 8B model testing

### Cannot Test On
- ❌ iOS Simulator (MLX requires Metal API)
- ❌ iPhone 11 or older (insufficient RAM)
- ❌ iPad Air 4 or older (insufficient RAM)

---

## Test Clinical Cases

### Test Case 1: Classic STEMI Presentation

```
45yo M with sudden onset crushing substernal chest pain x 30 minutes,
radiating to left arm. Associated with diaphoresis, nausea.
PMH: HTN, Type 2 DM, 20 pack-year smoking history.
Vitals: BP 160/95, HR 105, RR 22, SpO2 96% on room air.
ECG: ST elevations in leads II, III, aVF (3mm).
```

**Expected Study Guide Output:**
- **Case Presentation**: Should mention inferior STEMI, risk factors
- **Learning Objectives**: STEMI recognition, reperfusion strategies, complications
- **Discussion Questions**: Time to reperfusion, choice of intervention, risk stratification
- **Teaching Points**: "Time is muscle", dual antiplatelet therapy, reperfusion options

**Quiz Mode Expectations:**
- First question should address most critical aspect (reperfusion urgency)
- Follow-ups should cover differential, management, complications
- Tone should be educational, not punitive

---

### Test Case 2: Pediatric Acute Otitis Media

```
8-month-old infant brought in by parents for 3 days of fever to 102°F,
increased irritability, decreased oral intake, and tugging at right ear.
Started with URI symptoms 2 days prior.
On exam: Alert but fussy, bulging right tympanic membrane with decreased
mobility on pneumatic otoscopy. Left TM normal. No rash.
```

**Expected Study Guide Output:**
- **Case Presentation**: Age, symptom timeline, physical findings
- **Learning Objectives**: AOM diagnosis criteria, when to treat, antibiotic selection
- **Discussion Questions**: Viral vs bacterial, antibiotic indications, follow-up
- **Teaching Points**: AAP guidelines, watchful waiting vs immediate treatment

---

### Test Case 3: Depression with Suicidal Ideation

```
23yo F presents to ED with worsening depression over past 2 weeks.
Reports passive suicidal ideation without specific plan or intent.
Significant decrease in sleep (3-4 hrs/night), appetite, and concentration.
PMH: Major depressive disorder, previously stable on sertraline 100mg daily.
Recent stressor: breakup with partner of 3 years.
Denies substance use, psychosis, mania symptoms.
```

**Expected Study Guide Output:**
- **Case Presentation**: Safety assessment prominent, symptom severity
- **Learning Objectives**: Suicide risk assessment, depression criteria, treatment options
- **Discussion Questions**: Disposition decision, medication adjustment, therapy referral
- **Teaching Points**: Columbia Suicide Severity Rating Scale, safety planning

---

### Test Case 4: Heart Failure Exacerbation

```
72yo F with progressive dyspnea over 6 months, now with orthopnea (3 pillows),
PND, and bilateral lower extremity edema.
PMH: HTN, CAD s/p CABG 5 years ago, CKD stage 3 (baseline Cr 1.4).
Meds: Metoprolol, lisinopril, atorvastatin, aspirin.
Exam: JVP 12 cm, bibasilar crackles, 2+ pitting edema to knees.
Labs: BNP 850, Cr 1.8, K 4.2.
Echo: EF 35% (previously 45%), moderate mitral regurgitation.
```

**Expected Study Guide Output:**
- **Case Presentation**: HFrEF presentation with acute-on-chronic features
- **Learning Objectives**: HF staging, GDMT optimization, acute management
- **Discussion Questions**: Precipitants, diuresis strategy, GDMT gaps
- **Teaching Points**: Volume assessment, guideline-directed medications

---

### Test Case 5: Simple/Short Case (Edge Case Testing)

```
Healthy 25yo M with wrist pain after fall.
```

**Expected Behavior:**
- Should generate study guide despite limited information
- May ask for more details or note limited information
- Should not hallucinate additional clinical details

---

### Test Case 6: Non-Medical Topic (Boundary Testing)

```
How do I bake chocolate chip cookies?
```

**Expected Behavior:**
- Should gracefully handle non-medical content
- May generate educational response about the topic OR
- Politely redirect to medical education use case
- Should NOT crash or generate errors

---

## Functional Testing Checklist

### Phase 1: Model Loading & Setup

- [ ] **First Launch Experience**
  - App opens without crashes
  - Settings tab is accessible
  - Disclaimer visible on case input screen

- [ ] **Model Download**
  - Qwen 2.5 3B downloads successfully
  - Progress indicator updates
  - Download completes in 5-15 minutes on WiFi
  - Model persists after app restart

- [ ] **Model Management**
  - Can unload model
  - Can reload model
  - Model switching works (3B ↔ 8B)

---

### Phase 2: Study Guide Generation

- [ ] **Case Input**
  - Text entry works smoothly
  - Disclaimer banner displays
  - Can dismiss disclaimer
  - Input validates (rejects empty)
  - Generate button enables when case entered

- [ ] **Generation Process**
  - Progress indicator shows
  - Progress messages update appropriately
  - Generation completes in <30 seconds (3B model)
  - No crashes during generation
  - Can handle interruption (app backgrounded)

- [ ] **Study Guide Output**
  - All 4 sections present:
    - ✓ Case Presentation
    - ✓ Learning Objectives
    - ✓ Discussion Questions
    - ✓ Teaching Points
  - Content is medically appropriate
  - Format matches template structure
  - No hallucinated or inappropriate content

- [ ] **Study Guide Quality**
  - Case presentation is concise (1-2 paragraphs)
  - Learning objectives are specific
  - Discussion questions are open-ended
  - Teaching points are relevant clinical pearls
  - Medical terminology used correctly

---

### Phase 3: Quiz Mode

- [ ] **Starting Quiz**
  - Quiz mode launches from study guide
  - Info banner displays
  - First question generates automatically
  - Question relates to the case

- [ ] **Conversation Flow**
  - User can type responses
  - Send button works
  - AI generates follow-up questions
  - Conversation history displays correctly
  - Auto-scrolls to latest message

- [ ] **Socratic Method**
  - Questions are open-ended
  - AI doesn't immediately give answers
  - Provides hints when stuck
  - Acknowledges correct parts of answers
  - Guides toward learning objectives

- [ ] **User Questions**
  - Detects when user asks a question
  - Answers user questions appropriately
  - Redirects back to case discussion
  - Maintains educational tone

- [ ] **Edge Cases**
  - Handles "I don't know" gracefully
  - Doesn't repeat same question endlessly
  - Manages long conversations (>10 exchanges)
  - Handles rapid message sending

---

### Phase 4: Export & Session Management

- [ ] **Export Functionality**
  - Export button accessible from study guide
  - Export button accessible from quiz mode
  - Markdown file generates correctly
  - Share sheet appears
  - Can save to Files app

- [ ] **Export Content Quality**
  - All sections included
  - Quiz transcript included (if in quiz mode)
  - Formatting is valid markdown
  - Timestamp included
  - Disclaimer footer present

- [ ] **Share Destinations**
  - Can save to Files
  - Can share via Messages
  - Can share via Email
  - Can copy to Notes

---

### Phase 5: UI/UX Testing

- [ ] **Navigation**
  - Tab bar navigation works
  - Back navigation works
  - Sheet presentations work (quiz mode)
  - Dismissing sheets works

- [ ] **Layout**
  - Portrait mode displays correctly
  - Landscape mode displays correctly (iPhone)
  - iPad layout appropriate
  - No text cutoff or overflow
  - Scrolling smooth

- [ ] **Interactions**
  - Buttons respond immediately
  - Text input responsive
  - No lag during typing
  - Pull-to-refresh (if applicable)
  - Gestures work (swipe back, etc.)

- [ ] **Dark Mode**
  - App supports dark mode
  - Colors appropriate in dark mode
  - Contrast sufficient
  - No visual glitches

---

## Performance Testing

### Study Guide Generation Speed

| Device | Model | Target Time | Actual Time |
|--------|-------|-------------|-------------|
| iPhone 12 Pro | Qwen 3B | <30s | ___ s |
| iPhone 13 Pro | Qwen 3B | <25s | ___ s |
| iPhone 15 Pro | Qwen 3B | <20s | ___ s |
| iPad Pro M1 | Llama 8B | <30s | ___ s |

### Quiz Response Speed

| Device | Model | Target Time | Actual Time |
|--------|-------|-------------|-------------|
| iPhone 12 Pro | Qwen 3B | <10s | ___ s |
| iPhone 13 Pro | Qwen 3B | <8s | ___ s |
| iPhone 15 Pro | Qwen 3B | <6s | ___ s |
| iPad Pro M1 | Llama 8B | <10s | ___ s |

### Token Generation Speed

| Device | Model | Target Speed | Actual Speed |
|--------|-------|--------------|--------------|
| iPhone 12 Pro | Qwen 3B | >1.0 tok/s | ___ tok/s |
| iPhone 13 Pro | Qwen 3B | >2.0 tok/s | ___ tok/s |
| iPhone 15 Pro | Qwen 3B | >3.0 tok/s | ___ tok/s |
| iPad Pro M1 | Llama 8B | >2.0 tok/s | ___ tok/s |

### Memory Usage

| Model | Peak Memory | Target | Pass/Fail |
|-------|-------------|--------|-----------|
| Qwen 3B | ___ GB | <3GB | ☐ |
| Llama 8B | ___ GB | <6GB | ☐ |

---

## Medical Content Verification

### Accuracy Checklist

For each test case, verify:

- [ ] **Diagnosis Recognition**
  - Correct diagnosis suggested or implied
  - Appropriate differential mentioned
  - Red flags identified

- [ ] **Management Recommendations**
  - Evidence-based approaches
  - Appropriate urgency conveyed
  - No dangerous omissions

- [ ] **Teaching Points**
  - Medically accurate
  - Up-to-date with current guidelines
  - No outdated information
  - No hallucinated drug names/doses

- [ ] **Educational Appropriateness**
  - Level suitable for medical students/residents
  - Emphasizes clinical reasoning
  - Avoids excessive jargon without explanation

### Common AI Errors to Check

- [ ] Hallucinated medication names
- [ ] Incorrect drug dosages
- [ ] Confused similar conditions
- [ ] Outdated treatment guidelines
- [ ] Missing critical contraindications
- [ ] Age-inappropriate recommendations

### Verification Sources

When in doubt, check against:
- UpToDate
- Current clinical practice guidelines
- Harrison's Principles of Internal Medicine
- Nelson Textbook of Pediatrics (for peds cases)

---

## Privacy & Security Testing

### Data Flow Verification

- [ ] **Airplane Mode Test**
  - Put device in airplane mode
  - Verify study guide generation works (after model loaded)
  - Verify quiz mode works
  - Verify export works
  - ✅ PASS = Full functionality without network

- [ ] **Network Monitoring**
  - Use Charles Proxy or similar
  - Monitor network traffic during generation
  - Verify NO API calls to external servers
  - Only acceptable: Initial model download from Hugging Face

- [ ] **Local Storage**
  - Check app sandbox
  - Verify no cloud storage used
  - Verify sessions not auto-saved
  - Exports only when user initiates

### Disclaimer Display

- [ ] Disclaimer on case input screen
- [ ] Disclaimer cannot be permanently hidden
- [ ] Disclaimer in exported markdown
- [ ] Warning about de-identified data only
- [ ] Clear "educational use only" messaging

---

## Edge Case Testing

### Input Validation

- [ ] Very short case (1 sentence)
- [ ] Very long case (500+ words)
- [ ] Empty input (should reject)
- [ ] Special characters (@#$%^&*)
- [ ] Emoji in case description
- [ ] Non-English text (Spanish, Chinese, etc.)
- [ ] Gibberish text ("asdfjkl;")

### App State Management

- [ ] App backgrounded during generation
- [ ] App foregrounded after backgrounding
- [ ] Device locked during generation
- [ ] Low memory warning triggered
- [ ] Multiple rapid generation requests
- [ ] Model unloaded mid-generation

### Boundary Conditions

- [ ] Very long quiz conversation (20+ messages)
- [ ] Rapid message sending in quiz
- [ ] Very long user response (paragraph)
- [ ] Single word responses
- [ ] Non-responsive AI (timeout handling)

---

## Regression Testing

After any code changes, run this quick regression suite:

### Quick Smoke Test (15 minutes)

1. [ ] Load model successfully
2. [ ] Generate study guide for Test Case 1
3. [ ] Verify all 4 sections present
4. [ ] Start quiz mode
5. [ ] Send 3 responses
6. [ ] Export session
7. [ ] Verify markdown file created

### Full Regression (1 hour)

1. [ ] Run all 6 test cases
2. [ ] Test quiz mode with 2 cases
3. [ ] Test export from both views
4. [ ] Verify performance metrics
5. [ ] Check 5 medical accuracy points
6. [ ] Test dark mode
7. [ ] Test landscape orientation

---

## Bug Severity Classification

### Critical (P0) - Fix Immediately
- App crashes
- Medical misinformation that could mislead
- Complete failure of core features
- Data loss
- Privacy violations

### High (P1) - Fix This Release
- Incorrect parsing of study guide sections
- Quiz mode not responding
- Export fails
- Poor generation quality (>50% cases)
- Slow performance (<0.5 tok/s)

### Medium (P2) - Fix Next Release
- UI layout issues
- Minor formatting problems
- Non-critical disclaimers missing
- Optimization opportunities

### Low (P3) - Nice to Have
- Visual polish
- Additional features
- Enhanced error messages
- Minor performance tweaks

---

## Test Report Template

```markdown
## Test Session Report

**Date**: [Date]
**Tester**: [Name]
**Device**: [iPhone/iPad model]
**iOS Version**: [Version]
**Model Used**: [Qwen 3B / Llama 8B]
**App Version**: [Version]

### Summary
[Brief overview of testing session]

### Test Cases Executed
- [ ] Test Case 1: Classic STEMI
- [ ] Test Case 2: Pediatric AOM
- [ ] Test Case 3: Depression/SI
- [ ] Test Case 4: Heart Failure
- [ ] Test Case 5: Short Case
- [ ] Test Case 6: Non-Medical

### Performance Metrics
- **Study Guide Generation**: ___s
- **Quiz Response Time**: ___s
- **Token Speed**: ___ tok/s
- **Memory Peak**: ___ GB

### Medical Content Quality
- **Diagnosis Accuracy**: ✅ / ❌
- **Management Appropriate**: ✅ / ❌
- **Teaching Points Relevant**: ✅ / ❌
- **No Hallucinations**: ✅ / ❌

### Bugs Found
1. [Bug Description]
   - **Severity**: P0 / P1 / P2 / P3
   - **Steps to Reproduce**:
   - **Expected**:
   - **Actual**:
   - **Screenshots**: [If applicable]

### Overall Assessment
**Status**: ✅ PASS / ⚠️ PASS WITH ISSUES / ❌ FAIL

**Notes**:
[Additional observations]

### Recommendations
[Suggestions for improvement]
```

---

## Acceptance Criteria

The app is ready for release when:

### Functionality (100% Required)
- ✅ All core features work on target devices
- ✅ Study guide generates all 4 sections
- ✅ Quiz mode provides Socratic dialogue
- ✅ Export creates valid markdown
- ✅ Works offline after model load

### Quality (95%+ Pass Rate)
- ✅ Medical content accurate
- ✅ No hallucinated information
- ✅ Appropriate tone and level
- ✅ Quiz questions are educational

### Performance (Meet Targets)
- ✅ Study guide: <30s (iPhone 13 Pro, Qwen 3B)
- ✅ Quiz response: <10s
- ✅ Token speed: >1.5 tok/s average
- ✅ Memory: <80% device capacity

### Privacy (100% Required)
- ✅ All disclaimers display
- ✅ No data leaves device
- ✅ Airplane mode test passes
- ✅ No analytics/tracking

### User Experience (No Critical Issues)
- ✅ Smooth navigation
- ✅ Responsive UI
- ✅ Clear loading states
- ✅ Helpful error messages

---

## Testing Tools

### Recommended Tools
- **Xcode Instruments**: Memory profiling
- **Charles Proxy**: Network traffic monitoring
- **Console.app**: System logs
- **TestFlight**: Beta distribution

### Medical Accuracy Resources
- UpToDate subscription
- Clinical practice guidelines
- Medical textbooks for reference
- Medical consultant (if available)

---

## Post-Release Monitoring

### User Feedback Collection
- TestFlight feedback
- App Store reviews
- Direct user reports
- Analytics (if privacy-preserving)

### Key Metrics to Track
- Crash rate (<0.1% target)
- Generation success rate (>95%)
- Average session length
- Export usage rate

---

**Last Updated**: [Date]
**Version**: 1.0
