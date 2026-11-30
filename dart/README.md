# Username Profanity API - Dart/Flutter Client

Username Profanity flags offensive or inappropriate usernames before they reach your database. Send any candidate handle to receive a clear true or false profanity check result; paid plans add the matched words and categories, reserved-name and contact-detail checks, a masked version of the username and a single allowed verdict.

[![pub package](https://img.shields.io/pub/v/apiverve_usernameprofanity.svg)](https://pub.dev/packages/apiverve_usernameprofanity)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Username Profanity API](https://apiverve.com/marketplace/usernameprofanity?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_usernameprofanity: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_usernameprofanity/apiverve_usernameprofanity.dart';

void main() async {
  final client = UsernameprofanityClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'username': 'b00bs'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "username": "b00bs",
    "isProfane": true,
    "matchedWords": [
      "boob"
    ],
    "categories": [
      "sexual"
    ],
    "isReserved": false,
    "reservedTerm": null,
    "contactInfo": [],
    "censored": "b***s",
    "isAllowed": false
  }
}
```

## API Reference

- **API Home:** [Username Profanity API](https://apiverve.com/marketplace/usernameprofanity?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/usernameprofanity](https://docs.apiverve.com/ref/usernameprofanity?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
