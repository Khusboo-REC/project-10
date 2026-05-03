# Makefile for TFTP Project

# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99

# Directories
SERVER_DIR = Trivial_File_Transfer_Protocol_TFTP/server
CLIENT_DIR = Trivial_File_Transfer_Protocol_TFTP/client

# Targets
SERVER_TARGET = $(SERVER_DIR)/server
CLIENT_TARGET = $(CLIENT_DIR)/client

# Source files
SERVER_SOURCES = $(SERVER_DIR)/tftp_server.c $(SERVER_DIR)/tftp.c
CLIENT_SOURCES = $(CLIENT_DIR)/tftp_client.c $(CLIENT_DIR)/tftp.c

# Default target - build both
all: server client

# Build server
server:
	@echo "Building TFTP Server..."
	$(CC) $(CFLAGS) $(SERVER_SOURCES) -o $(SERVER_TARGET)
	@echo "✓ Server built successfully"

# Build client
client:
	@echo "Building TFTP Client..."
	$(CC) $(CFLAGS) $(CLIENT_SOURCES) -o $(CLIENT_TARGET)
	@echo "✓ Client built successfully"

# Run server
run-server: server
	@echo "Starting TFTP Server..."
	cd $(SERVER_DIR) && ./server

# Run client
run-client: client
	@echo "Starting TFTP Client..."
	cd $(CLIENT_DIR) && ./client

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	rm -f $(SERVER_TARGET) $(CLIENT_TARGET)
	@echo "✓ Clean complete"

# Rebuild everything
rebuild: clean all

# Help
help:
	@echo "TFTP Project Makefile"
	@echo ""
	@echo "Available targets:"
	@echo "  all         - Build both server and client (default)"
	@echo "  server      - Build server only"
	@echo "  client      - Build client only"
	@echo "  run-server  - Build and run server"
	@echo "  run-client  - Build and run client"
	@echo "  clean       - Remove build artifacts"
	@echo "  rebuild     - Clean and rebuild everything"
	@echo "  help        - Show this help message"

.PHONY: all server client run-server run-client clean rebuild help
