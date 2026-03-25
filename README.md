#PASSWORD MANAGER

#App Flow
The app starts with a Splash Screen
Navigates to the Onboarding Screen for first-time users
Users are required to create a Master Password initially
On subsequent launches, the app skips onboarding and directly opens the Login Screen
Users can simply log in using their master password and access their saved credentials

#UI & Architecture
UI is carefully designed and consistent across the app
Implemented the required navigation experience using the curved navigation bar package from pub.dev
Followed a clean architecture approach:
Widgets are modular and reusable
Services are separated for better scalability
Screens are organized independently for easy maintenance and refactoring

#Features Implemented
Secure Master Password setup & login system
Add, store, and manage login credentials
Integrated Password Generator functionality (simplified version without Bloc for better performance and readability)


