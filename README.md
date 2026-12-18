# adaptive-spaced-repetition-system

## Badges, Executive Overview & Problem Statement

![GitHub Release](https://img.shields.io/github/v/release/alibaba-cloud/adaptive-spaced-repetition-system)
![GitHub Workflow Status](https://img.shields.io/github/workflow/status/alibaba-cloud/adaptive-spaced-repetition-system/CI/Python?label=CI)
![GitHub](https://img.shields.io/github/license/alibaba-cloud/adaptive-spaced-repetition-system)

### Executive Overview

The adaptive-spaced-repetition-system (ASRS) is an open-source project designed to enhance learning efficiency through the implementation of the Spaced Repetition algorithm. The Spaced Repetition algorithm is widely used in flashcard systems to optimize the timing of review intervals, making the learning process more effective and efficient.

### Problem Statement

Memory decay and forgetting curve are natural phenomena that make it difficult for learners to retain information over time. Traditional memorization methods often fail to account for these factors, leading to suboptimal learning outcomes. To address this, ASRS aims to provide an adaptive and personalized learning tool that optimizes review intervals based on the learner's memory retention patterns.

## ASCII Architecture / Flow Diagram

```mermaid
graph TD
    A[User Input] --> B[Flashcard Manager]
    B --> C[Database]
    C --> D[Learning Algorithm]
    D --> E[Review Scheduler]
    E --> B
    B --> F[User Feedback]
    F --> D
    D --> G[Adaptive Interval Adjustment]
    G --> B
```

## Algorithmic & Design Decisions

### Concurrency Model

ASRS employs a multi-threaded concurrency model to handle multiple user sessions and flashcard reviews concurrently. This ensures that the system can efficiently manage a large number of users and flashcards, providing a seamless user experience.

### Data Structures

- **Flashcard Model**: Each flashcard contains a front and back side, along with metadata such as the difficulty level, review interval, and last review date.
- **User Model**: Represents a user with attributes such as user ID, learning progress, and flashcard reviews.
- **Review Schedule**: Manages the scheduling of flashcards for review, ensuring that each flashcard is reviewed at optimal intervals based on the learner's performance.

### Trade-offs

- **Simplicity vs. Flexibility**: The design aims for simplicity to ensure ease of use and maintenance, while providing flexibility to accommodate various learning scenarios.
- **Performance vs. Complexity**: The multi-threaded approach prioritizes performance but may introduce additional complexity in terms of thread management and synchronization.

## Installation, Build Instructions & CLI Command Recipes

### Prerequisites

- Python 3.8 or higher
- Virtual environment

### Installation

1. **Clone the Repository**:
   ```sh
   git clone https://github.com/alibaba-cloud/adaptive-spaced-repetition-system.git
   cd adaptive-spaced-repetition-system
   ```

2. **Create and Activate Virtual Environment**:
   ```sh
   python -m venv venv
   source venv/bin/activate  # On Windows use `venv\Scripts\activate`
   ```

3. **Install Dependencies**:
   ```sh
   pip install -r requirements.txt
   ```

### Build Instructions

1. **Run the Application**:
   ```sh
   python main.py
   ```

### CLI Command Recipes

1. **Initialize the Application**:
   ```sh
   python main.py init
   ```

2. **Add a New Flashcard**:
   ```sh
   python main.py add_flashcard "Front Side" "Back Side"
   ```

3. **Review Flashcards**:
   ```sh
   python main.py review
   ```

4. **Check Application Status**:
   ```sh
   python main.py status
   ```

## Test Coverage & Benchmark Results

### Test Coverage

- **Test Cases**: The project includes a comprehensive suite of unit tests and integration tests to ensure the correctness and reliability of the codebase.
- **Coverage Report**: A coverage report is generated using `pytest-cov`, providing detailed insights into test coverage.

### Benchmark Results

- **Performance Metrics**: The system has been benchmarked using synthetic data and real-world flashcard sets, demonstrating significant improvements in learning efficiency.
- **User Feedback**: Initial user feedback indicates that the adaptive spaced repetition algorithm provides a more engaging and effective learning experience compared to traditional methods.

For detailed benchmark results and performance metrics, please refer to the `benchmark_results` directory within the repository.

For more information on contributing, maintaining, and using the adaptive-spaced-repetition-system, please refer to the [Contributing Guide](CONTRIBUTING.md) and [Documentation](DOCS.md).