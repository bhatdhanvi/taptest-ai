FROM debian:bookworm-slim AS build

ENV CI=true \
    PATH="/opt/flutter/bin:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git unzip xz-utils \
    && rm -rf /var/lib/apt/lists/*

# Flutter 3.50.1 stable. Fetch the source so Flutter selects a native Dart SDK.
RUN git clone --depth 1 --branch 3.50.1 https://github.com/flutter/flutter.git /opt/flutter \
    && test "$(git -C /opt/flutter rev-parse HEAD)" = ae9b586f34a8443573f82ef57c3bf914a908cbf7 \
    && flutter --no-version-check precache --web

WORKDIR /workspace
COPY pubspec.yaml pubspec.lock ./
RUN flutter --no-version-check pub get --enforce-lockfile
COPY lib/ lib/
COPY web/ web/
RUN flutter --no-version-check build web --no-pub --no-wasm-dry-run --no-web-resources-cdn

FROM nginx:1.30-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /workspace/build/web/ /usr/share/nginx/html/
