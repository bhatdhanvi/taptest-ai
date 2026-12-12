# Run TapTest AI locally

## Start the Docker stack

Start Docker Desktop and run this command from the repository root.

```sh
docker compose up --build -d --wait
docker compose ps
```

| Service | Address |
|---|---|
| Flutter Web workspace | [http://127.0.0.1:3001](http://127.0.0.1:3001) |
| Spring Boot readiness | [http://127.0.0.1:18080/actuator/health/readiness](http://127.0.0.1:18080/actuator/health/readiness) |
| FastAPI health | [http://127.0.0.1:18000/health](http://127.0.0.1:18000/health) |
| PostgreSQL 17 | `postgres:5432` on the Compose network |

Compose builds the Flutter bundle in Docker and serves it through Nginx. The web server handles direct routes such as `/settings`. The backend waits for PostgreSQL and FastAPI to become healthy. The PostgreSQL named volume retains data across container restarts. [Compose startup order](https://docs.docker.com/compose/how-tos/startup-order/)

Defaults work without a local `.env`. Use [.env.example](../.env.example) as the template for overrides in a gitignored root `.env`. If a host port is busy, change `TAPTEST_WEB_PORT`, `TAPTEST_BACKEND_PORT`, or `TAPTEST_AI_PORT` there. Rebuild after Flutter changes with `docker compose up --build -d --wait frontend`.

Readiness reports PostgreSQL and FastAPI separately. Use these commands to verify connections and inspect the database with the default development credentials.

```sh
curl -fsS http://127.0.0.1:18080/actuator/health/readiness
curl -fsS http://127.0.0.1:18000/health
docker compose exec postgres psql -U taptest -d taptest
docker compose exec -T ai-service python -m unittest discover -s tests -v
```

Run `docker compose stop` to stop the project. Run `docker compose up -d --wait` to resume it.

### Flutter source checks

Run `flutter pub get`, `flutter analyze`, and `flutter test` in `frontend/` with Flutter 3.50 or newer and Dart 3.14 or newer.

## Android transfer and Appium

The emulator and its Appium runner use the host Android SDK and ADB. Use the Android 37 SDK platform, an ARM64 Android emulator, and a Node/npm version accepted by [the worker package](../execution-worker/package.json). Set `ANDROID_HOME` to the SDK path and add its `platform-tools` directory to `PATH`. Start the emulator in Android Studio and use `adb devices -l` to get its serial. The verification used `emulator-5554` and the Pixel 7 Pro API 37 image.

Build and retain both APKs from the repository root. The integration entry point starts the Flutter test server inside each debug APK.

```sh
(cd sample-app && flutter pub get && flutter analyze && flutter test)
mkdir -p execution-worker/artifacts/apks

(cd sample-app && flutter build apk --debug --target-platform=android-arm64 \
  --target=integration_test/appium_test.dart)
cp sample-app/build/app/outputs/flutter-apk/app-debug.apk execution-worker/artifacts/apks/standard.apk

(cd sample-app && flutter build apk --debug --target-platform=android-arm64 \
  --target=integration_test/appium_test.dart \
  --dart-define=TAPTEST_SEED_OVERDRAFT_DEFECT=true)
cp sample-app/build/app/outputs/flutter-apk/app-debug.apk execution-worker/artifacts/apks/seeded.apk
```

In one terminal, start the localhost Appium server with the repository-pinned driver.

```sh
cd execution-worker
npm ci
npm run typecheck
npm run appium:start
```

In a second terminal, run both builds from `execution-worker/`. Use your emulator's serial if it differs.

```sh
export TAPTEST_ANDROID_SERIAL=emulator-5554
TAPTEST_ANDROID_BUILD_MODE=standard TAPTEST_ANDROID_APK=artifacts/apks/standard.apk npm run smoke:android
TAPTEST_ANDROID_BUILD_MODE=seeded TAPTEST_ANDROID_APK=artifacts/apks/seeded.apk npm run smoke:android
```

The standard run should exit 0. The seeded run should exit 1 with one failed assertion on `TRANSFER-04`. Its confirmation should read “Transfer complete” and its balance should stay at $250.00. Appium reinstalls the requested APK each session. The runner stores the screenshot and expected and actual values in `execution-worker/artifacts/android-transfer-*/`. [Flutter Integration Driver setup](https://github.com/AppiumTestDistribution/appium-flutter-integration-driver/wiki/Get-Started)

## OpenAI authentication

Set `OPENAI_API_KEY` in a gitignored root `.env` using `.env.example` as the template. Compose passes it to the AI service when the container starts. Apply the configuration and run the diagnostic inside that container.

```sh
docker compose up -d --wait ai-service
docker compose exec -T ai-service python -m app.provider_check
```

The diagnostic lists models and emits status, duration, HTTP status and a fixed error code. Exit 0 means success, 1 means request failure, and 2 means the key was missing. [OpenAI List models API](https://developers.openai.com/api/reference/resources/models/methods/list)
