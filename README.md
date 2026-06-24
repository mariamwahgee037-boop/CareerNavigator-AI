# CareerNavigator AI

CareerNavigator AI is a smart career mentor for students in the AI field. It generates personalized, 3-stage roadmaps (Foundation, Specialization, Professional Entry) based on the student's skills and academic year.

## Architecture
- **Frontend**: Built with Flutter for a responsive user interface.
- **Backend**: Powered by FastAPI, utilizing LangChain for intelligent career roadmap generation.

## Resilience
The application includes an intelligent fallback mechanism. If network restrictions prevent API access, the app automatically displays a simulated roadmap, ensuring continuous user engagement.
