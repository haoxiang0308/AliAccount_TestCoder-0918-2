FROM ubuntu:latest

# Create a volume
VOLUME ["/data"]

# Create the directory for the volume
RUN mkdir -p /data

WORKDIR /app