
# Radan | ردن
Radan is your smart partner in real estate investment. Search, compare, and invest with confidence using AI-powered insights, bridging investors with verified sellers, all in one app built for Saudi Arabia. 


## Features

**Investors**
- Discover properties with search and filters, on a list or map
- Explore nearby services and their distances for every property
- See the expected ROI of each property
- Ask the AI Chatbot any real estate question
- Get personalized recommendations from the AI Assistant Agent
- Compare two properties side by side with AI-powered analysis
- Save your favorite properties for later

**Sellers**
- Create and manage property listings
- Seller profile showing projects and experience

**Admin**
- Review and approve seller registrations by verifying the FAL license

  
## Tech Stack

| Category | Tool | Used for |
|---|---|---|
| App development | FlutterFlow | Building the app screens and logic |
| Backend and database | Supabase | Database, authentication, storage |
| AI | Gemini API | Chatbot, recommendations, property comparison |
| Maps | Google Maps API | Map view and property locations |
| Location | Google Places API | Nearby services around each property |



## Project Structure

## Project Structure

```text
lib/
├── pages/                      # Screens organized by feature
│   ├── authentication/         # Login, profiles
│   ├── investment_ai/          # Chatbot, agent
│   ├── discovery/              # Home, map, details
│   └── seller/                 # Add, edit listings
├── components/                 # Shared UI (navbar, dialogs, forms)
├── custom_code/                # Custom actions & map widget
├── flutter_flow/               # Navigation, theme, helpers
├── auth/                       # Supabase login session
└── backend/
    ├── supabase/               # Database tables & storage
    └── api_requests/           # Gemini & Google Maps API calls
```


## Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Android Studio
- Flutter and Dart plugins
- Git
- Android Emulator or a physical Android device

### Installation & Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/sadeemx1/Radan.git
   ```

2. Navigate to the project directory:
   ```bash
   cd Radan
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Open the project in Android Studio or VS Code.

5. Start an Android emulator or connect your Android device.

6. Run the application:
   ```bash
   flutter run
   ```



## Team

* Sadeem Alharbi
* Raghad Almutairi
* Lamia Almoneef
* Shahad Albarrak

**Supervised by:** Dr. Shatha Altammami
