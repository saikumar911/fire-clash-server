# Use a lightweight Linux environment
FROM ubuntu:20.04

# Prevent interactive prompts during apt install
ENV DEBIAN_FRONTEND=noninteractive

# Install standard download tools
RUN apt-get update && apt-get install -y wget unzip ca-certificates

# Download Godot 3.6.2 Linux Server
RUN wget https://github.com/godotengine/godot/releases/download/3.6.2-stable/Godot_v3.6.2-stable_linux_server.64.zip \
    && unzip Godot_v3.6.2-stable_linux_server.64.zip \
    && mv Godot_v3.6.2-stable_linux_server.64 /usr/local/bin/godot \
    && chmod +x /usr/local/bin/godot \
    && rm Godot_v3.6.2-stable_linux_server.64.zip

# Copy the entire game folder into the /app directory on the server
WORKDIR /app
COPY . .

# Run the Godot game in server mode using the packaged PCK file!
CMD ["godot", "--server", "--main-pack", "server.pck"]
