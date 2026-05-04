# InnerLight App Architecture (Simple Overview)

This document explains what the app does in plain language, showing the user journey and behavior clearly without code details.

## 1. App purpose

InnerLight is a personal development app that helps people understand themselves through cognitive and personality assessments, then provides ongoing AI-powered guidance. The app helps users:
- sign in securely through email/password or Google
- take one-time intelligence and personality tests to establish their baseline
- chat with an AI assistant that uses their test results for personalized advice
- receive tailored insights and recommendations based on their unique profile

## 2. Sign-in and user access flow

At launch, the user sees one screen:
- if already signed in: dashboard appears
- if not signed in: sign-in/sign-up screen appears

For new users, a setup process creates a user profile with name, email, and basic stats. Returning users land directly into their personalized dashboard.

## 3. Main dashboard experience

Once signed in, users are shown a control center with:
- access to take intelligence and personality tests (one-time only)
- AI chatbot for personalized conversations
- test results and cognitive metrics
- account settings and sign-out button

The dashboard serves as the hub for accessing tests and the AI assistant.

## 4. Test and game flows

### Intelligence test flow

This one-time assessment includes 4 games that establish the user's cognitive baseline:
1. **Raven-style visual reasoning**: 5 puzzles, each showing a pattern with one missing piece. Users choose the right option from context-aware choices.
2. **Fluid intelligence**: short pattern/logic problems with multiple-choice answers.
3. **Digit span**: the app shows a number sequence one digit at a time, tells the user whether to recall it forward or backward, then the user enters the sequence.
4. **N-back memory game**: a standard working-memory challenge.

Each game runs once during the initial assessment. At the end, the app calculates a combined score, estimates an IQ range, and permanently saves the result. Users cannot retake this test.

### Personality test flow

This one-time questionnaire asks multiple-choice introspective questions to understand the user's personality traits. After completion, it assigns a personality profile and permanently saves the results. Users cannot retake this test.

## 5. AI Chatbot

The core feature of InnerLight is an intelligent AI assistant powered by Google's Gemini 1.5 Flash model. The chatbot:

- Has access to the user's saved intelligence and personality test results
- Provides personalized responses based on the user's unique cognitive and personality profile
- Offers unlimited conversations with no message limits
- Gives tailored advice, insights, and recommendations
- Helps users understand themselves better using their test data as context

The chatbot automatically incorporates the user's test results into every response, making conversations highly personalized and relevant.

## 6. Language and customization

InnerLight supports multiple languages, so users can switch the app interface at any time. The app respects selected language and automatically adjusts text throughout the experience, including in the AI chatbot responses.

## 7. Saving and syncing

With an internet connection, the app saves:
- user profile data (name, email, timezone)
- one-time test results and cognitive/personality metrics
- chat history with the AI assistant

Sync is automatic, so users can continue conversations on another device after signing in.

## 8. Error and progress feedback

The app shows clear messages for:
- loading states at startup
- authentication errors (wrong password, existing account, etc.)
- submission errors when saving test results
- AI response loading states

The interface uses progress indicators and confirmation notices so users know what is happening.

## 9. User journey summary

1. Open app
2. Authenticate (email/password or Google)
3. Enter dashboard
4. Take one-time intelligence and personality tests (if not completed)
5. Chat with AI assistant using personalized context from test results
6. Receive tailored insights and guidance based on unique profile
7. Continue conversations indefinitely for ongoing personal development

## 10. Built to be safe and future-ready

InnerLight keeps data organized by user and supports a load pattern where the application checks whether a profile exists and creates one if needed. The AI chatbot architecture allows for future enhancements while maintaining the core personalized experience based on test results.