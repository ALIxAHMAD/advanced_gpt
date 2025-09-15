# Advanced GPT: Offline Prompt Management & Q&A

Advanced GPT is a powerful desktop application designed to streamline your interactions with a GPT-based Q&A service. It combines offline data storage with 
a clean, modular architecture, allowing you to manage and reuse prompts with ease.
## Key Features

- **Offline Data Storage**: All your categories and prompts are stored locally using Hive, ensuring your data is always available, even without an internet connection.

- **Category-Based Organization**: Easily organize your prompts into custom categories (e.g., "Books," "Math," "Programming") for quick access and efficient management.

- **Reusable Prompts**: Create and save reusable prompt templates, including system, user, and assistant messages, to speed up your Q&A workflow.

- **Intuitive UI**: The user interface is designed for simplicity and efficiency, with clear sections for category management, prompt creation, and real-time Q&A.

- **GPT Integration**: Directly integrate with a GPT Q&A service to send your saved prompts and receive responses within the application.

## Architecture

-   This application is built with a Clean Architecture approach, which promotes a clear separation of concerns, making the codebase more testable, maintainable, and scalable.

-  **Presentation Layer**: Handles the user interface and interactions, and uses Cubit for state management.

-  **Domain Layer**: Contains the core business logic and entities.

- **Data Layer**: Manages data storage and retrieval, including the local Hive database.

## Technologies Used

- **Clean Architecture**: A principled approach to software design.

- **Cubit**: A simple and powerful state management solution for Flutter, based on the BLoC pattern.

- **Hive**: A lightweight and fast key-value database, used for local data storage.

- **dart_openai**: This package is used to interact with the GPT API for the core Q&A functionality.  
## This is app was built for a client and he paid for it 

The Home interface with the Math category selected.
![](screenshots/Screenshot%201.png)
The Home interface with a button to navigate to prompts page.
![](screenshots/Screenshot%202.png)
The prompt interface showing a saved prompt.
![](screenshots/Screenshot%203.png)
A modal dialog for adding a new prompt.
![](screenshots/Screenshot%204.png)
The chat interface with input fields.
![](screenshots/Screenshot%205.png)
The chat interface shows a saved prompt with a rule to 'always responds in Arabic'.
![](screenshots/Screenshot%206.png)
A modal dialog for adding a new category.
![](screenshots/Screenshot%207.png)
A saved answer. (sorry the title doesn't match the content but it was an old testing answer)
![](screenshots/Screenshot%208.png)
Freshly retrieved answer from gpt api. 
![](screenshots/Screenshot%209.png)
