# Progress

## December 12, 2026 · Phase 1

Implemented the Flutter Web shell and theme settings, the layered Android transfer demo and its seeded fixture, and the local Spring Boot, PostgreSQL and FastAPI foundation. The authenticated OpenAI check passed from Docker, completing the Phase 1 review checklist. [Phase 1 checklist](../phases/01-foundation-and-android-demo.md)

### Verification

| Area | Command or check | Outcome |
|---|---|---|
| Android analysis and tests | `flutter analyze --no-pub` and `flutter test --no-pub --reporter expanded` in `sample-app/` | Analyzer clean. 17 tests passed, including exact-balance, invalid amount and overdraft cases. |
| Android APKs | `flutter build apk --no-pub --debug --target=integration_test/appium_test.dart --target-platform=android-arm64`, then repeat with `--dart-define=TAPTEST_SEED_OVERDRAFT_DEFECT=true` | Both debug APKs built. Compile SDK 37 resolved the AAR compatibility error from the permission plugin. |
| Android smoke | `npm run typecheck`, then `npm run appium:start` and `npm run smoke:android` per build mode | TypeScript passed. Standard build passed both cases with exit 0. Seeded build passed the normal transfer and failed the overdraft assertion with exit 1. A subsequent standard run passed both cases again. |
| Web analysis and tests | `flutter analyze --no-pub` and `flutter test --no-pub --reporter expanded` in `frontend/` | Analyzer clean. Both widget tests passed. |
| Web build and preview | `flutter build web --no-pub --no-wasm-dry-run --no-web-resources-cdn` under the temporary Flutter SDK copy, then `npx --yes serve@14.2.6 -s build/web -l tcp://127.0.0.1:3000 --no-clipboard` | Build succeeded. The in-app browser loaded the dashboard, opened Settings via navigation, retained Dark after reload, and returned to the dashboard via browser Back. |
| Backend build | `./mvnw -q -o package` in `backend/` after resolving Maven dependencies | Packaged successfully. Java target 21, run on JDK 25.0.4.1. |
| AI service | `.venv/bin/python -m unittest discover -s tests -v` | Three tests passed. |
| Local connectivity | `python3 infrastructure/check_services.py` and direct `curl -fsS` requests to `/health`, `/actuator/health/liveness`, and `/actuator/health/readiness` | The initial checker reported all five checks passing. The final curl checks returned HTTP 200 and readiness showed `db` and `aiService` both `UP`. Verified with a temporary native PostgreSQL 18.6 cluster on 55432. Docker 29.9.3 validated the Compose configuration. |
| OpenAI authentication | `.venv/bin/python -m app.provider_check` in `ai-service/` | Exit 2, `status=skipped`, `duration_ms=0`, `http_status=null`, `error_code=missing_api_key`. |

Flutter 3.50.1 and Dart 3.14.0 were used for both clients. Android ran on the Pixel 7 Pro ARM64 emulator with API 37, emulator 37.3.10 and ADB 37.0.3. The worker used Node 26.14.0, npm 11.21.3, Appium 3.9.1, Flutter Integration Driver 2.0.3 and WebdriverIO 10.2.0. The AI service used Python 3.12.16, FastAPI 0.168.0 and OpenAI SDK 2.54.0.

macOS rejected signed compiler snapshots from the Homebrew Flutter SDK during the release web build. The existing temporary SDK copy built the web app with the listed flags, and the static preview served the result. The initial seeded smoke picked up the same-version standard APK already installed on the emulator. Enforcing APK reinstall fixed the fixture switch in both directions.

### Android evidence

Each Appium session first verified the $250.00 fixture balance and Taylor Reed as the recipient.

| Build | Amount | Expected | Observed | Outcome |
|---|---|---|---|---|
| Standard | $20.50 | Transfer complete, $229.50 | Transfer complete, $229.50 | Passed · [screenshot](../evaluation/phase-01/android/standard/TRANSFER-01.png) · [observations](../evaluation/phase-01/android/standard/TRANSFER-01.json) |
| Standard | $250.01 | Insufficient funds., $250.00 | Insufficient funds., $250.00 | Passed · [screenshot](../evaluation/phase-01/android/standard/TRANSFER-04.png) · [observations](../evaluation/phase-01/android/standard/TRANSFER-04.json) |
| Seeded | $20.50 | Transfer complete, $229.50 | Transfer complete, $229.50 | Passed · [screenshot](../evaluation/phase-01/android/seeded/TRANSFER-01.png) · [observations](../evaluation/phase-01/android/seeded/TRANSFER-01.json) |
| Seeded | $250.01 | Insufficient funds., $250.00 | Transfer complete, $250.00 | Expected assertion failure · [screenshot](../evaluation/phase-01/android/seeded/TRANSFER-04.png) · [observations](../evaluation/phase-01/android/seeded/TRANSFER-04.json) |

[Reproduction commands](LOCAL_DEVELOPMENT.md)

### Flutter architecture refinement

Applied the feature-level folder convention to Android Transfer and web Settings. Domain owns entities, use cases, repository interfaces and data source interfaces. Data owns models and both implementations. Presentation receives domain use cases through app startup. The Settings test exercises the data model and repository with an in-memory data source, and the transfer use-case tests verify writes and balance reuse across submissions.

- `flutter analyze --no-pub` and `flutter test --no-pub --reporter expanded` passed in both Flutter apps. Android passed 18 tests and web passed 2.
- `flutter build web --no-pub --no-wasm-dry-run --no-web-resources-cdn` succeeded. The running preview returned HTTP 200 for `/settings` and the rebuilt bundle.
- Both integration APKs rebuilt with the Phase 1 APK commands above. Running `npm run smoke:android` with the standard APK passed both scenarios. With the seeded APK, the $250.01 transfer produced the expected assertion failure and retained the $250.00 balance.

### Docker development stack

Made the root Compose stack the default for PostgreSQL, Spring Boot, FastAPI, and the Flutter Web workspace. PostgreSQL uses the `taptest_taptest_db` named volume and an internal Compose address. The emulator and Appium runner use the host Android SDK and ADB.

- `docker compose up -d --wait postgres` started PostgreSQL 17.12. `docker compose exec -T postgres psql -U taptest -d taptest -Atc 'SHOW server_version;'` returned `17.12`.
- `docker compose up --build -d --wait backend` built Java and Python images and started healthy database, AI and backend containers. Direct `curl -fsS` requests to `http://127.0.0.1:18000/health` and `http://127.0.0.1:18080/actuator/health/readiness` returned `UP`. Backend readiness reported `db` and `aiService` both `UP` after the temporary host services were stopped.
- `docker compose exec -T ai-service python -m unittest discover -s tests -v` passed all three AI-service checks in the container.
- `docker compose exec -T ai-service python -m app.provider_check` ran inside Docker and returned exit 2 with `missing_api_key`.
- `docker compose up --build -d --wait` started the complete stack with all four containers healthy. Nginx returned HTTP 200 for `/settings`, `/main.dart.js`, and `/canvaskit/canvaskit.wasm` with the expected content types. The temporary host web preview was stopped after the Docker checks.

### Final Phase 1 verification

`docker compose exec -T ai-service python -m app.provider_check` returned exit 0 with `status=succeeded`, `http_status=200`, `duration_ms=1414`, and `error_code=null`. The credential is supplied through the gitignored local `.env`.
