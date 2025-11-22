# What Should I Eat With What?

A Flutter 3.x app that helps users decide which foods pair well together and suggests meals from items they already have. Architecture uses simple MVVM with Provider and SharedPreferences persistence.

## Features
- Pantry input: add/remove items and mock "Scan Fridge" to auto-fill sample items
- AI suggestions: send pantry to service and display pairings with explanations
- Pairing details: components as chips, explanation, and a mock "Quick Recipe"

## Architecture
- Pattern: MVVM (simple)
- State: Provider (`ChangeNotifier` viewmodels)
- Storage: SharedPreferences

## Project Structure
```
lib/
  models/
    pairing.dart
  viewmodels/
    pantry_viewmodel.dart
    pairings_viewmodel.dart
  views/
    home_screen.dart
    pairing_detail_screen.dart
  widgets/
    component_chips.dart
    suggestion_card.dart
  services/
    ai_service.dart
    storage_service.dart
  utils/
    constants.dart
main.dart
```

## Build and Run
1. Install Flutter 3.x
2. Fetch deps: `flutter pub get`
3. Run: `flutter run`

## State Management
- `PantryViewModel`: manages pantry list, persistence, and mock scanning
- `PairingsViewModel`: calls AI service and stores suggestions

## Local Storage
- `StorageService` wraps SharedPreferences using key `pantry_items`

## AI Service and TRAE Integration
- File: `lib/services/ai_service.dart`
- Current implementation returns mock results.
- Replace the TODO section with a TRAE API call. Example approach:
  - Endpoint: `POST /v1/pairings`
  - Request body: `{ "pantry": ["chicken", "garlic", "tomato"] }`
  - Response: JSON array of objects `{ title, components[], explanation }`
  - Parse into `Pairing` with `Pairing.fromJson`

### Example Request
```
POST https://YOUR_TRAE_BASE_URL/v1/pairings
Content-Type: application/json
Authorization: Bearer YOUR_TOKEN

{
  "pantry": ["chicken", "garlic", "tomato", "olive oil"]
}
```

### Example Response
```
[
  {
    "title": "Garlic Chicken with Tomato Salsa",
    "components": ["chicken", "garlic", "tomato", "olive oil"],
    "explanation": "Savory garlic complements chicken while tomato adds brightness."
  }
]
```

## Sample Prompt for the AI Model
Use this prompt with TRAE AI to generate pairings:

```
You are a culinary pairing assistant. Given a list of pantry items, propose 3–6 meal or pairing ideas.
Return ONLY JSON: an array of objects with fields:
- title: string
- components: array of strings (ingredients used)
- explanation: string (why they pair well)
Constraints:
- Prefer items present in the pantry; you may add common staples.
- Keep titles concise and appetizing.
- Keep explanations under 200 characters.
Example input pantry: ["chicken", "garlic", "tomato", "olive oil"]
```

## Additional Prompt (ready to copy)
```
SYSTEM: You are an expert chef and food scientist.

USER: Generate food pairings from this pantry: {{PANTRY_JSON_ARRAY}}
Output strictly JSON array. Each item must include:
{
  "title": "string",
  "components": ["string", ...],
  "explanation": "string"
}
Rules:
- Favor pantry items; add only common staples if needed.
- Avoid brand names and niche ingredients.
- Limit explanation to one sentence.
- Return 3–6 items.
```
