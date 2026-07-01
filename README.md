# Exam Master - Flutter Quiz Starter

This branch adds a minimal Flutter-based MCQ quiz starter app.

Files added:
- lib/main.dart — main app UI and logic
- assets/questions.json — sample questions
- pubspec.yaml — Flutter metadata
- README.md — run instructions

How to run locally:
1. Install Flutter SDK: https://flutter.dev/docs/get-started/install
2. Clone the repo and fetch this branch:
   git clone https://github.com/akashkumarprajapati6833-dev/Exam-Master-.git
   cd Exam-Master-
   git fetch origin quiz-starter
   git checkout quiz-starter
3. Get packages and run:
   flutter pub get
   flutter run

What's included:
- 10 sample MCQ questions in assets/questions.json
- Single-screen quiz flow with immediate feedback (green/red), explanation shown after answering, and a final score screen.

Next steps I can take if you want:
- Create a Pull Request to merge into `main`.
- Add CI to build APK and run tests.
- Convert UI texts to Hindi and add localization.
