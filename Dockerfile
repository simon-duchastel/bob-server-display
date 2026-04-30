FROM rust:1.75-bookworm AS builder

WORKDIR /app
COPY Cargo.toml Cargo.lock* ./
COPY src ./src

RUN cargo build --release

FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    libwayland-client0 \
    libxkbcommon0 \
    libgl1-mesa-dri \
    libgl1-mesa-glx \
    libgles2-mesa \
    mesa-vulkan-drivers \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=builder /app/target/release/bob-display /usr/local/bin/bob-display

# Default to OpenGL for better Pi 5 compatibility
# Override with --env WGPU_BACKEND=vulkan for Vulkan if available
ENV WGPU_BACKEND=gl
ENV ICED_BACKEND=wgpu

ENTRYPOINT ["bob-display"]
