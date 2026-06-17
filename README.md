# Peblo StoryQuest 🤖✨

A production-quality children's EdTech application designed to make storytelling interactive, engaging, and educational for kids aged 5–12. Built with Flutter, following the highest standards of mobile architecture and performance.

---

## 🚀 Project Overview

**Peblo StoryQuest** is an interactive story experience where "Pip," a friendly robot AI, narrates stories to children and challenges them with dynamic quizzes to improve comprehension and engagement.

### 🌟 Features
- **Adventure Map:** A visual progression system with 5 unique stories to unlock.
- **My Learning Journey:** A gamified dashboard tracking XP, Levels, Accuracy, and Streak.
- **Achievement System:** 7 unlockable badges to celebrate milestones like "Perfect Score" or "Quiz Master."
- **Leveling System:** Progress from *Beginner* to *Peblo Master* as you earn XP.
- **Dynamic Quiz Engine:** Adaptive data-driven renderer supporting 3-5 options and smart scoring.
- **Offline-First:** All progress, XP, and badges are persisted locally using **Hive**.
- **Pip AI Buddy:** 60 FPS animated character with emotional states reacting to app events.
- **Gamified Feedback:** Haptic pulses, confetti celebrations, and horizontal shake animations.

---

## 🏗 Architecture Overview

The project follows a **Feature-First Clean Architecture**, ensuring high cohesion and low coupling.

### Multi-Story & Gamification Logic
- **StoryBundle Model:** Unified data structure pairing stories with quizzes and metadata.
- **Repository Pattern:** Decoupled data fetching via `IStoryRepository`. This allows the UI to remain agnostic of whether data comes from local storage, a remote API, or AI-generated real-time content.
- **State Management (Riverpod):** Manages the complex reactive state between TTS, Quiz completion, XP gains, and Badge unlocking.
- **Persistence (Hive):** Ensures a seamless offline experience by persisting the `UserProgress` state.

### Folder Structure
- `lib/core/`: Shared services (TTS, Analytics), theme, router, and global widgets.
- `lib/features/story/`: Adventures, Story Map, and Narration logic.
- `lib/features/quiz/`: Adaptive quiz renderer and session summaries.
- `lib/features/progress/`: Gamification dashboard and persistence logic.

---

## ⚡ Performance & Optimization

Targeting **60 FPS** on **3GB RAM Android devices**:
- **RepaintBoundary:** Isolates the complex Pip character animations.
- **Selective Rebuilds:** Riverpod's granular observation ensures only affected widgets rebuild during XP gains.
- **Efficient Assets:** Built entirely with vector-based widgets and standard Flutter primitives.

---

## 🛠 Tech Stack

- **Flutter / Dart**
- **Riverpod** (State Management)
- **Hive** (Local Persistence)
- **Freezed & JSON Serializable** (Data Modeling)
- **GoRouter** (Navigation)
- **Flutter Animate** (Animations)
- **Flutter TTS** (Audio)
- **Confetti & Haptics** (UX)

---

## 🧪 Testing Strategy
- **Unit Tests:** Business logic verification for Notifiers (Progress, Quiz, Story).
- **Widget Tests:** UI flow and responsive layout verification.
- **Integration Readiness:** Repository pattern enables easy mocking for end-to-end testing.

---

## 🤖 AI Usage Disclosure
This project was developed with the assistance of an AI specialized in Flutter and Product Design to ensure best practices in code quality, accessibility, and performance optimizations.
