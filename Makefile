CC=gcc
CFLAGS=-Wall -Wextra -pedantic -std=c11
BUILD_DIR=build
SRC_DIR=src

UNAME_S := $(shell uname -s)
ifeq ($(OS),Windows_NT)
	EXE=.exe
	LIBS=-lws2_32
	THREAD_FLAGS=
	MKDIR=if not exist $(BUILD_DIR) mkdir $(BUILD_DIR)
else
	EXE=
	LIBS=
	THREAD_FLAGS=-pthread
	MKDIR=mkdir -p $(BUILD_DIR)
endif

SERVER=$(BUILD_DIR)/servidor$(EXE)
CLIENT=$(BUILD_DIR)/cliente$(EXE)

.PHONY: all clean

all: $(SERVER) $(CLIENT)

$(BUILD_DIR):
	$(MKDIR)

$(SERVER): $(SRC_DIR)/server.c $(SRC_DIR)/common.h | $(BUILD_DIR)
	$(CC) $(CFLAGS) $(THREAD_FLAGS) $(SRC_DIR)/server.c -o $(SERVER) $(LIBS)

$(CLIENT): $(SRC_DIR)/client.c $(SRC_DIR)/common.h | $(BUILD_DIR)
	$(CC) $(CFLAGS) $(SRC_DIR)/client.c -o $(CLIENT) $(LIBS)

clean:
	rm -rf $(BUILD_DIR)
