# Support Knowledge Assistant – Knowledge Base Integration (Task 02)

## 1. Project Introduction
This project is part of the Artificial Intelligence Internship (Task 02).
It implements a working support knowledge assistant (`assistant.ps1`) that retrieves relevant records from `practice-data.csv` and strictly constrains responses to verified evidence.

## 2. Grounding & Abstention Policy
- **`answer` / `route to support`:** Retrieves matching records from the knowledge base and cites the exact `case_id` and `reference_answer`.
- **`abstain`:** Blocks unverified or privacy-sensitive requests (e.g., `CASE-0003`) from generating answers.

## 3. Input Data & Original-to-Output Workflow
- **Original Inputs (`practice-data.csv` & `data-dictionary.csv`):** Kept completely unmodified with 24 synthetic records and 5 fields.
- **Generated Outputs:** `assistant.ps1`, `validation-template.csv`, `evidence.png`, and `README.md`.

## 4. Tools Used
- Visual Studio Code, Windows PowerShell, CSV, Markdown

## 5. Assumptions & Limitations
- Empty or missing queries return an explicit validation error and are never silently replaced.
- Uses exact-match retrieval over a static 24-record synthetic dataset rather than a live LLM or production database.

## 6. Setup & How to Reproduce
1. Open the `AI-Knowledge-Assistant-Task02` folder in Visual Studio Code.
2. Run `powershell -ExecutionPolicy Bypass -File assistant.ps1` in the terminal.
3. Verify outputs against `validation-template.csv` and `evidence.png`.
