# Stage 1: build the Flutter web app
FROM debian:bookworm-slim AS build

RUN apt-get update && apt-get install -y git curl unzip xz-utils ca-certificates
RUN git clone --depth 1 -b stable https://github.com/flutter/flutter.git /flutter
ENV PATH="/flutter/bin:$PATH"

WORKDIR /app
COPY pubspec.* ./
RUN flutter pub get
COPY . .
RUN flutter build web --release

# Stage 2: serve the built files
FROM nginx:alpine
COPY --from=build /app/build/web /usr/share/nginx/html
EXPOSE 80